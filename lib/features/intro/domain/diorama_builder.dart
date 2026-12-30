import 'dart:math';
import 'dart:typed_data';
import 'dart:ui';

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// Builds a small model town out of flat faces. The camera never turns, so a face is lit,
/// hidden or put in order once, here, and the finished town only has to be moved.
///
/// The ground ([ground], [shadow]) lies under everything, in the order it is added. What stands
/// on it is added between [stand] calls, one for each thing: the far things are drawn first.
class DioramaBuilder {
  DioramaBuilder({required this.shade, required this.shadowColor});

  /// The colour faces turn to as they turn away from the light.
  final Color shade;
  final Color shadowColor;

  /// Where the light comes from.
  static final Vec3 light = const Vec3(-0.5, 1, 0.35).normalized;

  /// Where the shadow of something one unit up falls.
  static const Offset _fall = Offset(0.5, -0.35);

  final _Faces _ground = _Faces();
  final List<(double, _Faces)> _things = [];
  _Faces? _now;

  /// Starts something new standing at ([x], [z]).
  void stand(double x, double z) => _things.add((x + z, _now = _Faces()));

  /// A flat shape on the ground. Its corners go around; [colors] is one colour for each.
  void ground(List<(double, double)> corners, List<Color> colors) =>
      _ground.add([for (final (x, z) in corners) Vec3(x, 0, z)], colors);

  void groundBox(double x0, double z0, double x1, double z1, Color color) =>
      ground(
        [(x0, z0), (x1, z0), (x1, z1), (x0, z1)],
        [color, color, color, color],
      );

  /// The shadow on the ground of a block standing on it.
  void shadow(double x0, double z0, double x1, double z1, double height) {
    final (dx, dz) = (_fall.dx * height, _fall.dy * height);
    // The block's foot and its top on the ground, and all between them.
    ground([
      (x0, z1),
      (x0, z0),
      (x0 + dx, z0 + dz),
      (x1 + dx, z0 + dz),
      (x1 + dx, z1 + dz),
      (x1, z1),
    ], List.filled(6, shadowColor));
  }

  /// A round shadow under something [height] up.
  void roundShadow(double x, double z, double radius, double height) {
    final (cx, cz) = (x + _fall.dx * height, z + _fall.dy * height);
    ground([
      for (var i = 0; i < 14; i++)
        (cx + radius * cos(i * pi / 7), cz + radius * sin(i * pi / 7)),
    ], List.filled(14, shadowColor));
  }

  /// A face of the thing begun last, left out when it faces away. [lit] off keeps [color] as
  /// it is, for a window with its light on.
  void face(List<Vec3> corners, Color color, {bool lit = true}) {
    var facing = (corners[1] - corners[0]).cross(corners[2] - corners[0]);
    if (facing.length == 0) return;
    facing = facing.normalized;
    if (facing.dot(Camera.forward) > -0.01) return;
    final dark = lit ? 0.62 * (0.86 - facing.dot(light)).clamp(0.0, 1.0) : 0.0;
    final shown = Color.lerp(color, shade, dark * 0.62)!;
    _now!.add(corners, List.filled(corners.length, shown));
  }

  /// A block from ([x0], [y0], [z0]) to ([x1], [y1], [z1]).
  void block(
    double x0,
    double y0,
    double z0,
    double x1,
    double y1,
    double z1,
    Color color, {
    Color? top,
  }) {
    wallX(x1, y0, z0, y1, z1, color);
    wallZ(z1, x0, y0, x1, y1, color);
    face([
      Vec3(x0, y1, z1),
      Vec3(x1, y1, z1),
      Vec3(x1, y1, z0),
      Vec3(x0, y1, z0),
    ], top ?? color);
  }

  /// A wall facing the lower right, at [x].
  void wallX(
    double x,
    double y0,
    double z0,
    double y1,
    double z1,
    Color color, {
    bool lit = true,
  }) => face(
    [Vec3(x, y0, z1), Vec3(x, y0, z0), Vec3(x, y1, z0), Vec3(x, y1, z1)],
    color,
    lit: lit,
  );

  /// A wall facing the lower left, at [z].
  void wallZ(
    double z,
    double x0,
    double y0,
    double x1,
    double y1,
    Color color, {
    bool lit = true,
  }) => face(
    [Vec3(x0, y0, z), Vec3(x1, y0, z), Vec3(x1, y1, z), Vec3(x0, y1, z)],
    color,
    lit: lit,
  );

  /// A round or many-sided shape narrowing from [low] at [y0] to [high] at [y1], with a flat
  /// top. Its [sides] take turns in [colors].
  void cone(
    double x,
    double z,
    double y0,
    double y1,
    double low,
    double high,
    List<Color> colors, {
    int sides = 8,
  }) {
    Vec3 at(int i, double radius, double y) {
      final angle = 2 * pi * i / sides;
      return Vec3(x + radius * cos(angle), y, z - radius * sin(angle));
    }

    for (var i = 0; i < sides; i++) {
      face([
        at(i, low, y0),
        at(i + 1, low, y0),
        if (high > 0) at(i + 1, high, y1),
        at(i, high, y1),
      ], colors[i % colors.length]);
    }
    if (high > 0) {
      face([for (var i = 0; i < sides; i++) at(i, high, y1)], colors.first);
    }
  }

  /// Everything, ready to draw: the corners of triangles in the picture's own units
  /// ([Camera.flat]) and their colours.
  (Float32List corners, Int32List colors) build() {
    _things.sort((a, b) => a.$1.compareTo(b.$1));
    final all = [_ground, for (final (_, faces) in _things) faces];
    final corners = Float32List.fromList([for (final f in all) ...f.corners]);
    final colors = Int32List.fromList([for (final f in all) ...f.colors]);
    return (corners, colors);
  }
}

/// Triangles in the picture.
class _Faces {
  final List<double> corners = [];
  final List<int> colors = [];

  void add(List<Vec3> around, List<Color> with_) {
    for (var i = 2; i < around.length; i++) {
      for (final corner in [0, i - 1, i]) {
        final at = Camera.flat(around[corner]);
        corners
          ..add(at.dx)
          ..add(at.dy);
        colors.add(with_[corner].toARGB32());
      }
    }
  }
}
