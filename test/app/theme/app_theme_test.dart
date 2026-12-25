import 'dart:math' as math;

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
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

const anyAgencyColour = [
  Color(0xFFFFFF00),
  Color(0xFF777777),
  Color(0xFF5B1626),
  Color(0xFF1D2B4F),
  Color(0xFFA43263),
  Color(0xFFFFFFFF),
  Color(0xFF000000),
  Color(0xFF00FF00),
];

void main() {
  test('a brand colour that reads stays exact', () {
    for (final color in const [Color(0xFFA43263), Color(0xFF5B1626)]) {
      final scheme = buildAppTheme(
        branding(color, const Color(0xFFF59E0B)),
        Brightness.light,
      ).colorScheme;

      expect(scheme.primary, color);
      expect(scheme.secondary, const Color(0xFFF59E0B));
    }
    // Pale enough for the dark paper already.
    expect(
      buildAppTheme(
        branding(const Color(0xFFF59E0B), const Color(0xFFF59E0B)),
        Brightness.dark,
      ).colorScheme.primary,
      const Color(0xFFF59E0B),
    );
  });

  test('an unreadable brand colour is moved until it reads', () {
    for (final color in anyAgencyColour) {
      for (final brightness in Brightness.values) {
        final scheme = buildAppTheme(
          branding(color, color),
          brightness,
        ).colorScheme;

        for (final surface in [scheme.surface, scheme.surfaceContainerLow]) {
          expect(
            contrast(scheme.primary, surface),
            greaterThanOrEqualTo(4.5),
            reason: '$color $brightness primary',
          );
        }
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
      expect(
        contrast(
          buildAppTheme(
            branding(color, color),
            Brightness.dark,
          ).colorScheme.secondary,
          AppPalette.dark.paper,
        ),
        greaterThanOrEqualTo(3),
        reason: '$color dark secondary',
      );
    }
  });

  test('moving a colour keeps its hue', () {
    final primary = buildAppTheme(
      branding(const Color(0xFF1D2B4F), const Color(0xFF1D2B4F)),
      Brightness.dark,
    ).colorScheme.primary;

    expect(
      HSLColor.fromColor(primary).hue,
      closeTo(HSLColor.fromColor(const Color(0xFF1D2B4F)).hue, 2),
    );
  });

  test('text colours read on the paper in both modes', () {
    for (final brightness in Brightness.values) {
      final theme = buildAppTheme(builtInBranding, brightness);
      final scheme = theme.colorScheme;
      final palette = theme.extension<AppPalette>()!;

      expect(theme.scaffoldBackgroundColor, palette.paper);
      expect(scheme.surface, palette.paper);
      expect(scheme.onSurface, palette.ink);
      for (final surface in [
        scheme.surface,
        scheme.surfaceContainerLowest,
        scheme.surfaceContainerLow,
        scheme.surfaceContainer,
        scheme.surfaceContainerHigh,
      ]) {
        expect(contrast(palette.ink, surface), greaterThanOrEqualTo(7));
        expect(contrast(palette.muted, surface), greaterThanOrEqualTo(4.5));
        expect(contrast(scheme.error, surface), greaterThanOrEqualTo(4.5));
      }
      expect(contrast(palette.gold, palette.paper), greaterThanOrEqualTo(4.5));
      expect(contrast(scheme.outline, palette.paper), greaterThanOrEqualTo(3));
    }
  });

  test('text is in the text font, accents in the accent font', () {
    final text = buildAppTheme(builtInBranding, Brightness.light).textTheme;

    expect(text.bodyMedium?.fontFamily, appTextFont);
    expect(text.displaySmall?.fontFamily, appTextFont);
    expect(accentStyle(text.displaySmall)?.fontFamily, appAccentFont);
  });
}
