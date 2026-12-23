import 'package:material_ui/material_ui.dart';

/// The fixed colours of the app and the landing page, drawn from the logo's yellows, greens and
/// blues. The agency's own colours come from the theme's colour scheme; these sit around them.
///
/// Text colours ([ink], [muted], [gold]) meet 4.5:1 on [paper] and [card] in both modes.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.paper,
    required this.lowest,
    required this.card,
    required this.high,
    required this.highest,
    required this.outline,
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

  static const light = AppPalette(
    paper: Color(0xFFF8F6F1),
    lowest: Color(0xFFFFFFFF),
    card: Color(0xFFFDFCFA),
    high: Color(0xFFF0ECE3),
    highest: Color(0xFFE8E3D7),
    outline: Color(0xFF7C878B),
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

  static const dark = AppPalette(
    paper: Color(0xFF0F1B24),
    lowest: Color(0xFF0A141B),
    card: Color(0xFF16252F),
    high: Color(0xFF213440),
    highest: Color(0xFF2A3E4B),
    outline: Color(0xFF76868F),
    ink: Color(0xFFF3EFE6),
    muted: Color(0xFFABB7BC),
    gold: Color(0xFFE0B77A),
    ring: Color(0xFF6E5B3B),
    line: Color(0xFF2B3B46),
    mist: Color(0xFF1A2A34),
    mustard: Color(0xFFE2A548),
    teal: Color(0xFF6FB7AA),
    wheat: Color(0xFFF7DB9A),
    sun: [Color(0xFFE3A04B), Color(0xFFCB644C)],
    sea: [Color(0xFF2F7A85), Color(0xFF1C4F63)],
    grove: [Color(0xFF627D5E), Color(0xFF2B4944)],
  );

  static AppPalette forBrightness(Brightness brightness) =>
      switch (brightness) {
        Brightness.light => light,
        Brightness.dark => dark,
      };

  /// The page background.
  final Color paper;

  /// The surfaces around [paper]: [lowest] behind it, [card] for sheets, dialogs and fields,
  /// [high] and [highest] for quiet fills such as a missing photo.
  final Color lowest;
  final Color card;
  final Color high;
  final Color highest;

  /// The edges of fields and outlined buttons.
  final Color outline;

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
  static AppPalette of(BuildContext context) =>
      Theme.of(context).extension<AppPalette>() ?? light;

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(AppPalette? other, double t) => this;
}
