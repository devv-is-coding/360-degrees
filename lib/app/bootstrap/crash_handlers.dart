import 'package:flutter/foundation.dart';

/// Sends one error to the crash reporter (Crashlytics in the app, a fake in tests).
typedef CrashRecorder = void Function(
  Object error,
  StackTrace? stack, {
  required bool fatal,
});

/// Routes every uncaught error to [record] as fatal: errors the Flutter framework catches
/// (build, layout, paint) and errors no zone or future handled. Framework errors are still
/// printed to the console.
void installCrashHandlers(CrashRecorder record) {
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    record(details.exception, details.stack, fatal: true);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    record(error, stack, fatal: true);
    return true;
  };
}
