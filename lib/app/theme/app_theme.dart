import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:material_ui/material_ui.dart';

/// The app's theme, built at runtime from the agency's [Branding] (`GET app-config`).
///
/// The scheme grows from the brand's primary colour, keeps the exact primary and accent, and
/// picks black or white text on each, whichever reads better: one of the two always reaches
/// 4.5:1, so any brand colour stays readable. Phase 2 (design system) builds on this.
ThemeData buildAppTheme(Branding branding, Brightness brightness) {
  final primary = branding.primaryColor;
  final accent = branding.accentColor;
  final scheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: brightness,
    primary: primary,
    onPrimary: _readableOn(primary),
    secondary: accent,
    onSecondary: _readableOn(accent),
  );
  return ThemeData(colorScheme: scheme);
}

const Color _black = Color(0xFF000000);
const Color _white = Color(0xFFFFFFFF);

/// Black or white, whichever contrasts more with [background] (WCAG contrast ratio).
Color _readableOn(Color background) {
  final luminance = background.computeLuminance();
  final withWhite = 1.05 / (luminance + 0.05);
  final withBlack = (luminance + 0.05) / 0.05;
  return withWhite >= withBlack ? _white : _black;
}

/// This build's own branding: 360 Degrees Travel & Tours, with its logo's plum magenta (the
/// "360" and the wordmark) and indigo (the sky band). Used until the agency's config has
/// loaded, and on the web landing page when it cannot load. Once loaded, the agency's
/// branding from the console (`GET app-config`) wins, including the platform's maroon and
/// navy when the agency sets no colours or its plan lacks the branded app.
const Branding builtInBranding = Branding(
  displayName: '360 Degrees Travel & Tours',
  logoUrl: null,
  primaryColor: Color(0xFFA43263),
  accentColor: Color(0xFF453E68),
);
