import 'dart:math';
import 'dart:typed_data';
import 'dart:ui';

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/domain/pose.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// What belongs to the air: the airplane's shadow on the ground, the lines its wing tips leave,
/// and a few clouds between it and the viewer. Drawn in the scene's units.
class Air {
  Air({required Color cloud, required Color cloudShade, required Color shadow})
    : _cloud = Paint()..color = cloud,
      _cloudShade = Paint()..color = cloudShade,
      _shadow = Paint()..color = shadow;

  final Paint _cloud;
  final Paint _cloudShade;
  final Paint _shadow;
  final Paint _plain = Paint()..color = const Color(0xFFFFFFFF);

  /// Half the airplane's outline from above, from nose to tail: how far out and how far ahead,
  /// for an airplane of size 1.
  static const List<(double, double)> _outline = [
    (0, 0.5),
    (0.05, 0.42),
    (0.055, 0.12),
    (0.467, -0.06),
    (0.467, -0.13),
    (0.055, -0.07),
    (0.04, -0.36),
    (0.17, -0.45),
    (0.17, -0.5),
    (0, -0.47),
  ];

  void drawShadow(Canvas canvas, Pose airplane) {
    final at = airplane.position;
    final (c, s) = (cos(airplane.yaw), sin(airplane.yaw));
    final path = Path();
    var first = true;
    for (final (out, ahead) in [
      ..._outline,
      for (final (out, ahead) in _outline.reversed) (-out, ahead),
    ]) {
      final (x, z) = (out * airplane.scale, ahead * airplane.scale);
      final spot = Camera.flat(
        Vec3(
          at.x + x * c + z * s + 0.5 * at.y,
          0,
          at.z - x * s + z * c - 0.35 * at.y,
        ),
      );
      first ? path.moveTo(spot.dx, spot.dy) : path.lineTo(spot.dx, spot.dy);
      first = false;
    }
    canvas.drawPath(path..close(), _shadow);
  }

  /// Longer the faster it goes, from the moment it leaves the ground.
  void drawTrails(Canvas canvas, IntroMoment now) {
    final airplane = now.airplane;
    final length = (3.2 * (now.seconds - 1.1)).clamp(0.0, 3.4);
    if (length == 0) return;
    final (c, s) = (cos(airplane.yaw), sin(airplane.yaw));
    final ahead = Vec3(s * cos(airplane.pitch), -sin(airplane.pitch), c * 1.0);
    final corners = Float32List(12);
    final colors = Int32List(6);
    var i = 0;
    for (final side in [-1.0, 1.0]) {
      final tip =
          airplane.position +
          Vec3(c, 0, -s) * (side * 0.46 * airplane.scale) +
          Vec3(0, side * 0.46 * airplane.scale * sin(airplane.roll), 0) -
          ahead * (0.1 * airplane.scale);
      final end = Camera.flat(tip - ahead * length);
      final from = Camera.flat(tip);
      const half = Offset(0, 0.035);
      for (final (where, alpha) in [
        (from - half, 0.85),
        (from + half, 0.85),
        (end, 0.0),
      ]) {
        corners[i * 2] = where.dx;
        corners[i * 2 + 1] = where.dy;
        colors[i++] = _cloud.color.withValues(alpha: alpha).toARGB32();
      }
    }
    final vertices = Vertices.raw(
      VertexMode.triangles,
      corners,
      colors: colors,
    );
    canvas.drawVertices(vertices, BlendMode.modulate, _plain);
    vertices.dispose();
  }

  // Where each gull is in the picture, how large, and where it is in its flapping.
  static const List<(double, double, double, double)> _gulls = [
    (10.6, 3.5, 0.3, 0),
    (11.15, 3.25, 0.25, 1.4),
    (11.5, 3.75, 0.27, 2.9),
    (8.4, 6.0, 0.28, 0.8),
    (7.9, 5.8, 0.24, 2.2),
  ];

  late final Paint _gull = Paint()
    ..color = _cloud.color
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = 0.05;

  /// Two flocks, one crossing the bay each way.
  void drawGulls(Canvas canvas, double seconds) {
    for (final (x, y, size, phase) in _gulls) {
      final way = x > 9 ? -0.62 : 0.4;
      final at = Offset(x + way * seconds, y - 0.16 * seconds);
      // A few wing beats, then a glide.
      final beat =
          sin(13 * seconds + phase) * max(0, sin(1.6 * seconds + phase));
      final wing = -0.42 - 0.5 * beat;
      canvas.drawPath(
        Path()
          ..moveTo(at.dx - size, at.dy + size * (wing + 0.22))
          ..quadraticBezierTo(
            at.dx - size * 0.5,
            at.dy + size * wing,
            at.dx,
            at.dy,
          )
          ..quadraticBezierTo(
            at.dx + size * 0.5,
            at.dy + size * wing,
            at.dx + size,
            at.dy + size * (wing + 0.22),
          ),
        _gull,
      );
    }
  }

  // Where each cloud is in the picture, how large, and how fast it drifts.
  static const List<(double, double, double, double)> _clouds = [
    (-3.1, 3.4, 0.95, 0.22),
    (3.9, -4.6, 0.8, 0.16),
    (3.3, 7.4, 1.0, 0.2),
    (15.2, 3.1, 0.75, -0.2),
    (8.0, -0.6, 0.5, 0.14),
  ];

  // The balls a cloud is made of: across, up, and how large.
  static const List<(double, double, double)> _balls = [
    (-0.95, 0, 0.42),
    (-0.42, 0.24, 0.6),
    (0.3, 0.34, 0.72),
    (0.95, 0.06, 0.5),
    (1.4, -0.08, 0.32),
    (0, -0.1, 0.5),
  ];

  void drawClouds(Canvas canvas, IntroMoment now) {
    // Nearer than the ground, so they pass by faster.
    final pass = Camera.flat(now.camera.target) * -0.3;
    for (final (x, y, size, drift) in _clouds) {
      final at = Offset(x + drift * now.seconds, y) + pass;
      for (final (paint, up, less) in [
        (_cloudShade, 0.0, 1.0),
        (_cloud, 0.09, 0.93),
      ]) {
        for (final (bx, by, radius) in _balls) {
          canvas.drawCircle(
            at + Offset(bx - up * 0.6, -by - up) * size,
            radius * size * less,
            paint,
          );
        }
      }
    }
  }
}
