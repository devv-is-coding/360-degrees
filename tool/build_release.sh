#!/usr/bin/env bash
# Builds the Android app that customers install (README.md, Releasing). It only builds: nothing is
# published.
#
#   bash tool/build_release.sh
#
# Needs .env (the live agency and its app key) and android/key.properties (the release key).
set -euo pipefail
cd "$(dirname "$0")/.."

for file in .env android/key.properties; do
  if [ ! -f "$file" ]; then
    echo "Missing $file: see README.md, Releasing." >&2
    exit 1
  fi
done

for setting in AGENCY_DOMAIN CUSTOMER_API_KEY; do
  if ! grep -qE "^$setting=[\"']?[^\"'[:space:]]" .env; then
    echo "$setting is empty in .env: the app would not work." >&2
    exit 1
  fi
done

version=$(sed -n 's/^version: *//p' pubspec.yaml | tr -d '\r')
name=${version%+*}
# Out of build/, which `flutter clean` empties: without the symbols a crash can't be read later.
out="release/$version"
if [ -e "$out/360-degrees-$name.apk" ]; then
  echo "$out already holds this version. Raise \`version\` in pubspec.yaml first (both numbers)." >&2
  exit 1
fi
mkdir -p "$out/symbols"

# One file for every phone (32 and 64 bit), so there is one link to give.
ORG_GRADLE_PROJECT_uploadCrashMapping=true \
  flutter build apk --release \
  --target-platform android-arm,android-arm64 \
  --obfuscate --split-debug-info="$out/symbols" \
  --dart-define-from-file=.env
cp build/app/outputs/flutter-apk/app-release.apk "$out/360-degrees-$name.apk"

app_id=$(grep -oE '1:[0-9]+:android:[0-9a-f]+' lib/firebase_options.dart | head -1)
echo
echo "Built $out/360-degrees-$name.apk. Keep the whole $out folder."
echo "So that crash reports can be read, send its symbols to Crashlytics:"
echo "  firebase crashlytics:symbols:upload --app=$app_id $out/symbols"
