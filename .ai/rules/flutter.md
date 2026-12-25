# Flutter rules

Apply these rules to all Flutter and Dart work in this project. For anything they don't cover, follow the official Flutter documentation at https://docs.flutter.dev and the Dart guides at https://dart.dev/guides.

## 1. Structure

Use the standard Flutter project structure: scalable, easy to use and easy to maintain.

- Organize `lib/` **feature-first**: each feature gets its own folder, and code shared by several features goes in `core/` or `shared/`.

  ```
  lib/
  ├── main.dart
  ├── app/            # app widget, routing, theme
  ├── core/           # shared services, utils, constants, errors
  ├── shared/         # widgets reused across features
  └── features/
      └── <feature>/
          ├── data/          # models, repositories, API/data sources
          ├── domain/        # entities, business logic (only when the feature needs it)
          └── presentation/  # screens, widgets, state
  ```

- One public widget or class per file; the file name is the class name in `snake_case`.
- Mirror `lib/` in `test/`, so `lib/features/auth/...` is tested in `test/features/auth/...`.
- Keep platform folders (`android/`, `ios/`, `web/`) for platform configuration only.

## 2. Conventions

Follow the conventions most senior Flutter developers use.

- Follow [Effective Dart](https://dart.dev/effective-dart) for style, naming, documentation and usage. Code must pass `flutter analyze` with no issues under `flutter_lints`, and must be formatted with `dart format`.
- Naming: `UpperCamelCase` for types, `lowerCamelCase` for members and variables, `snake_case` for files and folders.
- Prefer small, composable widgets over large `build` methods. Extract a widget class rather than a helper method that returns a widget.
- Keep business logic out of widgets: it goes in the state layer and repositories.
- Use the app theme (`ThemeData`, `ColorScheme`, `TextTheme`) instead of hard-coded colors, text styles and sizes.
- The code is shared by several agencies. Whatever belongs to one of them (names, addresses, ids, colors, fonts, corners, logos, its own words) lives only in its folder, `agencies/<agency>/`, never in `lib/`: read it from `currentAgency`, `agency_look.dart`, the theme or `AppLocalizations` (`agencies/README.md`).
- Use null safety properly: avoid `!` unless the value is guaranteed, and handle the null case.
- Use one state-management approach across the whole app. Don't mix several.

## 3. Libraries

Don't build from scratch what an existing library already does well.

- Before writing a feature, search [pub.dev](https://pub.dev) for an established package that covers it.
- Choose packages that are well maintained: high pub points and likes, recent releases, null safe, compatible with the project's SDK, and preferably a Flutter Favorite or published by a verified publisher.
- Write it from scratch only when no suitable library exists, or when the existing ones are unmaintained or don't fit. Say why when you do.
- Add packages with `flutter pub add`. Don't add a package for something the Flutter SDK already provides.

## 4. Speed

Performance must be top notch, on old, low-end phones as well as new ones.

- Use `const` constructors and widgets wherever possible.
- Build long or unbounded lists lazily (`ListView.builder`, `GridView.builder`, slivers). Never render a large list all at once.
- Keep rebuilds narrow: scope state so that only the widgets that depend on it rebuild.
- Keep `build` methods pure and cheap. No network calls, heavy computation or object allocation loops inside `build`.
- Move heavy work (JSON parsing of large payloads, image processing) off the UI thread with `compute` or isolates.
- Size and cache images: request the size you display, use `cacheWidth`/`cacheHeight`, and cache network images.
- Avoid costly effects on large areas (`Opacity` on big subtrees, `saveLayer`, heavy blur, clipping that isn't needed). Prefer cheaper alternatives such as `FadeTransition` or colors with alpha.
- Dispose controllers, streams, animation controllers and listeners.
- Profile in **profile mode** on a real low-end device with Flutter DevTools before calling performance work done. Target 60 fps with no jank.
- Follow the official [performance best practices](https://docs.flutter.dev/perf/best-practices).

## 5. Running the app

Use Flutter's own development run command to run and try the app.

- Run it with `flutter run` (debug mode, with hot reload and hot restart). Check the available targets first with `flutter devices`, and pick one with `-d <device-id>`.
- **The user's phone comes first** (the user's rule, 2026-12-24): when `flutter devices` lists a physical phone, test on it before any emulator. Use the Android Studio emulator only when no phone is connected, or for what the phone can't show (another screen size or Android version), and say why. When another app is open on the phone, install without touching or capturing the screen, and ask the user to open the app.
- Use `flutter run --profile` only to measure performance (see section 4), and `--release` only to check a release build. Never judge speed from a debug build.
- Watch the run output and treat any exception, red error screen, overflow warning or failed assertion as a bug to fix, not as noise.
- If no device or emulator is available, say so plainly. Never claim the app was run when it wasn't.

## 6. Tests

Test the Flutter code a change touches, and double-check that it really works. Work that doesn't change Flutter code (docs, rule files, `.gitignore`) needs no tests or checks: see *Checks for Flutter code changes* in `.ai/rules/github.md`.

- Run only the tests the change needs: the tests for the changed code, plus the full suite only when the change reaches shared code or dependencies (same section in `.ai/rules/github.md`).
- Write tests alongside every feature and bug fix:
  - **unit tests** for logic, models, repositories and state;
  - **widget tests** for screens and widgets, covering loading, empty, error and success states;
  - **integration tests** (`integration_test/`) for the main user flows.
- For every bug fix, add a test that fails without the fix and passes with it.
- Cover edge cases as well as the happy path: null and empty data, failed network calls, long text, small and large screens.
- Mock or fake outside dependencies (network, storage, platform channels) so tests are fast and reliable.
- Double-check: when a change alters what the app shows or does, a green test run is not enough on its own. Also run the app and try the change by hand (section 5) before calling it done.
- Never delete, skip or weaken a test just to make the suite pass.

## 7. Always use Flutter commands

Always use the Flutter and Dart CLI for any job it covers, instead of doing it by hand or with other tools. For example:

- add, remove and upgrade packages with `flutter pub add` / `flutter pub remove` / `flutter pub upgrade`, never by editing `pubspec.yaml` by hand;
- apply automated fixes with `dart fix --apply` and formatting with `dart format`;
- generate code, icons, splash screens and translations with `dart run build_runner`, `dart run tool/agency.dart use <agency>` (icons, opening screens and everything else of an agency's look: `agencies/README.md`) and `flutter gen-l10n`;
- clean builds with `flutter clean`, never by deleting `build/` or `.dart_tool/` by hand;
- run, test and build with `flutter run`, `flutter test` and `flutter build`.

Use the cheat sheet below to pick the right command. For a command or flag it doesn't list, check `flutter help <command>` or the official CLI docs.

### Flutter CLI cheat sheet

#### Essential commands

| Command | Purpose |
|---|---|
| `flutter doctor` | Check Flutter installation |
| `flutter doctor -v` | Detailed diagnostics |
| `flutter --version` | Show Flutter version |
| `flutter upgrade` | Upgrade Flutter SDK |
| `flutter downgrade` | Downgrade Flutter SDK |
| `flutter channel` | Show current channel |
| `flutter channel stable` | Switch to stable channel |
| `flutter precache` | Download development artifacts |
| `flutter help` | Show available commands |
| `flutter help run` | Show run command help |

#### Development and running

| Command | Purpose |
|---|---|
| `flutter run` | Run application |
| `flutter run -d chrome` | Run in Chrome |
| `flutter run -d android` | Run on Android |
| `flutter run -d ios` | Run on iOS |
| `flutter run -d windows` | Run on Windows |
| `flutter run -d linux` | Run on Linux |
| `flutter run -d macos` | Run on macOS |
| `flutter run --debug` | Debug mode |
| `flutter run --profile` | Profile mode |
| `flutter run --release` | Release mode |
| `flutter run -v` | Verbose output |
| `flutter devices` | List connected devices |
| `flutter emulators` | List available emulators |
| `flutter emulators --launch <id>` | Launch emulator |

This project currently has the Android, iOS and web platforms only. The desktop targets (`windows`, `linux`, `macos`) need their platform added first.

Keys while `flutter run` is running:

| Key | Purpose |
|---|---|
| `r` | Hot reload |
| `R` | Hot restart |
| `h` | Show interactive commands |
| `q` | Quit |
| `d` | Detach |
| `c` | Clear terminal |

#### Dependencies and packages

| Command | Purpose |
|---|---|
| `flutter pub get` | Install dependencies |
| `flutter pub add package_name` | Add package |
| `flutter pub add dev:package_name` | Add dev dependency |
| `flutter pub remove package_name` | Remove package |
| `flutter pub upgrade` | Upgrade dependencies |
| `flutter pub upgrade --major-versions` | Upgrade major versions |
| `flutter pub outdated` | Check outdated packages |
| `flutter pub deps` | Show dependency tree |
| `flutter pub cache repair` | Repair package cache |
| `flutter pub cache clean` | Clear package cache |

#### Code quality and formatting

| Command | Purpose |
|---|---|
| `flutter analyze` | Analyze Flutter project |
| `flutter analyze --suggestions` | Show additional suggestions |
| `dart analyze` | Analyze Dart code |
| `dart format .` | Format all Dart files |
| `dart format lib/` | Format lib directory |
| `dart fix --dry-run` | Preview automated fixes |
| `dart fix --apply` | Apply automated fixes |

#### Testing and debugging

| Command | Purpose |
|---|---|
| `flutter test` | Run all tests |
| `flutter test test/example_test.dart` | Run specific test |
| `flutter test --coverage` | Generate coverage |
| `flutter test integration_test` | Run integration tests |
| `flutter drive` | Run integration tests with a driver |
| `flutter logs` | Show device logs |
| `flutter attach` | Attach to running application |
| `flutter screenshot` | Capture device screenshot |

#### Build and production

| Command | Purpose |
|---|---|
| `flutter build apk` | Build Android APK |
| `flutter build apk --release` | Release APK |
| `flutter build apk --split-per-abi` | Separate APK architectures |
| `flutter build appbundle` | Build Android AAB |
| `flutter build ios` | Build iOS application |
| `flutter build ipa` | Build iOS IPA |
| `flutter build web` | Build web application |
| `flutter build windows` | Build Windows application |
| `flutter build linux` | Build Linux application |
| `flutter build macos` | Build macOS application |

Advanced build options:

```
flutter build apk --obfuscate --split-debug-info=build/symbols
flutter build appbundle --release
flutter build web --release
flutter build apk --dart-define=API_URL=https://api.example.com
```

#### Cleaning and maintenance

| Command | Purpose |
|---|---|
| `flutter clean` | Remove build artifacts |
| `flutter pub get` | Restore dependencies |
| `flutter precache` | Download development artifacts |
| `flutter upgrade` | Upgrade Flutter |
| `flutter doctor` | Diagnose environment |

#### Device and emulator management

| Command | Purpose |
|---|---|
| `flutter devices` | List devices |
| `flutter emulators` | List emulators |
| `flutter emulators --launch <id>` | Launch emulator |
| `flutter run -d <device-id>` | Run on specific device |
| `flutter install` | Install application |
| `flutter attach -d <device-id>` | Attach to device |

Android ADB commands (this app's id is `world.devvtravels.dumaguete`):

```
adb devices
adb install build/app/outputs/flutter-apk/app-release.apk
adb uninstall world.devvtravels.dumaguete
adb logcat
adb shell
adb reboot
```

#### Code generation

For Freezed, json_serializable, injectable and build_runner:

```
dart run build_runner build
dart run build_runner build --delete-conflicting-outputs
dart run build_runner watch
```

Other generators:

```
dart run tool/agency.dart use dumaguete
flutter gen-l10n
```

#### Environment and configuration

| Command | Purpose |
|---|---|
| `flutter config` | View Flutter configuration |
| `flutter config --enable-web` | Enable web |
| `flutter config --enable-windows-desktop` | Enable Windows |
| `flutter config --enable-macos-desktop` | Enable macOS |
| `flutter config --enable-linux-desktop` | Enable Linux |
| `flutter config --no-analytics` | Disable analytics |
| `flutter config --list` | List configuration |
| `flutter channel stable` | Switch to stable channel |

#### Dart CLI commands

| Command | Purpose |
|---|---|
| `dart --version` | Show Dart version |
| `dart --help` | Show Dart commands |
| `dart analyze` | Analyze code |
| `dart format .` | Format Dart files |
| `dart fix --apply` | Apply fixes |
| `dart pub get` | Get dependencies |
| `dart pub upgrade` | Upgrade dependencies |
| `dart run` | Run Dart program |
| `dart compile exe bin/main.dart` | Compile native executable |
| `dart compile js bin/main.dart` | Compile JavaScript |
| `dart compile wasm bin/main.dart` | Compile WebAssembly |

In a Flutter project, prefer `flutter pub` over `dart pub`.

#### Advanced Flutter commands

| Command | Purpose |
|---|---|
| `flutter symbolize` | Decode obfuscated stack traces |
| `flutter assemble` | Low-level build operation |
| `flutter custom-devices list` | List custom devices |
| `flutter custom-devices add` | Add custom device |
| `flutter custom-devices delete` | Delete custom device |
| `flutter bash-completion` | Generate Bash autocomplete |
| `flutter help --verbose` | Detailed CLI reference |

#### Recommended workflows

Start development:

```
flutter doctor
flutter pub get
flutter devices
flutter run
```

Add a dependency:

```
flutter pub add dio
flutter pub get
```

Before ending a task or committing work that changes Flutter code: run the checks that change needs, as listed in `.ai/rules/github.md` (*Checks for Flutter code changes*).

Production build:

```
flutter clean
flutter pub get
flutter test
flutter build appbundle --release
```

Troubleshooting:

```
flutter doctor -v
flutter clean
flutter pub get
flutter run -v
```

#### Official documentation

- Flutter CLI: https://docs.flutter.dev/reference/flutter-cli
- Dart CLI: https://dart.dev/tools/dart-tool
- Flutter testing: https://docs.flutter.dev/testing
- Flutter deployment: https://docs.flutter.dev/deployment

## 8. Data always comes from the API

Everything the app and the landing page show as data comes from the API (`docs/API.md`): listings, photos, prices, dates, reviews, ratings, contacts, branding. Never use mock data (the user's rule, 2026-12-18).

- Never ship mock, sample, placeholder or made-up data, or content that stands in for it: no example listings or cards, stock photos, invented reviews, ratings, prices, dates or contact details.
- When the API has nothing to show, or the call fails, hide that part or show an honest empty or error state. Never fill the gap with invented content.
- When a screen needs data the API doesn't give, don't make it up: tell the user, and add a plain English line for the backend to `frontend_needs.md`. The backend comes first.
- Tests are the only place for stand-in data: they fake the API with fixtures copied from `docs/API.md` or from the local backend's real answers (section 6). Test data never goes into `lib/`.

## 9. Everything else

For any Flutter topic not covered above (navigation, accessibility, internationalization, testing, platform integration, deployment), follow the official Flutter documentation: https://docs.flutter.dev
