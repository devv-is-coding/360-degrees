import 'dart:ui' show lerpDouble;

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/presentation/air.dart';
import 'package:dgte_degrees/features/intro/presentation/mesh_renderer.dart';
import 'package:dgte_degrees/features/intro/presentation/sea_motion.dart';
import 'package:dgte_degrees/features/intro/presentation/seaside_town.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// Paints the opening animation behind the logo: the town and the sea with the boat and the
/// airplane, melting into the app's plain background at the top and, once the logo comes, at
/// the bottom.
class IntroScenePainter extends CustomPainter {
  IntroScenePainter({
    required this.moment,
    required this.airplane,
    required this.boat,
    required this.town,
    required this.palette,
    required Listenable super.repaint,
  }) : _sea = SeaMotion(foam: _foamOf(palette), shadow: _shadowOf(palette)),
       _air = Air(
         cloud: _isDark(palette)
             ? Color.lerp(palette.highest, palette.muted, 0.35)!
             : palette.lowest,
         cloudShade: _isDark(palette)
             ? palette.highest
             : Color.lerp(palette.lowest, palette.sea.first, 0.16)!,
         shadow: _shadowOf(palette),
       );

  final ValueGetter<IntroMoment> moment;

  /// The models and the town, or null until they are loaded: then only the background shows.
  final MeshRenderer? airplane;
  final MeshRenderer? boat;
  final SeasideTown? town;
  final AppPalette palette;
  final SeaMotion _sea;
  final Air _air;

  static bool _isDark(AppPalette palette) =>
      palette.paper.computeLuminance() < 0.3;

  static Color _foamOf(AppPalette palette) =>
      _isDark(palette) ? palette.muted : palette.lowest;

  static Color _shadowOf(AppPalette palette) =>
      palette.lowest == palette.paper || _isDark(palette)
      ? palette.lowest.withValues(alpha: 0.42)
      : palette.sea.last.withValues(alpha: 0.2);

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Offset.zero & size;
    canvas.drawRect(screen, Paint()..color = palette.paper);
    final town = this.town;
    if (town == null) return;
    final now = moment();
    if (now.world == 0) return;

    final origin = now.camera.origin(size);
    final unit = now.camera.unit(size);
    void inScene(VoidCallback draw) {
      canvas
        ..save()
        ..translate(origin.dx, origin.dy)
        ..scale(unit);
      draw();
      canvas.restore();
    }

    canvas
      ..save()
      ..clipRect(screen);
    inScene(() {
      town.draw(canvas, now.seconds);
      _sea.draw(canvas, now);
      if (now.airplaneInView) _air.drawShadow(canvas, now.airplane);
    });
    boat?.draw(
      canvas,
      size,
      pose: now.boat,
      camera: now.camera,
      waterline: 0,
      waterColor: Color.lerp(palette.sea.first, palette.sea.last, 0.4)!,
    );
    if (now.airplaneInView) {
      inScene(() => _air.drawTrails(canvas, now));
      airplane?.draw(canvas, size, pose: now.airplane, camera: now.camera);
    }
    inScene(() {
      _air
        ..drawGulls(canvas, now.seconds)
        ..drawClouds(canvas, now);
    });
    _melt(canvas, size, now);
    canvas.restore();
  }

  /// The plain background over the edges of the scene, and over all of it at the start.
  void _melt(Canvas canvas, Size size, IntroMoment now) {
    final paper = palette.paper;
    final clear = paper.withValues(alpha: 0);
    void fade(double from, double to, Color above, Color below) {
      canvas.drawRect(
        Rect.fromLTRB(0, 0, size.width, size.height),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [above, below],
          ).createShader(Rect.fromLTRB(0, from, size.width, to)),
      );
    }

    fade(0, size.height * 0.2, paper.withValues(alpha: 0.85), clear);
    if (now.stage > 0) {
      final from = size.height * lerpDouble(1, 0.42, now.stage)!;
      fade(from, from + size.height * 0.16, clear, paper);
    }
    if (now.world < 1) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = paper.withValues(alpha: 1 - now.world),
      );
    }
  }

  @override
  bool shouldRepaint(IntroScenePainter oldDelegate) =>
      oldDelegate.airplane != airplane ||
      oldDelegate.boat != boat ||
      oldDelegate.town != town ||
      oldDelegate.palette != palette;
}
