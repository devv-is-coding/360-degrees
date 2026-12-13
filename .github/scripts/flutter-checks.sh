#!/usr/bin/env bash
# Checks 1-3 of .ai/rules/github.md (Checks for Flutter code changes): format, analyze and the
# full test suite. The same script runs locally and in CI (.github/workflows/flutter-ci.yml), so
# the two can't disagree. Locally, use it only when a Flutter change needs the full suite; smaller
# changes run only the checks and tests they need. Check 4 (flutter run) is manual and local only.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

echo "== dependencies: flutter pub get"
flutter pub get

echo "== check 1/3: dart format --output=none --set-exit-if-changed ."
dart format --output=none --set-exit-if-changed .

echo "== check 2/3: flutter analyze --fatal-infos --fatal-warnings"
flutter analyze --fatal-infos --fatal-warnings

echo "== check 3/3: flutter test --coverage"
flutter test --coverage

echo "flutter checks OK"
