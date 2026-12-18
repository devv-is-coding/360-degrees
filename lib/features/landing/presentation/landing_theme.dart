import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The bundled text font (assets/fonts, SIL OFL 1.1): text and headings.
const String landingTextFont = 'DM Sans';

/// The bundled accent font (assets/fonts, SIL OFL 1.1): the second line of each heading.
const String landingAccentFont = 'Fraunces';

/// Text and lines drawn over a photograph or a deep colour. Always white, whatever the
/// agency's colours: the picture sits under a dark shade, so only white reads on all of them.
const Color landingOnPhoto = Colors.white;

/// [style] in the accent typeface, as in "your way." under "See the world".
TextStyle? landingAccent(TextStyle? style) => style?.copyWith(
  fontFamily: landingAccentFont,
  fontWeight: FontWeight.w600,
  letterSpacing: -1.2,
  height: 1.05,
);

/// The landing page's theme: warm paper, navy ink and the agency's primary colour (from
/// [branding]) for accents. Light only.
ThemeData buildLandingTheme(Branding branding) {
  const palette = LandingPalette.standard;
  final base = buildAppTheme(branding, Brightness.light);
  final text = base.textTheme
      .apply(
        fontFamily: landingTextFont,
        bodyColor: palette.ink,
        displayColor: palette.ink,
      )
      .copyWith();
  TextStyle? heading(TextStyle? style, double tracking) => style?.copyWith(
    fontWeight: FontWeight.w500,
    letterSpacing: tracking,
    height: 1.08,
  );
  return base.copyWith(
    scaffoldBackgroundColor: palette.paper,
    colorScheme: base.colorScheme.copyWith(
      surface: palette.paper,
      onSurface: palette.ink,
      onSurfaceVariant: palette.muted,
      outlineVariant: palette.line,
    ),
    textTheme: text.copyWith(
      displayLarge: heading(text.displayLarge, -2),
      displayMedium: heading(text.displayMedium, -1.6),
      displaySmall: heading(text.displaySmall, -1.2),
      headlineLarge: heading(text.headlineLarge, -0.8),
      headlineMedium: heading(text.headlineMedium, -0.6),
      headlineSmall: heading(text.headlineSmall, -0.4),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
    extensions: const [palette],
  );
}
