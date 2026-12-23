import 'package:material_ui/material_ui.dart';

/// The bundled text font (assets/fonts, SIL OFL 1.1): text and headings.
const String appTextFont = 'DM Sans';

/// The bundled accent font (assets/fonts, SIL OFL 1.1): the second line of a big heading.
const String appAccentFont = 'Fraunces';

/// Text and lines drawn over a photograph or a deep colour. Always white, whatever the
/// agency's colours: the picture sits under a dark shade, so only white reads on all of them.
const Color onPhoto = Colors.white;

/// [style] in the accent typeface, as in "your way." under "See the world".
TextStyle? accentStyle(TextStyle? style) => style?.copyWith(
  fontFamily: appAccentFont,
  fontWeight: FontWeight.w600,
  letterSpacing: -1.2,
  height: 1.05,
);

/// [base] in the text font and [ink], with tight, medium-weight headings. Shared by the app
/// and the landing page.
TextTheme buildAppTextTheme(TextTheme base, Color ink) {
  final text = base.apply(
    fontFamily: appTextFont,
    bodyColor: ink,
    displayColor: ink,
  );
  TextStyle? heading(TextStyle? style, double tracking) => style?.copyWith(
    fontWeight: FontWeight.w500,
    letterSpacing: tracking,
    height: 1.08,
  );
  return text.copyWith(
    displayLarge: heading(text.displayLarge, -2),
    displayMedium: heading(text.displayMedium, -1.6),
    displaySmall: heading(text.displaySmall, -1.2),
    headlineLarge: heading(text.headlineLarge, -0.8),
    headlineMedium: heading(text.headlineMedium, -0.6),
    headlineSmall: heading(text.headlineSmall, -0.4),
    titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
    titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
  );
}
