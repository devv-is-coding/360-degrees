#!/usr/bin/env bash
# Blocks sensitive data: private files, passwords, keys, tokens and personal email addresses.
# Enforces "Never push sensitive data" in .ai/rules/github.md.
# The git hooks in .githooks/ run it before every commit and push, and CI runs it on every
# pull request (.github/workflows/conventions.yml).
#
# Usage:
#   bash .github/scripts/check-secrets.sh staged                     what is about to be committed
#   bash .github/scripts/check-secrets.sh commits <base> [<head>]    every commit in base..head
#   bash .github/scripts/check-secrets.sh pre-push <remote>          every commit about to be pushed
#                                                                    (reads git's pre-push input)
#
# Commits are checked one by one, not only their combined result: a secret that a later commit
# removes is still published by the push.
# It never prints the value it found, because CI logs of a public repository are public.
set -euo pipefail

tmp=$(mktemp -d)
trap 'rm -f "$tmp"/patch "$tmp"/names "$tmp"/lines "$tmp"/files "$tmp"/emails "$tmp"/hits; rmdir "$tmp"' EXIT
failed=0
err() { echo "::error::$*"; failed=1; }

# Files that must never be committed.
private_files='(^|/)(\.env(\.[^/]*)?|\.envrc|\.netrc|\.npmrc|\.pypirc|key(-[^/]*)?\.properties|local\.properties|settings\.local\.json|id_(rsa|dsa|ecdsa|ed25519)|(PLAN|TODO|PROGRESS|API|prompt)\.md|[^/]*(service[-_]?account|adminsdk)[^/]*\.json|[^/]*\.(jks|keystore|p12|pfx|p8|pem|key|cer|mobileprovision|provisionprofile))$'
# A template without values is fine.
allowed_files='(^|/)\.env\.(example|sample)$'
# Firebase's public app config: the only place a Google API key may be.
firebase_config='^(lib/firebase_options\.dart|android/app/google-services\.json|ios/Runner/GoogleService-Info\.plist)$'
# Only GitHub's private addresses may be a commit's author or committer.
private_email='@users\.noreply\.github\.com$|^noreply@github\.com$'

git_diff=(-c core.quotePath=false)
diff_opts=(--no-color --no-ext-diff --no-textconv --no-renames --src-prefix=a/ --dst-prefix=b/)

# Reports every added line matching a pattern: find_text <what> <pattern> [<files to skip>]
find_text() {
  local what=$1 pattern=$2 skip=${3:-}
  { grep -aE -- "$pattern" "$tmp/lines" || true; } | cut -f1,2 | sort -u > "$tmp/hits"
  while IFS=$'\t' read -r commit file; do
    if [ -n "$skip" ] && [[ $file =~ $skip ]]; then continue; fi
    err "$what in $file ($commit)"
  done < "$tmp/hits"
}

check() {
  # One line per added line or commit message line: <commit> TAB <file> TAB <text>.
  awk '
    /^\001/         { commit = substr($0, 2); file = "the commit message"; state = "message"; next }
    /^diff --git /  { state = "header"; next }
    state == "header" && /^\+\+\+ / { file = substr($0, 7); sub(/\t$/, "", file); next }
    /^@@ /          { if (state != "message") { state = "body"; next } }
    state == "message"          { print commit "\t" file "\t" $0 }
    state == "body" && /^\+/    { print commit "\t" file "\t" substr($0, 2) }
  ' "$tmp/patch" > "$tmp/lines"
  awk '/^\001/ { commit = substr($0, 2); next } NF { print commit "\t" $0 }' \
    "$tmp/names" > "$tmp/files"

  local commit file email
  while IFS=$'\t' read -r commit file; do
    shopt -s nocasematch
    if [[ $file =~ $private_files ]] && ! [[ $file =~ $allowed_files ]]; then
      err "private file $file ($commit)"
    fi
    shopt -u nocasematch
  done < "$tmp/files"

  find_text "private key" '-----BEGIN [A-Z ]*PRIVATE KEY'
  find_text "Google service account" '"type": *"service_account"'
  find_text "Google API key outside the Firebase config" 'AIza[0-9A-Za-z_-]{35}' "$firebase_config"
  find_text "Google OAuth secret" 'GOCSPX-[A-Za-z0-9_-]{20,}'
  find_text "AWS key" '(AKIA|ASIA)[0-9A-Z]{16}'
  find_text "GitHub token" 'gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}'
  find_text "Stripe key" '(sk|rk)_(live|test)_[0-9A-Za-z]{16,}|whsec_[0-9A-Za-z]{16,}'
  find_text "OpenAI or Anthropic key" 'sk-(proj-|ant-)[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{32,}'
  find_text "Slack token" 'xox[abeprs]-[0-9A-Za-z-]{10,}'
  find_text "ImageKit private key" 'private_[A-Za-z0-9+/]{20,}='
  # base64 of 32 bytes: the backend's master secret, APP_KEY.
  find_text "Laravel APP_KEY" 'base64:[A-Za-z0-9+/]{43}='
  find_text "app key" 'CUSTOMER_API_KEY=[A-Za-z0-9+/=_.-]{8,}'
  find_text "sign-in token" 'eyJ[A-Za-z0-9_-]{15,}\.eyJ[A-Za-z0-9_-]{15,}|[0-9]+\|[A-Za-z0-9]{40,}'
  find_text "password in a web address" '://[^]/ :@"'"'"'$<>{}[]+:[^]/ :@"'"'"'$<>{}[]+@' '^\.claude/'
  # Written-out passwords and keys. Tests use made-up ones, and .claude/ holds other people's docs.
  find_text "password, key or token" \
    '([Pp]assword|PASSWORD|[Ss]ecret|SECRET|[Tt]oken|TOKEN|[Aa]pi_?[Kk]ey|API_KEY)["'"'"']? *[:=] *["'"'"'][^"'"'"' ${}<>]{12,}["'"'"']' \
    '^(test/|integration_test/|\.claude/)|^(lib/firebase_options\.dart)$'
  find_text "personal email address" \
    '[A-Za-z0-9._%+-]+@(gmail|googlemail|yahoo|ymail|outlook|hotmail|live|icloud|proton|protonmail)\.[a-z]{2,}' '^\.claude/'

  while read -r commit email; do
    if ! printf '%s\n' "$email" | grep -Eq "$private_email"; then
      err "personal email as the author or committer ($commit). Set your GitHub private address with 'git config user.email', then redo the commit."
    fi
  done < <(sort -u "$tmp/emails")
}

# Checks the commits that `git log` selects with the given arguments.
check_commits() {
  git "${git_diff[@]}" log -p -U0 --diff-merges=first-parent "${diff_opts[@]}" \
    --format='%x01%h%n%B' "$@" > "$tmp/patch"
  git "${git_diff[@]}" log --name-only --diff-filter=d --diff-merges=first-parent --no-renames \
    --format='%x01%h' "$@" > "$tmp/names"
  git log --format='%h %ae%n%h %ce' "$@" > "$tmp/emails"
  check
}

case "${1:-}" in
  staged)
    [ $# -eq 1 ] || { echo "usage: $0 staged"; exit 2; }
    { printf '\001staged\n'; git "${git_diff[@]}" diff --cached -U0 "${diff_opts[@]}"; } > "$tmp/patch"
    { printf '\001staged\n'; git "${git_diff[@]}" diff --cached --name-only --diff-filter=d --no-renames; } > "$tmp/names"
    { git var GIT_AUTHOR_IDENT; git var GIT_COMMITTER_IDENT; } \
      | sed -E 's/^.*<([^>]*)>.*$/staged \1/' > "$tmp/emails"
    check
    ;;
  commits)
    [ $# -eq 2 ] || [ $# -eq 3 ] || { echo "usage: $0 commits <base> [<head>]"; exit 2; }
    check_commits "$2..${3:-HEAD}" --
    ;;
  pre-push)
    [ $# -eq 2 ] || { echo "usage: $0 pre-push <remote>"; exit 2; }
    while read -r _ local_sha _ _; do
      # All zeros: the push deletes a branch, so nothing is published.
      if [[ $local_sha =~ ^0+$ ]]; then continue; fi
      check_commits "$local_sha" --not --remotes="$2" --
    done
    ;;
  *)
    echo "usage: $0 staged | commits <base> [<head>] | pre-push <remote>"
    exit 2
    ;;
esac

if [ "$failed" -ne 0 ]; then
  echo "Blocked: sensitive data found. Remove it from every commit listed above."
  echo "If it was ever pushed, it is public: revoke it and make a new one."
  exit 1
fi
echo "no sensitive data found"
