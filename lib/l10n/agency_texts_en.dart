// Made by `dart run tool/agency.dart use dumaguete`: change agencies/dumaguete/agency.yaml.

import 'package:dgte_degrees/l10n/app_localizations_en.dart';

/// The app's English texts, with the agency's own words in place of the shared ones.
class AgencyTextsEn extends AppLocalizationsEn {
  AgencyTextsEn([super.locale]);

  @override
  String landingHeroBody(String agencyName) =>
      'Beautiful places, brilliant people, and one easy way to book them. $agencyName, your travel agency in Dumaguete City, has its tours, hotel stays and visa services in one app.';

  @override
  String get landingWonderMark => '360°';

  @override
  String get landingListingsFooterLink => 'Get it on your phone';

  @override
  String landingInstallBody(String agencyName) =>
      'The $agencyName app is here for Android. Turn your “one day” into a departure date.';

  @override
  String landingBookBody(String agencyName) =>
      'Would you rather talk to someone? You can also book any trip with $agencyName directly. Message us, call or visit the office.';

  @override
  String get landingAboutBody =>
      'The best trips aren\'t just about where you go. They\'re about how you feel when you get there: looked after, inspired, and fully in the moment. Now all of it fits in your pocket.';
}
