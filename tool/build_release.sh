#!/usr/bin/env bash
# Builds the Android app that customers install (README.md, Releasing). It only builds: nothing is
# published.
#
#   bash tool/build_release.sh
#
# It builds the agency the project is set to (agencies/README.md):
#   dart run tool/agency.dart use <agency>
# Needs .env (the app key) and the agency's own signing key in android/.
set -euo pipefail
cd "$(dirname "$0")/.."

# Fails, and says why, when the agency's folder was changed and not applied.
dart run tool/agency.dart check
setting() { dart run tool/agency.dart show "$1" | tr -d '\r'; }
agency=$(setting id)
domain=$(setting api_domain)
file=$(setting app.file_name)
signing=android/$(setting app.signing)

for needed in .env "$signing"; do
  if [ ! -f "$needed" ]; then
    echo "Missing $needed: see README.md, Releasing." >&2
    exit 1
  fi
done

if ! grep -qE "^CUSTOMER_API_KEY=[\"']?[^\"'[:space:]]" .env; then
  echo "CUSTOMER_API_KEY is empty in .env: the app would not work." >&2
  exit 1
fi
# An address in .env wins over the agency's own: this app would then show another agency's trips.
other=$(sed -nE "s/^AGENCY_DOMAIN=[\"']?([^\"'[:space:]]*).*/\1/p" .env | tail -1)
if [ -n "$other" ] && [ "$other" != "$domain" ]; then
  echo "AGENCY_DOMAIN in .env is $other, but $agency is at $domain. Remove that line from .env." >&2
  exit 1
fi

version=$(sed -n 's/^version: *//p' pubspec.yaml | tr -d '\r')
name=${version%+*}
# Out of build/, which `flutter clean` empties: without the symbols a crash can't be read later.
out="release/$agency/$version"
if [ -e "$out/$file-$name.apk" ]; then
  echo "$out already holds this version. Raise \`version\` in pubspec.yaml first (both numbers)." >&2
  exit 1
fi
mkdir -p "$out/symbols"

# "Continue with Google" shows only when Firebase knows a signing key of this app.
google=$(setting google_sign_in)
if [ "$google" != true ]; then
  echo "No Google sign-in in this build: see README.md, Google sign-in." >&2
fi

# One file for every phone (32 and 64 bit), so there is one link to give.
flutter build apk --release \
  --android-project-arg=uploadCrashMapping=true --android-project-arg=phonesOnly=true \
  --target-platform android-arm,android-arm64 \
  --obfuscate --split-debug-info="$out/symbols" \
  --dart-define-from-file=.env --dart-define=GOOGLE_SIGN_IN="$google"
built=build/app/outputs/flutter-apk/app-release.apk

# A device picks one kind of processor from the APK: each one in it needs the whole app.
libs=$(unzip -Z1 "$built" | grep '^lib/')
for abi in $(cut -d/ -f2 <<<"$libs" | sort -u); do
  for lib in libapp.so libflutter.so; do
    if ! grep -qx "lib/$abi/$lib" <<<"$libs"; then
      echo "The APK has no $lib for $abi: the app would crash there." >&2
      exit 1
    fi
  done
done
cp "$built" "$out/$file-$name.apk"

echo
echo "Built $out/$file-$name.apk. Keep the whole $out folder."
echo "So that crash reports can be read, send its symbols to Crashlytics:"
echo "  firebase crashlytics:symbols:upload --app=$(setting firebase.android_app_id) $out/symbols"
