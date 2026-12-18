import 'dart:math' as math;

import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

Branding branding(Color primary, Color accent) => Branding(
  displayName: 'Dumaguete Tours',
  logoUrl: null,
  primaryColor: primary,
  accentColor: accent,
);

void main() {
  test('theme uses branding primary', () {
    for (final brightness in Brightness.values) {
      final theme = buildAppTheme(
        branding(const Color(0xFF0E7490), const Color(0xFFF59E0B)),
        brightness,
      );

      expect(theme.colorScheme.brightness, brightness);
      expect(theme.colorScheme.primary, const Color(0xFF0E7490));
      expect(theme.colorScheme.secondary, const Color(0xFFF59E0B));
    }
  });

  test('low-contrast branding still gives readable text', () {
    for (final color in const [
      Color(0xFFFFFF00),
      Color(0xFF777777),
      Color(0xFF5B1626),
      Color(0xFF1D2B4F),
      Color(0xFFFFFFFF),
      Color(0xFF000000),
      Color(0xFF00FF00),
    ]) {
      for (final brightness in Brightness.values) {
        final scheme = buildAppTheme(
          branding(color, color),
          brightness,
        ).colorScheme;

        expect(
          contrast(scheme.onPrimary, scheme.primary),
          greaterThanOrEqualTo(4.5),
          reason: '$color $brightness onPrimary',
        );
        expect(
          contrast(scheme.onSecondary, scheme.secondary),
          greaterThanOrEqualTo(4.5),
          reason: '$color $brightness onSecondary',
        );
      }
    }
  });

  test('built-in branding uses the 360 Degrees logo colours', () {
    expect(builtInBranding.displayName, '360 Degrees Travel & Tours');
    expect(builtInBranding.logoUrl, isNull);
    expect(builtInBranding.primaryColor, const Color(0xFFA43263));
    expect(builtInBranding.accentColor, const Color(0xFF453E68));
  });
}
