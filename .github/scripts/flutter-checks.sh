#!/usr/bin/env bash
# Checks 0-3 of .ai/rules/github.md (Checks for Flutter code changes): generated code is current,
# format, analyze and the full test suite. The same script runs locally and in CI
# (.github/workflows/flutter-ci.yml), so the two can't disagree. Locally, use it only when a
# Flutter change needs the full suite; smaller changes run only the checks and tests they need.
# Check 4 (flutter run) is manual and local only.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

# Every generated file in the project (outside .dart_tool and build).
generated_files() {
  find . \( -path ./.dart_tool -o -path ./build \) -prune -o \
    \( -name '*.g.dart' -o -name '*.freezed.dart' \) -type f -print | LC_ALL=C sort
}

# Every generated file with its hash, so a regeneration can be compared.
generated_hashes() {
  generated_files | while IFS= read -r file; do
    git hash-object "$file" | tr -d '\n'
    printf '  %s\n' "$file"
  done
}

echo "== dependencies: flutter pub get"
flutter pub get

# Generated code is committed (docs/adr/0001-riverpod-dio-freezed-committed-codegen.md), so it must
# be exactly what build_runner makes from the current sources. Every generated file is deleted
# first, then regenerated: an edited file changes, and a leftover file whose source is gone
# (build_runner never deletes those) goes missing. Both fail. If the build itself fails, rerun
# build_runner to bring the generated files back.
if grep -Eq '^[[:space:]]+build_runner:' pubspec.yaml; then
  echo "== check 0/3: generated code matches build_runner"
  before=$(generated_hashes)
  generated_files | while IFS= read -r file; do rm -f -- "$file"; done
  dart run build_runner build --delete-conflicting-outputs
  after=$(generated_hashes)
  if [ "$before" != "$after" ]; then
    echo "::error::Generated code is out of date or was edited by hand. Run 'dart run build_runner build --delete-conflicting-outputs' and commit the result with its source. Changed files:"
    diff <(printf '%s\n' "$before") <(printf '%s\n' "$after") || true
    exit 1
  fi
else
  echo "== check 0/3: skipped, no build_runner in pubspec.yaml yet"
fi

echo "== check 1/3: dart format --output=none --set-exit-if-changed ."
dart format --output=none --set-exit-if-changed .

echo "== check 2/3: flutter analyze --fatal-infos --fatal-warnings"
flutter analyze --fatal-infos --fatal-warnings

echo "== check 3/3: flutter test --coverage"
flutter test --coverage

echo "flutter checks OK"
