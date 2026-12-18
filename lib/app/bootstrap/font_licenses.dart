import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Lists the bundled fonts' licences (SIL OFL 1.1) with the app's other licences, as the
/// licence asks of anyone shipping the fonts.
void registerFontLicenses() {
  for (final (family, asset) in const [
    ('DM Sans', 'assets/fonts/DMSans-OFL.txt'),
    ('Fraunces', 'assets/fonts/Fraunces-OFL.txt'),
  ]) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString(asset);
      yield LicenseEntryWithLineBreaks([family], text);
    });
  }
}
