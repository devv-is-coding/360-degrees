import 'package:flutter/foundation.dart';

/// Lists the makers of the opening animation's 3D models with the app's other licences: the
/// models are free to use (CC BY 3.0) as long as their makers are named.
void registerModelLicenses() {
  for (final (title, maker, page) in const [
    ('Airplane', 'Poly by Google', 'https://poly.pizza/m/8ciDd9k8wha'),
    (
      'Boat (minimalist)',
      'Sébastien Tricheux',
      'https://poly.pizza/m/0IoH9zbsv0D',
    ),
  ]) {
    LicenseRegistry.addLicense(
      () => Stream.value(
        LicenseEntryWithLineBreaks(
          [title],
          '"$title" by $maker, $page\n\n'
          'Licensed under Creative Commons Attribution 3.0 (CC BY 3.0): '
          'https://creativecommons.org/licenses/by/3.0/\n\n'
          'Shown in the opening animation, resized, lit and animated by this app.',
        ),
      ),
    );
  }
}
