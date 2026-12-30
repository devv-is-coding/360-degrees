# Travel agency app and landing page

The customer app and landing page of the agencies on a travel platform, one app for each agency from this one project. The first is 360 Degrees Travel & Tours, in Dumaguete. Customers browse the agency's tours, hotel stays and visa services, book and pay, follow their bookings, chat with the agency and check in on their trips.

The app is released for Android only for now; the iOS version is built in CI. The web build is a landing page for the agency: it promotes the app, with no sign-in and no booking.

It talks only to the agency's own REST API, on the travel-agency platform (the `tenant-platform` repository), and uses the platform's shared Firebase project for sign-in, chat messages and the AI assistant.

> **Status:** built: the web landing page, accounts, the catalog, bookings and payments, reviews, saved trips, alerts, the chat with an agent, the assistant and checking in with QR codes. The Android app is published, as a GitHub release of this repository and on Uptodown.

## Agencies

Everything that belongs to one agency (name, addresses, app id, colours, corners, fonts, logo, own words) is in its folder in `agencies/`. To change a look or add an agency, see [agencies/README.md](agencies/README.md); why it works this way is in [ADR 0007](docs/adr/0007-one-app-per-agency-from-one-codebase.md).

```sh
dart run tool/agency.dart use dumaguete   # after a change in agencies/dumaguete/
```

The agency in use now, and the only one so far:

| | |
| --- | --- |
| Full name | 360 Degrees Travel & Tours |
| Name under the icon | 360 Degrees |
| Android application id, iOS bundle id | `world.devvtravels.dumaguete` |
| Agency API | `https://tenant-360degrees.devv-travels.world/api/v1/` (live), `http://dumaguete.localhost:8000/api/v1/` (local Docker stack) |

## Getting started

Requirements: Flutter 3.50.3 (stable, Dart 3.14.3), the Android SDK, and an emulator or Android phone. iOS builds need a Mac: here they run in CI only.

```sh
git config core.hooksPath .githooks
flutter pub get
flutter devices
```

The first line turns on the git hooks that stop a commit or push holding sensitive data (`.ai/rules/github.md`, *Never push sensitive data*).

Development uses the backend's local Docker stack (the `tenant-platform` repository) first, and the live API later: see [ADR 0003](docs/adr/0003-local-docker-backend-first.md).

The app talks to the address in its agency's folder. `--dart-define`s give it the key, or another address; without either it refuses to start.

| Define | Value |
|---|---|
| `AGENCY_DOMAIN` | Only for the local Docker stack: a host to use instead of the agency's own, with its port, no scheme or path |
| `API_SCHEME` | `https` (default), or `http` for the local Docker stack |
| `CUSTOMER_API_KEY` | The key the API asks for, sent as `X-App-Key`. The live API refuses requests without it; a local stack with no key set ignores it. Never commit it, and never use the backend's own `APP_KEY` here: that is its master secret |
| `DEV_CONNECT_HOST` | Debug and profile builds only. The host the connection is opened to, while requests keep the agency domain |

A release build refuses `API_SCHEME=http` and `DEV_CONNECT_HOST`.

Against the local Docker stack, on an Android emulator or phone (`adb reverse` makes the computer's port 8000 the device's `127.0.0.1:8000`):

```sh
adb reverse tcp:8000 tcp:8000
flutter run -d <device-id> --dart-define=AGENCY_DOMAIN=dumaguete.localhost:8000 --dart-define=API_SCHEME=http --dart-define=DEV_CONNECT_HOST=127.0.0.1
```

Against the live API, copy `.env.example` to `.env` (gitignored), fill in the key there, then:

```sh
flutter run -d <device-id> --dart-define-from-file=.env
```

The key keeps casual callers out, nothing more: anyone can read it out of the app or the landing page. What protects a customer's data is signing in.

On Windows, always run Flutter from the same spelling of the folder, `D:\...`, not `d:\...`. Flutter takes the two for different projects, and switching between them deletes the generated localizations in `lib/l10n/`. If they go missing, run `flutter gen-l10n`.

### Firebase

The app uses the platform's Firebase project, `devv-travels`. Its config files (`lib/firebase_options.dart`, `android/app/google-services.json`, `firebase.json`) were written by `flutterfire configure` and hold only public identifiers, so they are committed. Every agency's app is an app of its own in that project: its ids are in the agency's folder. Rerun `flutterfire configure` after adding a platform or a Firebase package that needs a Gradle plugin.

- Crashlytics reports crashes from profile and release builds only; debug builds send nothing.
- App Check uses Play Integrity and App Attest in release builds. Until Play Integrity is set up (*Releasing*), the assistant answers in debug and profile builds only. Debug and profile builds use the debug provider, which prints a debug token to the device log (`DebugAppCheckProvider`); register it in the Firebase console (App Check, *Manage debug tokens*). The assistant runs in a Firebase app of its own and has a token of its own, printed at the first question. A debug token lets anyone pass as the app: never commit or share it.

#### Google sign-in

"Continue with Google" signs in, or makes the account the first time. Google only accepts an app signed with a key it knows, so the button shows only in a build that is told it can work:

- `tool/build_release.sh` turns it on by itself when `android/app/google-services.json` has a client for the agency's app, as 360 Degrees has for its release key.
- Any other build hides it. To try it with `flutter run`, add the debug key as below, then add `--dart-define=GOOGLE_SIGN_IN=true`.

To add a key, for a new agency or a new computer:

1. Get the SHA-1 of the key the build is signed with: `cd android && ./gradlew signingReport` (`Variant: debug` for `flutter run`, `Variant: release` for the app customers install).
2. Firebase console, project `devv-travels`: *Project settings*, *General*, *Your apps*, the agency's Android app, *Add fingerprint*. In *Authentication*, *Sign-in method*, Google must be enabled.
3. Download `google-services.json` there and put it in `android/app/`.

It is on Android only for now.

#### Chat with an agent

The API opens and ends a chat; its messages are in Firestore, under rules that belong to the backend (`tenant-platform/firestore.rules`). A customer needs a Firebase session to read them. The app opens one at each sign-in with the same email and password, so an account that exists only in the backend's demo data can sign in but not chat. The phone keeps no copy of the messages.

#### The assistant

The assistant in the Help tab is Google's Gemini through Firebase AI Logic, on the free plan. It is given only what the agency publishes (`GET assistant/context`) and what was typed. It runs in a Firebase app of its own, without the customer's sign-in, because the SDK would otherwise send Google their account's token with every question. On the free plan Google may use what is typed and have people read it, so customers accept a notice first and confirm they are 18 or older.

To switch it on (until then it says it isn't available, and points to an agent):

1. Firebase console, project `devv-travels`: *AI Logic*, *Get started*, choose the *Gemini Developer API*, and accept Google's terms. No card is needed.
2. *App Check*: step 1 turns on its enforcement for AI Logic within minutes, and from then on Google refuses a build it doesn't know. For debug and profile builds, add the assistant's debug token (see *Firebase* above), one for each device. Release builds use Play Integrity: see *Releasing*.

The API says which model to ask (`assistant/context`, `model`), so when Google retires one, about once a year, the backend changes it and the app needs no new version.

### The web landing page

The web build is the landing page, a second entry point (`lib/main_landing.dart`) that reuses the app's API layer and branding ([ADR 0006](docs/adr/0006-landing-page-in-flutter-web.md)). It reads the agency's app config, its newest tour, hotel and visa listing, and their photos and reviews (one request per listing, `GET listings/{slug}`). The round picture at the top opens on the logo, then shows the newest tours' featured photos in turn, one every 4 seconds, as at the top of the app's Explore; for visitors who ask for less motion it stays on the logo. Each of the three trip cards shows its listing's featured photo, or a plain coloured box without one. A visa has no picture, so its card is always the coloured box. When the API can't be reached the page still shows, in the colours of the agency's folder. It needs no Firebase and no sign-in.

Run it in Chrome against the local Docker stack (the API allows any origin), or against live:

```sh
flutter run -d chrome -t lib/main_landing.dart --dart-define=AGENCY_DOMAIN=dumaguete.localhost:8000 --dart-define=API_SCHEME=http
flutter run -d chrome -t lib/main_landing.dart --dart-define-from-file=.env
```

Build it as CI does:

```sh
flutter build web --release --wasm -t lib/main_landing.dart --dart-define-from-file=.env
```

What keeps it fast (check it again with a release build after changing any of these):

- `web/index.html` fetches the program, fonts and logo at once instead of one after another. It is made from `tool/agency/web/index.html`: change that one, then run `dart run tool/agency.dart use dumaguete`. `test/web/index_html_test.dart` fails when a font is added or renamed without it.
- `web/_headers` (read by Cloudflare Pages) turns on cross-origin isolation, so Flutter draws on its own thread, and keeps fonts and the logo for a day: a returning visitor may see an old logo once more after it changed.
- `web/privacy.html`, the privacy policy at `/privacy`, is plain HTML made from `tool/agency/web/privacy.html`. Keep what it says true: when the app or the backend starts to collect, share or keep something else, change it and its date in the same branch.
- The first frame draws only the header and hero; the other sections follow in the next one.
- The echoing rings share one clock of 30 steps a second and rest out of sight, so an idle page does almost nothing.

CI deploys each agency's page on every push to `main` to Cloudflare Pages (free plan, [ADR 0004](docs/adr/0004-free-forever-services.md)); the one of 360 Degrees is at `https://360-degrees.devv-travels.world` (and `https://360-degrees-travel.pages.dev`; `360-degrees.pages.dev` belongs to another company). Set up once, in the Cloudflare dashboard and the GitHub repository:

1. For each agency, create a Pages project with the name in its folder (`landing.pages_project`, here `360-degrees-travel`) with *Direct Upload* (upload any placeholder file to create it).
2. Create an API token with the permission *Account, Cloudflare Pages, Edit*.
3. Add the repository secrets `CLOUDFLARE_API_TOKEN` (the token) and `CLOUDFLARE_ACCOUNT_ID` (the account id from the dashboard's sidebar).

4. Add the repository secret `CUSTOMER_API_KEY` (the backend's value of the same name). Without it the page would show no listings, so it isn't deployed.

Until all three secrets exist, the deploy job skips with a warning instead of failing.

The address `360-degrees.devv-travels.world` is a custom domain of the Pages project, with a CNAME record at the DNS provider (Spaceship) pointing to `360-degrees-travel.pages.dev`. Never add a record under the backend's name (such as `get.tenant-360degrees`) unless `tenant-360degrees` has its own A record: the domain's catch-all record then stops covering it, and the API goes down.

### The icon and the opening screen

The app and site icons, and the logo of the opening screen, are made from the agency's `logo_source.png` by `dart run tool/agency.dart use <agency>`.

The opening screen shows before Flutter runs, so its colours are written in the Android and iOS files, by the same command. `test/platform/opening_screen_test.dart` fails when they differ from the app's theme.

### The opening animation

When the app starts, an airplane takes off from a small seaside town, the view goes with it to a boat sailing out from the beach, and the agency's logo and name appear underneath and fade into the app: 4.7 seconds, once per launch, and a tap skips it. The app gets ready underneath meanwhile. It doesn't play when the phone asks for less motion, or when the models can't be loaded within 0.8 seconds. The landing page doesn't have it.

It is in `lib/features/intro/`, apart from the rest: `lib/main.dart` turns it on through `introPreloadProvider`, and `IntroOverlay` lays it over the app in `lib/app/app.dart`. The timing, the paths and the camera are in `domain/intro_moment.dart`, the town in `presentation/seaside_town.dart`; the colours come from the agency's palette, by day in the light theme and by night in the dark one. Why it is drawn without a 3D package is in [ADR 0008](docs/adr/0008-opening-animation-drawn-on-the-canvas.md).

The models are used under [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/), which asks to name their makers:

- [Airplane](https://poly.pizza/m/8ciDd9k8wha) by Poly by Google (`assets/intro/airplane.glb`)
- [Boat (minimalist)](https://poly.pizza/m/0IoH9zbsv0D) by Sébastien Tricheux (`assets/intro/boat.glb`)

### Releasing

The app is given out as one APK, outside Google Play and the App Store. **Publish nothing until the owner names the place and says go.**

Once, before the first release:

Each agency has its own key and its own file in `android/`, named in its folder (`app.signing`): here `key.properties`.

1. Make the release key, and answer its questions. Then copy the file and its password somewhere safe outside this computer: a phone accepts an update only when it is signed with the same key, so losing it means every customer has to uninstall the app first.

   ```sh
   keytool -genkeypair -v -keystore D:/keys/360-degrees.jks -alias release -keyalg RSA -keysize 4096 -validity 10000
   ```

2. Create `android/key.properties` (gitignored, never committed) with four lines: `storeFile` (the path above, with `/`), `storePassword`, `keyAlias` (`release`) and `keyPassword` (the same password).
3. Register the key in Firebase, project `devv-travels`, *Project settings*, the Android app, *Add fingerprint*: its SHA-256 for App Check, and its SHA-1 for Google sign-in. `cd android && ./gradlew signingReport` prints both.
4. Set up App Check without Google Play: enable the *Play Integrity API* in the Google Cloud console of the same project, then in Firebase, *App Check*, register the app with *Play Integrity*. In its advanced settings, do not require the app to be recognised by or licensed through Google Play (`PLAY_RECOGNIZED`, `LICENSED`), or it refuses every copy. It allows 10,000 checks a day for free.

For each version:

1. Raise both numbers of `version` in `pubspec.yaml`, e.g. `1.1.0+2`: the first is what customers see, the second must go up for a phone to accept the update.
2. `bash tool/build_release.sh` builds the agency in use, as `release/<agency>/<version>/<name>-<version>.apk`, against its live API. Give customers only this one: a plain `flutter build apk --release` without `android/key.properties` is signed with the debug key, and could never be updated. Keep the whole folder: without its symbols a crash report can't be read. The script prints the command that sends them to Crashlytics.
3. Install it on a phone over the version before, and try it.
4. Publish the APK. The one of 360 Degrees is a file of a GitHub release of this repository, tagged `360-degrees-v<version>`: its link downloads the APK at once, which the landing page's button needs (Cloudflare Pages takes no file over 25 MB). Then put its version and link in the agency's folder (`app.published_version` and `app.download_page`), and its page on Uptodown if it has one (`app.uptodown_page`, the landing page's second button), and open the link once before merging: a wrong one leaves the button leading nowhere. In the same change, take "coming soon" out of its words there: `landing.page_description` and `landing.share_description`, and its own `landingListingsFooterLink`, `landingInstallBody`, `landingBookBody` and `landingAboutBody` under `texts`. Run `dart run tool/agency.dart use <agency>`. Once that is merged to `main` the landing page leads to it, and apps already installed offer it the next time they start.

The link must start with `https://`. Android asks customers once to allow installing apps from their browser.

### The API contract

`docs/API.md` describes every endpoint, field and error code the app uses, and is the source of truth for them. It is a copy of `API.md` from the `tenant-platform` repository, kept local and never committed ([ADR 0005](docs/adr/0005-api-contract-kept-local.md)). After a fresh clone, copy it into `docs/`, then check it still matches the backend's:

```sh
bash tool/check_api_contract.sh            # expects ../tenant-platform next to this repository
bash tool/check_api_contract.sh <path>     # or pass the tenant-platform path
```

## Checks

The same script runs locally and in CI: generated code is current, formatting, analysis and the full test suite.

```sh
bash .github/scripts/flutter-checks.sh
```

Run the checks a change needs, as `.ai/rules/github.md` (*Checks for Flutter code changes*) describes: none for documentation-only work, and `flutter run` on a device when what the app shows or does changes.

## How the project is run

- **Rules:** [CLAUDE.md](CLAUDE.md), [.ai/rules/flutter.md](.ai/rules/flutter.md) (structure, conventions, packages, speed, tests, Flutter CLI) and [.ai/rules/github.md](.ai/rules/github.md) (commits, branches, pull requests, checks). CI enforces the commit, pull request title and check rules.
- **Domain language:** [GLOSSARY.md](GLOSSARY.md). Use its terms in code, tests and messages.
- **Decisions:** [docs/adr/](docs/adr/), one short record per decision that is hard to reverse.
- **Branches:** every change goes to a sub-branch off `main` and reaches `main` through a pull request. Commits follow Conventional Commits, each with a detailed body.
- **Dependencies:** Dependabot opens weekly update pull requests for Dart packages and GitHub Actions.
- **Services:** free-forever services only, no card; anything paid needs the owner's yes ([ADR 0004](docs/adr/0004-free-forever-services.md)).
