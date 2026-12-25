# Agencies

One folder for each agency. The app and the landing page are the same code for all of them; everything that belongs to one agency is in its folder: its name, addresses and ids, colours, corners, fonts, logo and own words.

| Agency | Folder | Plan | App and landing page |
|---|---|---|---|
| 360 Degrees Travel & Tours, Dumaguete | `dumaguete/` | Pro | the first one |

Each folder holds:

| File | What it is |
|---|---|
| `agency.yaml` | Every setting, each with a line that says what it is for |
| `logo.jpg` | The logo, 256 x 256 |
| `logo_large.jpg` | The same at 520 x 520, for the landing page |
| `logo_source.png` | The same at 520 x 520 or larger, square, with the round logo touching the edges: the icons are made from it |
| `fonts/` | `text-400.ttf`, `text-500.ttf`, `text-600.ttf`, `text-700.ttf`, `accent-600.ttf`, and the two licences |

## Changing a look

1. Edit `agencies/<agency>/agency.yaml`, or replace a logo or a font.
2. Run it into the project:

   ```sh
   dart run tool/agency.dart use dumaguete
   ```

   It checks everything first and says what is wrong: a missing setting, a mistyped name, colours too close to each other to read. Then it writes the files that hold the agency's look (Dart, Android, iOS and web) and makes the icons again when the logo changed. Never edit those files by hand.
3. See it: `flutter run --dart-define-from-file=.env` for the app, with `-d chrome -t lib/main_landing.dart` for the landing page. While it runs, running step 2 again and pressing `R` shows a new colour.
4. Commit the folder together with the files it changed.

Customers get it with the next version of the app; the landing page changes once it is merged.

**The console wins.** The name, the logo and the two main colours (`colors.primary`, `colors.accent`) can also be set in the agency's web console. What is set there replaces these as soon as the app has loaded it, without a new version. Change those there, and keep the folder the same as the console.

**Own words.** Any text of the app can be the agency's own: put it under `texts:` with its name from `lib/l10n/app_en.arb`. The landing page's texts start with `landing`. A text that counts or formats something stays shared.

**Fonts** must be named as above, one file for each weight. The app's text needs every letter it writes, also `₱` and `ñ`: `flutter test test/assets` fails when one is missing. `py -3 tool/add_peso_sign.py <agency>` adds the peso sign to a font whose licence allows it.

What stays the same for every agency is what the app does and how its screens are laid out. Which features show comes from the agency's plan, through the API, never from here.

## Adding an agency

Its account on the platform must exist first, with its own address.

1. **Firebase**: in the project `devv-travels`, add an Android app and an iOS app with the new app id, `world.devvtravels.<town>`. Download `google-services.json` again and put it in `android/app/`: one file holds every agency's app.
2. **Folder**: copy `dumaguete/` to `agencies/<town>/` and change everything in it. The tool refuses a folder that still shares an app id, an address, a signing file or a Firebase app with another.
3. **Try it**: `dart run tool/agency.dart use <town>`, then run the app and the landing page.
4. **Signing key**: make one of its own and put its settings in `android/key-<town>.properties`, the name given as `app.signing` ([README](../README.md), *Releasing*). Add its fingerprints to the new Firebase app and register it in App Check.
5. **Landing page**: create its Cloudflare Pages project and its address ([README](../README.md), *The web landing page*), then add the folder's name to both `agency:` lists in `.github/workflows/flutter-ci.yml`.
6. Go back with `dart run tool/agency.dart use dumaguete` before committing: the project is always committed with the first agency in use, and CI builds each landing page from its own folder.
7. Add it to the table above.

To release its app: `use <town>`, then `bash tool/build_release.sh`, then `use dumaguete`.
