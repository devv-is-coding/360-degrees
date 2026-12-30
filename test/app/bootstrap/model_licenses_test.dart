import 'package:dgte_degrees/app/bootstrap/model_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('names the makers of both 3D models, as their licence asks', () async {
    registerModelLicenses();

    final entries = await LicenseRegistry.licenses.toList();
    for (final (model, maker) in [
      ('Airplane', 'Poly by Google'),
      ('Boat (minimalist)', 'Sébastien Tricheux'),
    ]) {
      final entry = entries.singleWhere((e) => e.packages.contains(model));
      final text = entry.paragraphs.map((p) => p.text).join('\n');
      expect(text, contains(maker));
      expect(text, contains('creativecommons.org/licenses/by/3.0'));
    }
  });
}
