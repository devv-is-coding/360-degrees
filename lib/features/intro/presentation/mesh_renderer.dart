import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/mesh_model.dart';
import 'package:dgte_degrees/features/intro/domain/pose.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// Draws one [MeshModel] in 3D on a canvas: turned and placed by a [Pose], seen by a [Camera],
/// lit by a warm sun and a cool sky, the far triangles before the near ones.
///
/// It keeps its working memory between frames, so a frame allocates almost nothing: make one
/// for each model and reuse it.
class MeshRenderer {
  /// [staysDry] names the triangles water never covers, by their middle and the way they face,
  /// such as the inside of a boat. [layerOf] puts triangles in layers, the lowest number
  /// drawn first, where their distance alone would put them in the wrong order.
  MeshRenderer(
    this._model, {
    Image? texture,
    bool Function(Vec3 middle, Vec3 facing)? staysDry,
    int Function(Vec3 middle, Vec3 facing)? layerOf,
  }) : _texture = texture,
       _dry = _find(_model, staysDry, false),
       _layers = _find(_model, layerOf, 0),
       _paint = Paint()..color = const Color(0xFFFFFFFF),
       // The waterline cuts a triangle into three at most.
       _corners = Float32List(_model.triangleCount * 3 * 3 * 2),
       _textureAt = Float32List(_model.triangleCount * 3 * 3 * 2),
       _colors = Int32List(_model.triangleCount * 3 * 3),
       _depths = Float64List(_model.triangleCount * 3) {
    if (texture != null) {
      _paint.shader = ImageShader(
        texture,
        TileMode.clamp,
        TileMode.clamp,
        _noChange,
        filterQuality: FilterQuality.medium,
      );
    }
  }

  static final Float64List _noChange = Float64List(16)
    ..[0] = 1
    ..[5] = 1
    ..[10] = 1
    ..[15] = 1;

  static final Vec3 _sun = const Vec3(0.05, 0.85, 0.5).normalized;
  static const Color _sunColor = Color(0xFFFFF4E2);
  static const Color _skyColor = Color(0xFFDCEBFF);

  final MeshModel _model;
  final Image? _texture;
  final List<bool> _dry;
  final List<int> _layers;

  /// Farther than any scene is deep: what one layer counts for.
  static const double _oneLayer = 1e6;
  final Paint _paint;

  // What to draw this frame, triangle by triangle, before sorting.
  final Float32List _corners;
  final Float32List _textureAt;
  final Int32List _colors;
  final Float64List _depths;
  int _count = 0;

  // The triangle being worked on: x, y, z, red, green, blue, and across and down the texture.
  static const int _stride = 8;
  final Float64List _triangle = Float64List(3 * _stride);
  final Float64List _above = Float64List(4 * _stride);
  final Float64List _below = Float64List(4 * _stride);

  /// Draws the model at [pose]. What is under [waterline], if given, shows through the water in
  /// [waterColor].
  void draw(
    Canvas canvas,
    Size screen, {
    required Pose pose,
    required Camera camera,
    double? waterline,
    Color waterColor = const Color(0xFF000000),
  }) {
    _count = 0;
    final (m, turn) = (_model, _Turn(pose));
    for (var t = 0; t < m.positions.length; t += 9) {
      _place(t, pose, turn);
      if (!_facesCamera()) continue;
      final first = _count;
      if (waterline == null || _dry[t ~/ 9]) {
        _emit(_triangle, 3, camera, screen);
      } else {
        final (above, below) = _cut(waterline);
        _tint(below, waterline, waterColor);
        _emit(_below, below, camera, screen);
        _emit(_above, above, camera, screen);
      }
      final layer = _layers[t ~/ 9];
      for (var i = first; i < _count; i++) {
        _depths[i] -= layer * _oneLayer;
      }
    }
    _paintTriangles(canvas);
  }

  /// What [find] says of each triangle.
  static List<T> _find<T>(
    MeshModel model,
    T Function(Vec3 middle, Vec3 facing)? find,
    T otherwise,
  ) => [
    for (var t = 0; t < model.positions.length; t += 9)
      find?.call(_mean(model.positions, t), _mean(model.normals, t)) ??
          otherwise,
  ];

  static Vec3 _mean(Float32List of, int t) => Vec3(
    (of[t] + of[t + 3] + of[t + 6]) / 3,
    (of[t + 1] + of[t + 4] + of[t + 7]) / 3,
    (of[t + 2] + of[t + 5] + of[t + 8]) / 3,
  );

  /// Puts triangle [t] into the scene and lights its corners.
  void _place(int t, Pose pose, _Turn turn) {
    final m = _model;
    final scale = pose.scale;
    final at = pose.position;
    for (var corner = 0; corner < 3; corner++) {
      final i = t + corner * 3;
      final o = corner * _stride;
      final (px, py, pz) = turn.apply(
        m.positions[i],
        m.positions[i + 1],
        m.positions[i + 2],
      );
      final (nx, ny, nz) = turn.apply(
        m.normals[i],
        m.normals[i + 1],
        m.normals[i + 2],
      );
      _triangle[o] = px * scale + at.x;
      _triangle[o + 1] = py * scale + at.y;
      _triangle[o + 2] = pz * scale + at.z;
      final sun = 0.5 * math.max(0, nx * _sun.x + ny * _sun.y + nz * _sun.z);
      final sky = 0.5 + 0.13 * ny;
      _triangle[o + 3] = m.colors[i] * (sun * _sunColor.r + sky * _skyColor.r);
      _triangle[o + 4] =
          m.colors[i + 1] * (sun * _sunColor.g + sky * _skyColor.g);
      _triangle[o + 5] =
          m.colors[i + 2] * (sun * _sunColor.b + sky * _skyColor.b);
      final uv = i ~/ 3 * 2;
      _triangle[o + 6] = m.textureCoordinates[uv];
      _triangle[o + 7] = m.textureCoordinates[uv + 1];
    }
  }

  bool _facesCamera() {
    final p = _triangle;
    final ax = p[_stride] - p[0];
    final ay = p[_stride + 1] - p[1];
    final az = p[_stride + 2] - p[2];
    final bx = p[2 * _stride] - p[0];
    final by = p[2 * _stride + 1] - p[1];
    final bz = p[2 * _stride + 2] - p[2];
    return (ay * bz - az * by) * Camera.forward.x +
            (az * bx - ax * bz) * Camera.forward.y +
            (ax * by - ay * bx) * Camera.forward.z <
        0;
  }

  /// Splits the triangle at height [y] into [_above] and [_below]; returns their corners.
  (int, int) _cut(double y) {
    var above = 0;
    var below = 0;
    for (var corner = 0; corner < 3; corner++) {
      final from = corner * _stride;
      final to = (corner + 1) % 3 * _stride;
      final fromUp = _triangle[from + 1] >= y;
      final toUp = _triangle[to + 1] >= y;
      final kept = fromUp ? _above : _below;
      final slot = (fromUp ? above++ : below++) * _stride;
      for (var i = 0; i < _stride; i++) {
        kept[slot + i] = _triangle[from + i];
      }
      if (fromUp == toUp) continue;
      final share =
          (y - _triangle[from + 1]) / (_triangle[to + 1] - _triangle[from + 1]);
      final a = above++ * _stride;
      final b = below++ * _stride;
      for (var i = 0; i < _stride; i++) {
        final between =
            _triangle[from + i] +
            (_triangle[to + i] - _triangle[from + i]) * share;
        _above[a + i] = between;
        _below[b + i] = between;
      }
    }
    return (above, below);
  }

  /// Sinks the colours of the first [corners] of [_below] into the water, more the deeper.
  void _tint(int corners, double waterline, Color water) {
    for (var o = 0; o < corners * _stride; o += _stride) {
      final depth = waterline - _below[o + 1];
      final share = (0.62 + 2.4 * depth).clamp(0.0, 1.0);
      _below[o + 3] += (water.r - _below[o + 3]) * share;
      _below[o + 4] += (water.g - _below[o + 4]) * share;
      _below[o + 5] += (water.b - _below[o + 5]) * share;
    }
  }

  /// Adds a flat shape with [corners] corners, 3 or 4, as seen on the screen.
  void _emit(Float64List shape, int corners, Camera camera, Size screen) {
    if (corners < 3) return;
    final origin = camera.origin(screen);
    final unit = camera.unit(screen);
    final (right, up, forward) = (Camera.right, Camera.up, Camera.forward);
    for (var second = 1; second < corners - 1; second++) {
      var depths = 0.0;
      for (var k = 0; k < 3; k++) {
        final o = (k == 0 ? 0 : second + k - 1) * _stride;
        final (x, y, z) = (shape[o], shape[o + 1], shape[o + 2]);
        depths += x * forward.x + y * forward.y + z * forward.z;
        final corner = _count * 3 + k;
        _corners[corner * 2] =
            origin.dx + (x * right.x + y * right.y + z * right.z) * unit;
        _corners[corner * 2 + 1] =
            origin.dy - (x * up.x + y * up.y + z * up.z) * unit;
        _colors[corner] = _argb(shape[o + 3], shape[o + 4], shape[o + 5]);
        _textureAt[corner * 2] = shape[o + 6] * (_texture?.width ?? 0);
        _textureAt[corner * 2 + 1] = shape[o + 7] * (_texture?.height ?? 0);
      }
      _depths[_count++] = depths;
    }
  }

  static int _argb(double r, double g, double b) =>
      0xFF000000 | _byte(r) << 16 | _byte(g) << 8 | _byte(b);

  static int _byte(double share) => (share.clamp(0.0, 1.0) * 255).round();

  void _paintTriangles(Canvas canvas) {
    if (_count == 0) return;
    final order = List<int>.generate(_count, (i) => i, growable: false)
      ..sort((a, b) => _depths[b].compareTo(_depths[a]));
    final corners = Float32List(_count * 6);
    final textureAt = _texture == null ? null : Float32List(_count * 6);
    final colors = Int32List(_count * 3);
    for (var to = 0; to < _count; to++) {
      final from = order[to];
      for (var i = 0; i < 6; i++) {
        corners[to * 6 + i] = _corners[from * 6 + i];
        textureAt?[to * 6 + i] = _textureAt[from * 6 + i];
      }
      for (var i = 0; i < 3; i++) {
        colors[to * 3 + i] = _colors[from * 3 + i];
      }
    }
    final vertices = Vertices.raw(
      VertexMode.triangles,
      corners,
      textureCoordinates: textureAt,
      colors: colors,
    );
    canvas.drawVertices(vertices, BlendMode.modulate, _paint);
    vertices.dispose();
  }

  void dispose() => _paint.shader?.dispose();
}

/// The turning part of a [Pose], ready to apply to many points.
class _Turn {
  _Turn(Pose pose)
    : _cy = math.cos(pose.yaw),
      _sy = math.sin(pose.yaw),
      _cp = math.cos(pose.pitch),
      _sp = math.sin(pose.pitch),
      _cr = math.cos(pose.roll),
      _sr = math.sin(pose.roll);

  final double _cy;
  final double _sy;
  final double _cp;
  final double _sp;
  final double _cr;
  final double _sr;

  (double, double, double) apply(double x, double y, double z) {
    final rolledX = x * _cr - y * _sr;
    final rolledY = x * _sr + y * _cr;
    final pitchedY = rolledY * _cp - z * _sp;
    final pitchedZ = rolledY * _sp + z * _cp;
    return (
      rolledX * _cy + pitchedZ * _sy,
      pitchedY,
      pitchedZ * _cy - rolledX * _sy,
    );
  }
}
