// Made by `dart run tool/agency.dart use dumaguete`: change agencies/dumaguete/agency.yaml.

import 'package:dgte_degrees/l10n/app_localizations_en.dart';

/// The app's English texts, with the agency's own words in place of the shared ones.
class AgencyTextsEn extends AppLocalizationsEn {
  AgencyTextsEn([super.locale]);

  @override
  String landingHeroBody(String agencyName) =>
      'Beautiful places, brilliant people, and one easy way to book them. $agencyName, your travel agency in Dumaguete City, is bringing its tours, hotel stays and visa services to an app.';

  @override
  String get landingWonderMark => '360°';
}
