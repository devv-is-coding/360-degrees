import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/app/bootstrap/firebase_setup.dart';
import 'package:dgte_degrees/app/bootstrap/font_licenses.dart';
import 'package:dgte_degrees/app/bootstrap/missing_settings_app.dart';
import 'package:dgte_degrees/app/bootstrap/read_environment.dart';
import 'package:dgte_degrees/app/provider_retry.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicenses();
  // Read the --dart-defines first. A build without AGENCY_DOMAIN (such as a debug build opened
  // from the launcher icon instead of `flutter run`), or a release build with http or
  // DEV_CONNECT_HOST, shows a screen that says so instead of the app (README.md, Getting started).
  final read = readEnvironment(AppEnvironment.fromDefines);
  final environment = read.environment;
  if (environment == null) {
    debugPrint('The app cannot start: ${read.problem}');
    runApp(
      ProviderScope(
        child: MissingSettingsApp(detail: kDebugMode ? read.problem : null),
      ),
    );
    return;
  }

  await setUpFirebase();
  runApp(
    ProviderScope(
      retry: noProviderRetry,
      overrides: [appEnvironmentProvider.overrideWithValue(environment)],
      child: const App(),
    ),
  );
}
