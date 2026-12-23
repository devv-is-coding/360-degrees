import 'dart:math' as math;

import 'package:flutter/painting.dart';

const Color _black = Color(0xFF000000);
const Color _white = Color(0xFFFFFFFF);

/// The WCAG contrast ratio between two opaque colours, from 1 to 21.
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// Black or white, whichever reads better on [background]: one of the two always reaches 4.5:1.
Color blackOrWhiteOn(Color background) =>
    contrastRatio(_white, background) >= contrastRatio(_black, background)
    ? _white
    : _black;

/// [wanted] itself when it reaches [ratio] on every one of [backgrounds], otherwise the
/// nearest shade of the same hue that does: darker on light backgrounds, lighter on dark ones.
/// An agency can pick any colour in the console, and it must stay readable in both modes.
Color readableOn(Color wanted, List<Color> backgrounds, {double ratio = 4.5}) {
  bool reads(Color color) => backgrounds.every(
    (background) => contrastRatio(color, background) >= ratio,
  );
  if (reads(wanted)) return wanted;

  final darken = backgrounds.first.computeLuminance() > 0.18;
  final hsl = HSLColor.fromColor(wanted);
  for (var step = 1; step <= 50; step++) {
    final lightness = hsl.lightness + (darken ? -0.02 : 0.02) * step;
    if (lightness <= 0 || lightness >= 1) break;
    final color = hsl.withLightness(lightness).toColor();
    if (reads(color)) return color;
  }
  return darken ? _black : _white;
}
