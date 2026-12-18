import 'package:material_ui/material_ui.dart';

/// The landing page's fixed colours, drawn from the logo's yellows, greens and blues. The
/// agency's own primary colour comes from the theme's colour scheme; these sit around it.
///
/// Text colours meet 4.5:1 on [paper]: [gold] and [muted] are deeper than they look in the
/// design comp for that reason.
@immutable
class LandingPalette extends ThemeExtension<LandingPalette> {
  const LandingPalette({
    required this.paper,
    required this.ink,
    required this.muted,
    required this.gold,
    required this.ring,
    required this.line,
    required this.mist,
    required this.mustard,
    required this.teal,
    required this.wheat,
    required this.sun,
    required this.sea,
    required this.grove,
  });

  static const standard = LandingPalette(
    paper: Color(0xFFF8F6F1),
    ink: Color(0xFF1B3343),
    muted: Color(0xFF56646A),
    gold: Color(0xFF8A5F2B),
    ring: Color(0xFFDDBF86),
    line: Color(0xFFE4DED2),
    mist: Color(0xFFEEF0EC),
    mustard: Color(0xFFE2A548),
    teal: Color(0xFF2F7A6E),
    wheat: Color(0xFFF7DB9A),
    sun: [Color(0xFFE3A04B), Color(0xFFCB644C)],
    sea: [Color(0xFF2F7A85), Color(0xFF1C4F63)],
    grove: [Color(0xFF627D5E), Color(0xFF2B4944)],
  );

  /// The page background.
  final Color paper;

  /// Headings, body text and dark buttons.
  final Color ink;

  /// Quieter text.
  final Color muted;

  /// Small lines above headings.
  final Color gold;

  /// Thin decorative rings and frames.
  final Color ring;

  /// Hairlines between items.
  final Color line;

  /// The quote section's background, and icon chips.
  final Color mist;

  /// The quote mark and warm chips.
  final Color mustard;

  /// Icons in the about list.
  final Color teal;

  /// Pale gold on the primary colour.
  final Color wheat;

  /// The three card gradients, from top left to bottom right.
  final List<Color> sun;
  final List<Color> sea;
  final List<Color> grove;

  /// The palette of [context]'s theme.
  static LandingPalette of(BuildContext context) =>
      Theme.of(context).extension<LandingPalette>() ?? standard;

  @override
  LandingPalette copyWith() => this;

  @override
  LandingPalette lerp(LandingPalette? other, double t) => this;
}
