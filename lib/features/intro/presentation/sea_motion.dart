import 'dart:math';
import 'dart:typed_data';
import 'dart:ui';

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/coast.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/domain/pose.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// What moves on the sea: the surf on the beach, small waves that come and go, and the boat's
/// shadow and wake. Drawn in the scene's units, over the town.
class SeaMotion {
  SeaMotion({required this.foam, required this.shadow});

  final Color foam;
  final Color shadow;

  static final List<(double, double, double)> _waves = _scatter();

  static List<(double, double, double)> _scatter() {
    final random = Random(7);
    return [
      for (var x = 8.9; x < 22; x += 1.05)
        for (var z = -13.0; z < 13; z += 1.15)
          (
            x + 0.8 * random.nextDouble(),
            z + 0.9 * random.nextDouble(),
            2 * pi * random.nextDouble(),
          ),
    ];
  }

  late final Paint _line = Paint()
    ..color = foam.withValues(alpha: 0.55)
    ..strokeCap = StrokeCap.round
    ..strokeWidth = 0.035;
  late final Paint _surf = Paint()
    ..color = foam.withValues(alpha: 0.8)
    ..style = PaintingStyle.stroke
    ..strokeJoin = StrokeJoin.round;
  final Paint _plain = Paint()..color = const Color(0xFFFFFFFF);

  void draw(Canvas canvas, IntroMoment now) {
    _drawSurf(canvas, now.seconds);
    _drawWaves(canvas, now.seconds);
    _drawWake(canvas, now);
  }

  void _drawSurf(Canvas canvas, double seconds) {
    for (final (late, width) in [(0.0, 0.09), (1.9, 0.05)]) {
      final path = Path();
      for (var z = -14.0; z <= 14; z += 0.35) {
        final reach =
            0.1 +
            late * 0.18 +
            0.13 * sin(1.8 * seconds - late + 0.5 * z) +
            0.05 * sin(3.1 * z + late);
        final at = Camera.flat(Vec3(coastAt(z) + reach, 0, z));
        z == -14 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
      }
      canvas.drawPath(path, _surf..strokeWidth = width);
    }
  }

  void _drawWaves(Canvas canvas, double seconds) {
    final ends = Float32List(_waves.length * 4);
    var i = 0;
    for (final (x, z, phase) in _waves) {
      final life = sin(1.7 * seconds + phase);
      if (life <= 0.1) continue;
      final at = Camera.flat(Vec3(x + 0.12 * seconds, 0, z));
      final half = 0.2 * life;
      ends[i++] = at.dx - half;
      ends[i++] = at.dy;
      ends[i++] = at.dx + half;
      ends[i++] = at.dy;
    }
    canvas.drawRawPoints(
      PointMode.lines,
      Float32List.sublistView(ends, 0, i),
      _line,
    );
  }

  void _drawWake(Canvas canvas, IntroMoment now) {
    final boat = now.boat;
    final ahead = Vec3(cos(boat.yaw), 0, -sin(boat.yaw));
    final beside = Vec3(sin(boat.yaw), 0, cos(boat.yaw));
    Offset at(double along, double side) => Camera.flat(
      Vec3(boat.position.x, 0, boat.position.z) + ahead * along + beside * side,
    );

    canvas.drawPath(_shadowOf(boat), Paint()..color = shadow);
    final corners = <double>[];
    final colors = <int>[];
    void corner(Offset where, double alpha) {
      corners
        ..add(where.dx)
        ..add(where.dy);
      colors.add(
        foam.withValues(alpha: (alpha * now.boatSpeed).clamp(0, 1)).toARGB32(),
      );
    }

    // Two lines of foam spreading from the bow, strongest in their middle.
    const steps = 16;
    const length = 3.6;
    for (final side in [-1.0, 1.0]) {
      (double, double, double) line(int step) {
        final back = step / steps;
        final along = 0.95 - length * back;
        final out =
            0.16 +
            1.15 * pow(back, 0.8) +
            0.03 * sin(9 * back - 7 * now.seconds);
        return (along, side * out, 0.95 * (1 - back * back) * min(1, 6 * back));
      }

      for (var step = 0; step < steps; step++) {
        final (a0, s0, f0) = line(step);
        final (a1, s1, f1) = line(step + 1);
        final (w0, w1) = (0.07 + 0.01 * step, 0.08 + 0.01 * step);
        for (final edge in [-1.0, 1.0]) {
          corner(at(a0, s0), f0);
          corner(at(a1, s1), f1);
          corner(at(a0, s0 + edge * w0), 0);
          corner(at(a1, s1), f1);
          corner(at(a1, s1 + edge * w1), 0);
          corner(at(a0, s0 + edge * w0), 0);
        }
      }
    }
    final vertices = Vertices.raw(
      VertexMode.triangles,
      Float32List.fromList(corners),
      colors: Int32List.fromList(colors),
    );
    canvas.drawVertices(vertices, BlendMode.modulate, _plain);
    vertices.dispose();
  }

  static Path _shadowOf(Pose boat) {
    final path = Path();
    final (c, s) = (cos(boat.yaw), sin(boat.yaw));
    for (var i = 0; i < 24; i++) {
      final angle = i * pi / 12;
      final along = 0.4 * boat.scale * cos(angle);
      final side = 0.2 * boat.scale * sin(angle);
      final at = Camera.flat(
        Vec3(
          boat.position.x + along * c + side * s + 0.16,
          0,
          boat.position.z - along * s + side * c - 0.05,
        ),
      );
      i == 0 ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
    }
    return path..close();
  }
}
