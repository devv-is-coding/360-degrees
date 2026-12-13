#!/usr/bin/env bash
# Enforces the commit message and pull request title rules in .ai/rules/github.md.
# The same script runs locally (before committing, pushing and creating a PR) and in CI
# (.github/workflows/conventions.yml), so the two can't disagree.
# The allowed types are read from the Types list in .ai/rules/github.md, so changing the
# rule changes the check.
#
# Usage:
#   bash .github/scripts/check-conventions.sh title "<pr title>"
#   bash .github/scripts/check-conventions.sh commits <base-ref> [<head-ref>]
set -euo pipefail

root=$(git rev-parse --show-toplevel)
rules="$root/.ai/rules/github.md"
max_len=72
failed=0

err() { echo "::error::$*"; failed=1; }
warn() { echo "::warning::$*"; }

if [ ! -f "$rules" ]; then
  echo "::error::rules file not found: $rules"
  exit 2
fi

# Types: the "  - `type`: description" lines inside "## Commit messages ..." of the rules file.
types=$(sed -n '/^## Commit messages/,/^## /p' "$rules" | tr -d '\r' \
  | grep -oE '^  - `[a-z]+`:' | sed -E 's/^  - `([a-z]+)`:/\1/' | paste -sd '|' -)
if [ -z "$types" ]; then
  echo "::error::no commit types found in the Types list of $rules"
  exit 2
fi
subject_re="^(${types})(\([a-z0-9][a-z0-9-]*\))?!?: [^A-Z]+$"

# Checks one subject line or PR title: format, no capitals, length.
check_subject() {
  local label=$1 text=$2
  if printf '%s' "$text" | grep -q '[A-Z]'; then
    err "$label has capital letters: '$text'. Use lowercase only (.ai/rules/github.md)."
    return
  fi
  if ! printf '%s' "$text" | grep -Eq "$subject_re"; then
    err "$label is not '<type>(<scope>): <short description>' with a type from: ${types//|/, }. Got: '$text'"
    return
  fi
  if [ "${#text}" -gt "$max_len" ]; then
    warn "$label is ${#text} characters; keep it under $max_len: '$text'"
  fi
}

case "${1:-}" in
  title)
    [ $# -eq 2 ] || { echo "usage: $0 title \"<pr title>\""; exit 2; }
    check_subject "PR title" "$2"
    ;;
  commits)
    [ $# -ge 2 ] || { echo "usage: $0 commits <base-ref> [<head-ref>]"; exit 2; }
    base=$2
    head=${3:-HEAD}
    shas=$(git rev-list --no-merges --reverse "$base..$head")
    if [ -z "$shas" ]; then
      echo "no commits to check between $base and $head"
    fi
    for sha in $shas; do
      short=$(git rev-parse --short "$sha")
      check_subject "commit $short subject" "$(git log -1 --format=%s "$sha")"

      # Body = the message after the subject, without trailer lines (Co-Authored-By, ...).
      body=$(git log -1 --format=%b "$sha" | tr -d '\r')
      trailers=$(git log -1 --format='%(trailers:only)' "$sha" | tr -d '\r' | sed '/^[[:space:]]*$/d')
      if [ -n "$trailers" ]; then
        content=$(printf '%s\n' "$body" | grep -vxF -f <(printf '%s\n' "$trailers") | grep -v '^[[:space:]]*$' || true)
      else
        content=$(printf '%s\n' "$body" | grep -v '^[[:space:]]*$' || true)
      fi
      if [ -z "$content" ]; then
        err "commit $short has no body. Add a detailed body: what changed, why, and what was tested (.ai/rules/github.md, Every commit has a detailed body)."
      fi
    done
    ;;
  *)
    echo "usage: $0 title \"<pr title>\" | commits <base-ref> [<head-ref>]"
    exit 2
    ;;
esac

if [ "$failed" -ne 0 ]; then
  exit 1
fi
echo "conventions OK"
