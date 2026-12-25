import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:material_ui/material_ui.dart';

/// The colours of the app and the landing page around the agency's own two, which come from the
/// theme's colour scheme. Each agency has its set, in its folder (agencies/README.md).
///
/// Text colours ([ink], [muted], [gold]) meet 4.5:1 on [paper] and [card] in both modes: the
/// tool that reads the folder refuses others.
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

  static const light = agencyLightPalette;
  static const dark = agencyDarkPalette;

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
