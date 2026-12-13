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
- Use `flutter run --profile` only to measure performance (see section 4), and `--release` only to check a release build. Never judge speed from a debug build.
- Watch the run output and treat any exception, red error screen, overflow warning or failed assertion as a bug to fix, not as noise.
- If no device or emulator is available, say so plainly. Never claim the app was run when it wasn't.

## 6. Tests

Test as much as is reasonable, and double-check that the code really works.

- Write tests alongside every feature and bug fix:
  - **unit tests** for logic, models, repositories and state;
  - **widget tests** for screens and widgets, covering loading, empty, error and success states;
  - **integration tests** (`integration_test/`) for the main user flows.
- For every bug fix, add a test that fails without the fix and passes with it.
- Cover edge cases as well as the happy path: null and empty data, failed network calls, long text, small and large screens.
- Mock or fake outside dependencies (network, storage, platform channels) so tests are fast and reliable.
- Double-check: a green test run is not enough on its own. Also run the app and try the change by hand (section 5) before calling it done.
- Never delete, skip or weaken a test just to make the suite pass.

## 7. Everything else

For any Flutter topic not covered above (navigation, accessibility, internationalization, testing, platform integration, deployment), follow the official Flutter documentation: https://docs.flutter.dev
