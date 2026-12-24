import 'dart:async';

import 'package:dgte_degrees/app/bootstrap/crash_handlers.dart';
import 'package:dgte_degrees/firebase_options.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Starts Firebase before the first frame: crash reporting through Crashlytics and App Check.
///
/// Crashlytics sends reports only outside debug builds. App Check uses Play Integrity and
/// App Attest in release. Debug and profile builds don't come from a store, so they use the
/// debug providers (their token is printed to the log, to register in the Firebase console).
/// On the web only Firebase itself starts: Crashlytics has no web SDK, and App Check comes with
/// the landing page (Phase 9).
///
/// The app talks to the agency's API without Firebase, so a failure here is logged and the
/// app starts anyway.
Future<void> setUpFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    if (kIsWeb) return;

    final crashlytics = FirebaseCrashlytics.instance;
    await crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);
    installCrashHandlers(
      (error, stack, {required fatal}) =>
          unawaited(crashlytics.recordError(error, stack, fatal: fatal)),
    );

    await activateAppCheck(Firebase.app());
  } on Exception catch (error, stack) {
    debugPrint('Firebase did not start: $error\n$stack');
  }
}

/// Has [app] prove to Firebase that its requests come from this app.
Future<void> activateAppCheck(FirebaseApp app) =>
    FirebaseAppCheck.instanceFor(app: app).activate(
      providerAndroid: kReleaseMode
          ? const AndroidPlayIntegrityProvider()
          : const AndroidDebugProvider(),
      providerApple: kReleaseMode
          ? const AppleAppAttestWithDeviceCheckFallbackProvider()
          : const AppleDebugProvider(),
    );
