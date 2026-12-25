import 'package:dgte_degrees/l10n/agency_texts_en.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The app's texts with the agency's own words in them, and Flutter's: what every app here
/// uses in place of [AppLocalizations.localizationsDelegates].
const List<LocalizationsDelegate<Object?>> agencyLocalizationsDelegates = [
  // The first delegate of a type is the one used.
  _AgencyTextsDelegate(),
  ...AppLocalizations.localizationsDelegates,
];

class _AgencyTextsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AgencyTextsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AgencyTextsEn());

  @override
  bool shouldReload(_AgencyTextsDelegate old) => false;
}
