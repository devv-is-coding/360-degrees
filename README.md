# 360 Degrees Travel & Tours

The customer app of 360 Degrees Travel & Tours, a travel agency in Dumaguete. Customers browse the agency's tours, hotel stays and visa services, book and pay, follow their bookings, chat with the agency and check in on their trips.

The app runs on Android and iOS. The web build is a landing page for the agency: it promotes the app and links to the stores, with no sign-in and no booking.

It talks only to the agency's own REST API, on the travel-agency platform (the `tenant-platform` repository), and uses the platform's shared Firebase project for sign-in, chat messages and the AI assistant.

> **Status:** built: the web landing page, accounts, the catalog, bookings and payments, reviews, saved trips, alerts, the chat with an agent and the assistant. Still to come: checking in with QR codes and the release itself.

## Identity

| | |
| --- | --- |
| Store name | 360 Degrees Travel & Tours |
| Name under the icon | 360 Degrees |
| Android application id, iOS bundle id | `world.devvtravels.dumaguete` |
| Agency API | `https://360degrees.devv-travels.world/api/v1/` (live), `http://dumaguete.localhost:8000/api/v1/` (local Docker stack) |

## Getting started

Requirements: Flutter 3.50.3 (stable, Dart 3.14.3), the Android SDK, and an emulator or Android phone. iOS builds need a Mac: here they run in CI only.

```sh
git config core.hooksPath .githooks
flutter pub get
flutter devices
```

The first line turns on the git hooks that stop a commit or push holding sensitive data (`.ai/rules/github.md`, *Never push sensitive data*).

Development uses the backend's local Docker stack (the `tenant-platform` repository) first, and the live API later: see [ADR 0003](docs/adr/0003-local-docker-backend-first.md).

The app is told which agency to talk to with `--dart-define`s; it refuses to start without `AGENCY_DOMAIN`.

| Define | Value |
|---|---|
| `AGENCY_DOMAIN` | Required. The agency's host, with its port if any, no scheme or path |
| `API_SCHEME` | `https` (default), or `http` for the local Docker stack |
| `CUSTOMER_API_KEY` | The key the API asks for, sent as `X-App-Key`. The live API refuses requests without it; a local stack with no key set ignores it. Never commit it, and never use the backend's own `APP_KEY` here: that is its master secret |
| `DEV_CONNECT_HOST` | Debug and profile builds only. The host the connection is opened to, while requests keep the agency domain |

A release build refuses `API_SCHEME=http` and `DEV_CONNECT_HOST`.

Against the local Docker stack, on an Android emulator or phone (`adb reverse` makes the computer's port 8000 the device's `127.0.0.1:8000`):

```sh
adb reverse tcp:8000 tcp:8000
flutter run -d <device-id> --dart-define=AGENCY_DOMAIN=dumaguete.localhost:8000 --dart-define=API_SCHEME=http --dart-define=DEV_CONNECT_HOST=127.0.0.1
```

Against the live API, copy `.env.example` to `.env` (gitignored), fill in the agency's domain and the key there, then:

```sh
flutter run -d <device-id> --dart-define-from-file=.env
```

The key keeps casual callers out, nothing more: anyone can read it out of the app or the landing page. What protects a customer's data is signing in.

On Windows, always run Flutter from the same spelling of the folder, `D:\...`, not `d:\...`. Flutter takes the two for different projects, and switching between them deletes the generated localizations in `lib/l10n/`. If they go missing, run `flutter gen-l10n`.

### Firebase

The app uses the platform's Firebase project, `devv-travels`. Its config files (`lib/firebase_options.dart`, `android/app/google-services.json`, `firebase.json`) were written by `flutterfire configure` and hold only public identifiers, so they are committed. Rerun `flutterfire configure` after adding a platform or a Firebase package that needs a Gradle plugin.

- Crashlytics reports crashes from profile and release builds only; debug builds send nothing.
- App Check uses Play Integrity and App Attest in release builds. Debug and profile builds use the debug provider, which prints a debug token to the device log (`DebugAppCheckProvider`); register it in the Firebase console (App Check, *Manage debug tokens*). The assistant runs in a Firebase app of its own and has a token of its own, printed at the first question. A debug token lets anyone pass as the app: never commit or share it.

#### Google sign-in

"Continue with Google" is hidden until the build is told it can work, because Google only accepts an app whose signing key it knows. To switch it on:

1. Get the SHA-1 of the key the build is signed with: `cd android && ./gradlew signingReport` (`Variant: debug` for `flutter run`; for the store, the app signing key in the Play Console).
2. Firebase console, project `devv-travels`: *Project settings*, *General*, *Your apps*, the Android app `world.devvtravels.dumaguete`, *Add fingerprint*. In *Authentication*, *Sign-in method*, Google must be enabled.
3. Download `google-services.json` there and put it in `android/app/`.
4. Add `--dart-define=GOOGLE_SIGN_IN=true` to the run or build command.

It is on Android only for now.

#### Chat with an agent

The API opens and ends a chat; its messages are in Firestore, under rules that belong to the backend (`tenant-platform/firestore.rules`). A customer needs a Firebase session to read them. The app opens one at each sign-in with the same email and password, so an account that exists only in the backend's demo data can sign in but not chat. The phone keeps no copy of the messages.

#### The assistant

The assistant in the Help tab is Google's Gemini through Firebase AI Logic, on the free plan. It is given only what the agency publishes (`GET assistant/context`) and what was typed. It runs in a Firebase app of its own, without the customer's sign-in, because the SDK would otherwise send Google their account's token with every question. On the free plan Google may use what is typed and have people read it, so customers accept a notice first and confirm they are 18 or older.

To switch it on (until then it says it isn't available, and points to an agent):

1. Firebase console, project `devv-travels`: *AI Logic*, *Get started*, choose the *Gemini Developer API*, and accept Google's terms. No card is needed.
2. *App Check*: step 1 turns on its enforcement for AI Logic within minutes, and from then on Google refuses a build it doesn't know. For debug and profile builds, add the assistant's debug token (see *Firebase* above), one for each device. Release builds use Play Integrity, whose setup goes through the Play Console.

The model is the constant `_model` in `lib/app/bootstrap/firebase_assistant_model.dart`; Google retires models about once a year.

### The web landing page

The web build is the landing page, a second entry point (`lib/main_landing.dart`) that reuses the app's API layer and branding ([ADR 0006](docs/adr/0006-landing-page-in-flutter-web.md)). It reads the agency's app config, its newest tour, hotel and visa listing, and their photos and reviews (one request per listing, `GET listings/{slug}`). Each of the three trip cards shows its listing's featured photo, or a plain coloured box without one. When the API can't be reached the page still shows, in the 360 Degrees logo colours. It needs no Firebase and no sign-in.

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

- `web/index.html` fetches the program, fonts and logo at once instead of one after another. `test/web/index_html_test.dart` fails when a font is added or renamed without it.
- `web/_headers` (read by Cloudflare Pages) turns on cross-origin isolation, so Flutter draws on its own thread, and keeps fonts and the logo for a week: give a changed logo a new file name, or returning visitors see the old one until then.
- The first frame draws only the header and hero; the other sections follow in the next one.
- The echoing rings share one clock of 30 steps a second and rest out of sight, so an idle page does almost nothing.

CI deploys every push to `main` to Cloudflare Pages (free plan, [ADR 0004](docs/adr/0004-free-forever-services.md)), at `https://360-degrees.devv-travels.world` (and `https://360-degrees-travel.pages.dev`; `360-degrees.pages.dev` belongs to another company). Set up once, in the Cloudflare dashboard and the GitHub repository:

1. Create a Pages project named `360-degrees-travel` with *Direct Upload* (upload any placeholder file to create it).
2. Create an API token with the permission *Account, Cloudflare Pages, Edit*.
3. Add the repository secrets `CLOUDFLARE_API_TOKEN` (the token) and `CLOUDFLARE_ACCOUNT_ID` (the account id from the dashboard's sidebar).

4. Add the repository secret `CUSTOMER_API_KEY` (the backend's value of the same name). Without it the page would show no listings, so it isn't deployed.

Until all three secrets exist, the deploy job skips with a warning instead of failing.

The address `360-degrees.devv-travels.world` is a custom domain of the Pages project, with a CNAME record at the DNS provider (Spaceship) pointing to `360-degrees-travel.pages.dev`. Never add a record under the backend's name (such as `get.360degrees`) unless `360degrees` has its own A record: the domain's catch-all record then stops covering `360degrees`, and the API goes down.

### The icon and the opening screen

The app and site icons come from `assets/branding/logo_source.png`. After changing it or `flutter_launcher_icons.yaml`:

1. Run `dart run flutter_launcher_icons`.
2. Undo two faults of that tool: `git restore ios/Runner.xcodeproj/project.pbxproj ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json`, and delete the 50x50, 57x57 and 72x72 icons it adds next to that last file.
3. Cut the logo to its circle for the opening screens: `android/app/src/main/res/drawable-xxhdpi/launch_logo.png` (384 px) and `LaunchImage` in `ios/Runner/Assets.xcassets/` (128, 256 and 384 px).

The opening screen shows before Flutter runs, so its colours are written in the Android and iOS files. `test/platform/opening_screen_test.dart` fails when they differ from the app's theme.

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
