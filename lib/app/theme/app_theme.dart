import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/app/theme/readable_color.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:material_ui/material_ui.dart';

/// The app's theme, built at runtime from the agency's [Branding] (`GET app-config`): the
/// colours and type of [buildBaseTheme], and the shape of every component.
ThemeData buildAppTheme(Branding branding, Brightness brightness) =>
    withAppComponents(buildBaseTheme(branding, brightness));

/// The look the app and the web landing page share: the paper and ink of the agency's
/// [AppPalette], its fonts, and its two colours for accents.
///
/// The agency may pick any colour. Its primary is used for text and icons too, so when it
/// does not read on the paper it is moved, lighter or darker, until it does. The accent only
/// fills shapes: it stays exact on light paper and is lightened just enough to show on dark.
ThemeData buildBaseTheme(Branding branding, Brightness brightness) {
  final palette = AppPalette.forBrightness(brightness);
  final surfaces = [palette.paper, palette.card];
  final primary = readableOn(branding.primaryColor, surfaces);
  final accent = brightness == Brightness.light
      ? branding.accentColor
      : readableOn(branding.accentColor, surfaces, ratio: 3);
  final scheme =
      ColorScheme.fromSeed(
        seedColor: branding.primaryColor,
        brightness: brightness,
        primary: primary,
        onPrimary: blackOrWhiteOn(primary),
        secondary: accent,
        onSecondary: blackOrWhiteOn(accent),
      ).copyWith(
        secondaryContainer: palette.mist,
        onSecondaryContainer: palette.ink,
        surface: palette.paper,
        onSurface: palette.ink,
        onSurfaceVariant: palette.muted,
        surfaceContainerLowest: palette.lowest,
        surfaceContainerLow: palette.card,
        surfaceContainer: palette.mist,
        surfaceContainerHigh: palette.high,
        surfaceContainerHighest: palette.highest,
        outline: palette.outline,
        outlineVariant: palette.line,
        inverseSurface: palette.ink,
        onInverseSurface: palette.paper,
        surfaceTint: palette.paper,
      );
  final base = ThemeData(colorScheme: scheme);
  return base.copyWith(
    scaffoldBackgroundColor: palette.paper,
    textTheme: buildAppTextTheme(base.textTheme, palette.ink),
    extensions: [palette],
  );
}
