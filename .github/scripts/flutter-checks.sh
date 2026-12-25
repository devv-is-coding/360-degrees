#!/usr/bin/env bash
# Checks 0-3 of .ai/rules/github.md (Checks for Flutter code changes): generated code is current,
# format, analyze and the full test suite. The same script runs locally and in CI
# (.github/workflows/flutter-ci.yml), so the two can't disagree. Locally, use it only when a
# Flutter change needs the full suite; smaller changes run only the checks and tests they need.
# Check 4 (flutter run) is manual and local only.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

# Every generated file in the project (outside .dart_tool and build): build_runner output, and
# the localizations flutter gen-l10n writes into lib/l10n (see l10n.yaml).
generated_files() {
  find . \( -path ./.dart_tool -o -path ./build \) -prune -o \
    \( -name '*.g.dart' -o -name '*.freezed.dart' -o -path './lib/l10n/app_localizations*.dart' \) \
    -type f -print | LC_ALL=C sort
}

# Every generated file with its hash, so a regeneration can be compared.
generated_hashes() {
  generated_files | while IFS= read -r file; do
    git hash-object "$file" | tr -d '\n'
    printf '  %s\n' "$file"
  done
}

# Hash the generated files as they are on disk (as committed, in CI) before anything runs:
# flutter pub get regenerates the localizations itself (generate: true in pubspec.yaml), which
# would hide a hand-edited or stale localization file from check 0.
generated_before=$(generated_hashes)

echo "== dependencies: flutter pub get"
flutter pub get

# The files made from the agency's folder (agencies/README.md) are committed too, and must be what
# the folder says.
echo "== check 0/3: the project matches its agency's folder"
dart run tool/agency.dart check

# Generated code is committed (docs/adr/0001-riverpod-dio-freezed-committed-codegen.md), so it must
# be exactly what flutter gen-l10n and build_runner make from the current sources. Every
# generated file is deleted first, then regenerated: an edited file changes, and a leftover file
# whose source is gone (build_runner never deletes those) goes missing. Both fail. If a
# generator itself fails, rerun it to bring the generated files back.
uses_build_runner=false
grep -Eq '^[[:space:]]+build_runner:' pubspec.yaml && uses_build_runner=true
if [ "$uses_build_runner" = true ] || [ -f l10n.yaml ]; then
  echo "== check 0/3: generated code matches flutter gen-l10n and build_runner"
  before=$generated_before
  generated_files | while IFS= read -r file; do rm -f -- "$file"; done
  if [ -f l10n.yaml ]; then flutter gen-l10n; fi
  if [ "$uses_build_runner" = true ]; then dart run build_runner build --delete-conflicting-outputs; fi
  after=$(generated_hashes)
  if [ "$before" != "$after" ]; then
    echo "::error::Generated code is out of date or was edited by hand. Run 'flutter gen-l10n' and 'dart run build_runner build --delete-conflicting-outputs', then commit the result with its source. Changed files:"
    diff <(printf '%s\n' "$before") <(printf '%s\n' "$after") || true
    exit 1
  fi
else
  echo "== check 0/3: skipped, no build_runner or l10n.yaml yet"
fi

echo "== check 1/3: dart format --output=none --set-exit-if-changed ."
dart format --output=none --set-exit-if-changed .

echo "== check 2/3: flutter analyze --fatal-infos --fatal-warnings"
flutter analyze --fatal-infos --fatal-warnings

echo "== check 3/3: flutter test --coverage"
flutter test --coverage

echo "flutter checks OK"
