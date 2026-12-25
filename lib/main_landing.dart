import 'package:dgte_degrees/app/bootstrap/font_licenses.dart';
import 'package:dgte_degrees/app/bootstrap/missing_settings_app.dart';
import 'package:dgte_degrees/app/bootstrap/read_environment.dart';
import 'package:dgte_degrees/app/provider_retry.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/features/landing/data/newest_tours_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_app.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The web landing page: `flutter run -d chrome -t lib/main_landing.dart` with the same
/// `--dart-define` values as the app (README.md). No Firebase, no sign-in, no booking: it
/// reads only `app-config` and the newest `listings`.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Flutter web builds its accessibility tree only once asked, behind a hidden "Enable
  // accessibility" button. Turn it on by itself, so screen readers can read the page, but
  // after the first frame, which it would hold up.
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => SemanticsBinding.instance.ensureSemantics(),
  );
  registerFontLicenses();

  final read = readEnvironment(AppEnvironment.fromDefines);
  final environment = read.environment;
  if (environment == null) {
    debugPrint('The landing page cannot start: ${read.problem}');
    runApp(
      ProviderScope(
        child: MissingSettingsApp(detail: kDebugMode ? read.problem : null),
      ),
    );
    return;
  }

  final container = ProviderContainer(
    retry: noProviderRetry,
    overrides: [appEnvironmentProvider.overrideWithValue(environment)],
  );
  // Ask for the agency's details and its tours now, so they are on their way while the first
  // frame is drawn, and the tours need not wait for the details. The page handles a failure when
  // it reads the same providers.
  container.read(appConfigProvider.future).ignore();
  container.listen(newestToursProvider, (_, _) {}, onError: (_, _) {});
  runApp(
    UncontrolledProviderScope(container: container, child: const LandingApp()),
  );
}
