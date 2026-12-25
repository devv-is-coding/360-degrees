import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lists the licences of the agency's bundled fonts with the app's other licences, as a font's
/// licence asks of anyone shipping it.
void registerFontLicenses() {
  for (final (family, asset) in [
    (textFontName, currentAgency.textFontLicense),
    (accentFontName, currentAgency.accentFontLicense),
  ]) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString(asset);
      yield LicenseEntryWithLineBreaks([family], text);
    });
  }
}
