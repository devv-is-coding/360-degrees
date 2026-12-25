import 'package:dgte_degrees/l10n/agency_localizations.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// [child] inside a MaterialApp with the app's localizations, for widget tests.
Widget localizedApp(Widget child) => MaterialApp(
  localizationsDelegates: agencyLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);
