import 'dart:ui' as ui;

import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/trip_card.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const palette = LandingPalette.standard;

  for (final (name, colors) in [
    ('sun', palette.sun),
    ('sea', palette.sea),
    ('grove', palette.grove),
  ]) {
    testWidgets('the small label reads on the plain $name card', (
      tester,
    ) async {
      const boundary = Key('card');
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Center(
              child: RepaintBoundary(
                key: boundary,
                child: SizedBox(
                  width: 380,
                  height: 400,
                  child: TripCard(
                    // No label, to see what is behind it.
                    kicker: '',
                    title: 'Tours',
                    body: null,
                    colors: colors,
                    icon: Icons.bolt_outlined,
                    linkLabel: 'Go',
                    onLink: () {},
                    minHeight: 400,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      final pixels = await tester.runAsync(() async {
        final image = await tester
            .renderObject<RenderRepaintBoundary>(find.byKey(boundary))
            .toImage();
        final data = await image.toByteData(
          format: ui.ImageByteFormat.rawStraightRgba,
        );
        image.dispose();
        return data!;
      });
      // Where the label sits: from its left edge to the end of a long one.
      for (final (x, y) in [(30, 32), (30, 46), (110, 38), (190, 46)]) {
        final at = (y * 380 + x) * 4;
        final behind = Color.fromARGB(
          255,
          pixels!.getUint8(at),
          pixels.getUint8(at + 1),
          pixels.getUint8(at + 2),
        );
        expect(
          1.05 / (behind.computeLuminance() + 0.05),
          greaterThanOrEqualTo(4.5),
          reason: 'white on $behind at $x, $y',
        );
      }
    });
  }
}
