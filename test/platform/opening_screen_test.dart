import 'dart:convert';
import 'dart:io';

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The phone draws the opening screen before Flutter runs, from files that can't read the
/// theme. Its colour must be the app's own, or the app flashes when it takes over.
void main() {
  String hex(Brightness brightness) =>
      AppPalette.forBrightness(brightness).paper
          .toARGB32()
          .toRadixString(16)
          .substring(2)
          .toUpperCase();

  for (final (brightness, folder) in [
    (Brightness.light, 'values'),
    (Brightness.dark, 'values-night'),
  ]) {
    test('Android opens in the paper of the ${brightness.name} theme', () {
      final colors = File('android/app/src/main/res/$folder/colors.xml')
          .readAsStringSync();
      expect(
        colors,
        contains('<color name="launch_background">#${hex(brightness)}</color>'),
      );
    });
  }

  test('iOS opens in the paper of both themes', () {
    final colorSet = jsonDecode(
      File('ios/Runner/Assets.xcassets/LaunchBackground.colorset/Contents.json')
          .readAsStringSync(),
    ) as Map<String, Object?>;
    final colors = [
      for (final entry in colorSet['colors']! as List<Object?>)
        ((entry! as Map<String, Object?>)['color']!
                as Map<String, Object?>)['components']!
            as Map<String, Object?>,
    ];
    String hexOf(Map<String, Object?> components) => [
      for (final channel in ['red', 'green', 'blue'])
        (components[channel]! as String).substring(2),
    ].join();
    expect(colors.map(hexOf), [hex(Brightness.light), hex(Brightness.dark)]);
  });
}
