#!/usr/bin/env bash
# Checks 1-3 of .ai/rules/github.md (Checks before ending a task and before every commit):
# format, analyze, test. The same script runs locally and in CI (.github/workflows/flutter-ci.yml),
# so the two can't disagree. Check 4 (flutter run on a device) is manual and runs locally only.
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
