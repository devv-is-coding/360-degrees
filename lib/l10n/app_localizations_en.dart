// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => '360 Degrees';

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabNotifications => 'Notifications';

  @override
  String get tabAccount => 'Account';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get loading => 'Loading';

  @override
  String get retry => 'Try again';

  @override
  String get errorOffline =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get readOnlyFallback =>
      'The agency is not taking changes right now. You can still look around.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get missingSettingsTitle => 'This build is missing its settings';

  @override
  String get missingSettingsBody =>
      'It doesn\'t know which agency to connect to. Start it with flutter run and the --dart-define values in README.md.';
}
