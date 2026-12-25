import 'package:dgte_degrees/app/bootstrap/font_licenses.dart';
import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('lists each bundled font licence with the other licences', () async {
    registerFontLicenses();

    final entries = await LicenseRegistry.licenses.toList();
    for (final family in [textFontName, accentFontName]) {
      final font = entries.where((entry) => entry.packages.contains(family));
      expect(font, hasLength(1), reason: family);
      final text = font.single.paragraphs.map((p) => p.text).join('\n');
      expect(text, contains('SIL OPEN FONT LICENSE'));
      expect(text, contains(family));
    }
  });
}
