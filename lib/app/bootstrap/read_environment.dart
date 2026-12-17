import 'package:dgte_degrees/core/config/app_environment.dart';

/// What [readEnvironment] found: the environment, or why there is none.
typedef EnvironmentRead = ({AppEnvironment? environment, String? problem});

/// Reads the app's environment with [read] (in the app, [AppEnvironment.fromDefines]).
///
/// A build without its `--dart-define`s, such as a debug build opened from the launcher icon
/// instead of `flutter run`, or with invalid ones, gives a [EnvironmentRead.problem] instead of
/// throwing, so `main` can show a screen that says so rather than hang on the splash screen.
EnvironmentRead readEnvironment(AppEnvironment Function() read) {
  try {
    return (environment: read(), problem: null);
  } on StateError catch (error) {
    return (environment: null, problem: error.message);
  } on ArgumentError catch (error) {
    return (environment: null, problem: error.toString());
  }
}
