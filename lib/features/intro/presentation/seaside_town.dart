import 'dart:math';
import 'dart:ui';

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/coast.dart';
import 'package:dgte_degrees/features/intro/domain/diorama_builder.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// The model town the opening animation plays in: a runway, a quiet pale town around it, a row
/// of bright houses and shops by the beach, and the sea. In the colours of the app: by day in
/// the light theme, with its windows lit in the dark one.
///
/// It is built once and then only moved. [dispose] it when the animation is over.
class SeasideTown {
  factory SeasideTown(AppPalette palette) {
    final town = _Town(palette)..build();
    return SeasideTown._(
      palette,
      _vertices(town._make),
      _vertices(town._front),
      [for (final car in town._cars()) _vertices(car)],
    );
  }

  SeasideTown._(this.palette, this._behind, this._front, this._cars);

  static Vertices _vertices(DioramaBuilder made) {
    final (corners, colors) = made.build();
    return Vertices.raw(VertexMode.triangles, corners, colors: colors);
  }

  final AppPalette palette;

  /// Everything up to the beach road, everything in front of it, and the cars on it.
  final Vertices _behind;
  final Vertices _front;
  final List<Vertices> _cars;
  final Paint _paint = Paint()..color = const Color(0xFFFFFFFF);

  /// Where each car starts on the road and how fast it goes, along z.
  static const List<(double, double)> _drives = [
    (-9.5, 1.5),
    (-3.4, 1.2),
    (3.2, 1.35),
    (2.5, -1.3),
    (8.6, -1.5),
    (13.5, -1.2),
  ];

  /// Draws it [seconds] into the animation, on a [canvas] already moved to the scene's zero
  /// point and scaled to its units.
  void draw(Canvas canvas, double seconds) {
    canvas.drawVertices(_behind, BlendMode.modulate, _paint);
    for (var i = 0; i < _cars.length; i++) {
      final (from, speed) = _drives[i];
      final at = Camera.flat(Vec3(0, 0, from + speed * seconds));
      canvas
        ..save()
        ..translate(at.dx, at.dy)
        ..drawVertices(_cars[i], BlendMode.modulate, _paint)
        ..restore();
    }
    canvas.drawVertices(_front, BlendMode.modulate, _paint);
  }

  void dispose() {
    for (final part in [_behind, _front, ..._cars]) {
      part.dispose();
    }
  }
}

class _Town {
  _Town(this.palette)
    : _night = palette.paper.computeLuminance() < 0.3,
      _make = _builder(palette),
      _front = _builder(palette);

  static DioramaBuilder _builder(AppPalette palette) => DioramaBuilder(
    shade: Color.lerp(palette.ink, palette.sea.last, 0.5)!,
    shadowColor: _shadowOf(palette),
  );

  static Color _shadowOf(AppPalette palette) =>
      palette.paper.computeLuminance() < 0.3
      ? palette.lowest.withValues(alpha: 0.38)
      : palette.sea.last.withValues(alpha: 0.1);

  final AppPalette palette;
  final bool _night;
  final DioramaBuilder _make;
  final DioramaBuilder _front;
  final Random _random = Random(360);

  late final Color _pale = _night
      ? Color.lerp(palette.high, palette.highest, 0.4)!
      : palette.lowest;
  late final Color _wall = _night
      ? Color.lerp(palette.highest, palette.wheat, 0.18)!
      : palette.card;
  late final Color _glass = _night
      ? palette.wheat
      : Color.lerp(palette.paper, palette.sea.first, 0.24)!;
  late final Color _quietGlass = _night
      ? Color.lerp(palette.high, palette.wheat, 0.45)!
      : Color.lerp(palette.paper, palette.sea.first, 0.1)!;
  late final Color _land = _night
      ? palette.mist
      : Color.lerp(palette.paper, palette.mist, 0.6)!;
  late final Color _grass = Color.lerp(
    _land,
    palette.grove.first,
    _night ? 0.3 : 0.26,
  )!;
  late final Color _road = _night
      ? palette.paper
      : Color.lerp(palette.paper, palette.highest, 0.55)!;
  late final Color _sand = Color.lerp(
    _night ? palette.highest : palette.paper,
    palette.wheat,
    _night ? 0.22 : 0.55,
  )!;
  late final Color _leaf = Color.lerp(palette.grove.first, palette.teal, 0.45)!;
  late final Color _wood = Color.lerp(palette.gold, palette.wheat, 0.3)!;
  late final Color _white = _night
      ? Color.lerp(palette.ink, palette.highest, 0.25)!
      : palette.lowest;

  void build() {
    _landAndSea();
    _runway();
    _quietTown();
    _airport();
    _waterfront();
    _beach();
  }

  void _landAndSea() {
    final [shallow, deep] = palette.sea;
    final surf = Color.lerp(_sand, shallow, 0.4)!;
    final bay = Color.lerp(palette.paper, shallow, _night ? 0.75 : 0.42)!;
    final open = _night
        ? Color.lerp(shallow, deep, 0.7)!
        : Color.lerp(palette.paper, shallow, 0.72)!;
    final far = Color.lerp(open, deep, _night ? 0.4 : 0.15)!;
    const step = 0.4;
    void strip(double z, double from, double to, Color a, Color b) {
      final (near, next) = (coastAt(z), coastAt(z + step));
      _make.ground(
        [
          (near + from, z),
          (near + to, z),
          (next + to, z + step),
          (next + from, z + step),
        ],
        [a, b, b, a],
      );
    }

    for (var z = -28.0; z < 28; z += step) {
      strip(z, -44, -1.7, _land, _land);
      strip(z, -1.7, -0.35, _sand, _sand);
      strip(z, -0.35, 0, _sand, Color.lerp(_sand, surf, 0.7)!);
      strip(z, 0, 0.7, surf, bay);
      strip(z, 0.7, 2.6, bay, Color.lerp(bay, open, 0.55)!);
      strip(z, 2.6, 7, Color.lerp(bay, open, 0.55)!, open);
      strip(z, 7, 44, open, far);
    }
  }

  void _runway() {
    final tarmac = _night
        ? Color.lerp(palette.lowest, palette.high, 0.5)!
        : Color.lerp(palette.highest, palette.ink, 0.3)!;
    _make
      ..groundBox(-20, -1.9, 4.6, 1.9, _grass)
      ..groundBox(-20, -1.2, 3.4, 1.2, tarmac);
    for (var x = -14.0; x < 2.6; x += 1.1) {
      _make.groundBox(x, -0.05, x + 0.6, 0.05, _white);
    }
    for (var z = -0.95; z < 0.9; z += 0.32) {
      _make.groundBox(2.65, z, 3.2, z + 0.16, _white);
    }
    for (var x = -14.0; x < 3.4; x += 0.85) {
      for (final z in [-1.32, 1.24]) {
        _make.groundBox(x, z, x + 0.1, z + 0.1, palette.mustard);
      }
    }
  }

  /// Pale blocks in rows with streets between, taller at the back.
  void _quietTown() {
    const size = 2.3;
    for (var column = -8; column < 1; column++) {
      for (var row = -8; row < 9; row++) {
        final x = column * size + 0.5;
        final z = row * size + (row < 0 ? -0.3 : 0.45);
        if (z > -3 && z < 1.9) continue;
        if (z < 0 && z > -5.6 && x > -5) continue; // the airport
        final back = z < 0 || z > 7;
        final width = 1.3 + 0.4 * _random.nextDouble();
        final depth = 1.3 + 0.4 * _random.nextDouble();
        final height = (back ? 0.8 : 0.45) + (back ? 1.5 : 0.5) * _roll();
        _paleBlock(x, z, width, depth, height);
      }
    }
  }

  double _roll() => _random.nextDouble();

  void _paleBlock(double x, double z, double width, double depth, double h) {
    final (x1, z1) = (x + width, z + depth);
    _make
      ..shadow(x, z, x1, z1, h)
      ..stand(x + width / 2, z + depth / 2)
      ..block(x, 0, z, x1, h, z1, _pale);
    // A lower rim makes the roof read as a roof.
    _make.block(
      x + 0.12,
      h,
      z + 0.12,
      x + 0.12 + width * 0.35,
      h + 0.14,
      z + 0.12 + depth * 0.35,
      _pale,
    );
    _windows(x, z, x1, z1, 0.18, h - 0.1, _quietGlass);
  }

  /// Rows of windows on the two walls that show.
  void _windows(
    double x0,
    double z0,
    double x1,
    double z1,
    double low,
    double high,
    Color glass,
  ) {
    final (gap, wide, tall) = (0.36, 0.19, 0.24);
    for (var y = low; y + tall < high; y += 0.42) {
      for (var x = x0 + 0.16; x + wide < x1 - 0.06; x += gap) {
        if (_night && _roll() < 0.35) continue;
        _make.wallZ(z1, x, y, x + wide, y + tall, glass, lit: false);
      }
      for (var z = z0 + 0.16; z + wide < z1 - 0.06; z += gap) {
        if (_night && _roll() < 0.35) continue;
        _make.wallX(x1, y, z, y + tall, z + wide, glass, lit: false);
      }
    }
  }

  void _airport() {
    final roof = palette.sea.first;
    _make
      ..groundBox(-4.8, -4.9, 1.2, -1.9, _road)
      // The terminal: a long glass hall under a wide roof.
      ..shadow(-4, -4.5, -0.4, -3.2, 1)
      ..stand(-2.2, -3.8)
      ..block(-4, 0, -4.5, -0.4, 0.85, -3.2, _wall)
      ..wallZ(-3.2, -3.85, 0.12, -0.55, 0.68, _glass, lit: false)
      ..wallX(-0.4, 0.12, -4.35, 0.68, -3.35, _glass, lit: false);
    for (var x = -3.4; x < -0.7; x += 0.47) {
      _make.wallZ(-3.2, x, 0.12, x + 0.06, 0.68, _wall);
    }
    _make
      ..block(-4.15, 0.85, -4.65, -0.25, 1.02, -3.05, roof)
      // The control tower.
      ..roundShadow(0.55, -3.9, 0.3, 1.2)
      ..stand(0.55, -3.9)
      ..cone(0.55, -3.9, 0, 1.75, 0.26, 0.2, [_wall])
      ..cone(0.55, -3.9, 1.75, 2.15, 0.34, 0.46, [_glass])
      ..cone(0.55, -3.9, 2.15, 2.3, 0.52, 0.44, [palette.sun.last]);
    _tree(1.7, -2.6);
    _tree(2.4, -3.2);
  }

  /// The street behind the beach, with everything bright.
  void _waterfront() {
    _make.groundBox(4.75, -26, 5.45, 26, _road);
    for (var z = -20.0; z < 20; z += 0.9) {
      _make.groundBox(5.08, z, 5.12, z + 0.45, _white);
    }
    final [orange, coral] = palette.sun;
    _shop(3, -3.7, coral);
    _hotel(2.7, -6.2);
    _house(3, -7.9, palette.mustard, palette.wheat);
    _shop(3, -9.8, palette.teal);
    _house(3, -11.6, coral, _wall);
    _house(3, 2.4, coral, _wall);
    _shop(3, 4.2, palette.teal);
    _house(3, 6.1, palette.sea.first, palette.wheat);
    _shop(3, 7.9, orange);
    _house(3, 9.8, palette.mustard, _wall);
    _house(1, 2.5, palette.mustard, _wall);
    _house(-1.1, 2.7, palette.teal, _wall);
    _tree(2.4, 4.4);
    _tree(0.3, 4.3);
    for (var z = -13.0; z < 13; z += 1.75) {
      if (z.abs() > 1.3) _palm(5.75, z + 0.3 * _roll(), 1 + 0.3 * _roll());
    }
  }

  void _house(double x, double z, Color roof, Color wall) {
    final (wide, deep, high, peak) = (1.35, 1.25, 0.7, 1.3);
    final (x1, z1) = (x + wide, z + deep);
    final middle = z + deep / 2;
    const over = 0.1;
    _make
      ..shadow(x, z, x1, z1, 1)
      ..stand(x + wide / 2, middle)
      ..block(x, 0, z, x1, high, z1, wall)
      ..face([
        Vec3(x1, high, z1),
        Vec3(x1, high, z),
        Vec3(x1, peak, middle),
      ], wall)
      ..wallX(x1, 0, z + 0.2, 0.46, z + 0.48, palette.sea.last)
      ..wallX(x1, 0.22, z + 0.68, 0.5, z + 1.02, _glass, lit: false)
      ..wallZ(z1, x + 0.2, 0.22, x + 0.52, 0.5, _glass, lit: false)
      ..wallZ(z1, x + 0.8, 0.22, x + 1.12, 0.5, _glass, lit: false)
      ..face([
        Vec3(x - over, high - 0.1, z1 + over),
        Vec3(x1 + over, high - 0.1, z1 + over),
        Vec3(x1 + over, peak, middle),
        Vec3(x - over, peak, middle),
      ], roof)
      ..face([
        Vec3(x1 + over, high - 0.1, z - over),
        Vec3(x - over, high - 0.1, z - over),
        Vec3(x - over, peak, middle),
        Vec3(x1 + over, peak, middle),
      ], roof);
  }

  /// A shop with a striped awning over its window.
  void _shop(double x, double z, Color color) {
    final (wide, deep, high) = (1.35, 1.5, 1.05);
    final (x1, z1) = (x + wide, z + deep);
    _make
      ..shadow(x, z, x1, z1, high)
      ..stand(x + wide / 2, z + deep / 2)
      ..block(x, 0, z, x1, high, z1, _wall)
      ..block(x, high, z, x1, high + 0.12, z1, color, top: _pale)
      ..wallX(x1, 0.1, z + 0.12, 0.6, z + 0.92, _glass, lit: false)
      ..wallX(x1, 0, z + 1.04, 0.6, z + 1.36, palette.sea.last)
      ..wallZ(z1, x + 0.2, 0.2, x + 0.6, 0.62, _glass, lit: false)
      ..wallZ(z1, x + 0.8, 0.2, x + 1.18, 0.62, _glass, lit: false);
    const stripes = 8;
    for (var i = 0; i < stripes; i++) {
      final a = z + deep * i / stripes;
      final b = z + deep * (i + 1) / stripes;
      final stripe = i.isEven ? color : _white;
      _make
        ..face([
          Vec3(x1, 0.86, b),
          Vec3(x1 + 0.4, 0.62, b),
          Vec3(x1 + 0.4, 0.62, a),
          Vec3(x1, 0.86, a),
        ], stripe)
        ..wallX(x1 + 0.4, 0.53, a, 0.62, b, stripe);
    }
  }

  void _hotel(double x, double z) {
    final (x1, z1) = (x + 1.6, z + 1.9);
    const high = 2.3;
    _make
      ..shadow(x, z, x1, z1, high)
      ..stand(x + 0.8, z + 0.95)
      ..block(x, 0, z, x1, high, z1, _wall);
    for (var y = 0.3; y < 2; y += 0.5) {
      for (var i = 0; i < 4; i++) {
        final a = z + 0.14 + i * 0.43;
        _make
          ..wallX(x1, y, a, y + 0.3, a + 0.28, _glass, lit: false)
          ..block(x1, y - 0.07, a - 0.03, x1 + 0.13, y, a + 0.31, _white);
      }
      for (var i = 0; i < 3; i++) {
        final a = x + 0.18 + i * 0.46;
        _make.wallZ(z1, a, y, a + 0.28, y + 0.3, _glass, lit: false);
      }
    }
    _make
      ..block(x - 0.07, high, z - 0.07, x1 + 0.07, 2.42, z1 + 0.07, _pale)
      ..block(x + 0.2, 2.42, z + 0.25, x + 1, 2.72, z + 1, palette.sun.first);
  }

  void _tree(double x, double z) => _make
    ..roundShadow(x, z, 0.3, 0.4)
    ..stand(x, z)
    ..cone(x, z, 0, 0.3, 0.05, 0.05, [_wood], sides: 5)
    ..cone(x, z, 0.22, 0.5, 0.24, 0.36, [_leaf])
    ..cone(x, z, 0.5, 0.95, 0.36, 0.12, [_leaf]);

  void _palm(double x, double z, double height) {
    _front
      ..roundShadow(x, z, 0.32, height)
      ..stand(x, z)
      ..cone(x, z, 0, height, 0.055, 0.035, [_wood], sides: 5);
    const leaves = 8;
    for (var i = 0; i < leaves; i++) {
      final angle = 2 * pi * (i + 0.3) / leaves;
      final (c, s) = (cos(angle), sin(angle));
      Vec3 at(double out, double side, double y) =>
          Vec3(x + out * c - side * s, height + y, z + out * s + side * c);
      // Two halves, bent down at the tip; seen from either side.
      for (final leaf in [
        [at(0, 0, 0.02), at(0.3, 0.09, 0.09), at(0.3, -0.09, 0.09)],
        [at(0.3, 0.09, 0.09), at(0.6, 0, -0.12), at(0.3, -0.09, 0.09)],
      ]) {
        _front
          ..face(leaf, _leaf)
          ..face(leaf.reversed.toList(), _leaf);
      }
    }
  }

  void _beach() {
    final [orange, coral] = palette.sun;
    var turn = 0;
    for (final (z, out) in [
      (-10.6, 0.8),
      (-8.8, 0.75),
      (-6.9, 0.85),
      (-5.2, 0.7),
      (-1.1, 0.8),
      (0.9, 0.95),
      (3.2, 0.7),
      (5.0, 0.85),
      (7.2, 0.8),
    ]) {
      final color = [coral, palette.teal, orange][turn++ % 3];
      _umbrella(coastAt(z) - out, z, color);
    }
    _pier(-3.1);
  }

  void _umbrella(double x, double z, Color color) => _front
    ..roundShadow(x, z, 0.36, 0.55)
    ..groundBox(x + 0.05, z + 0.38, x + 0.6, z + 0.6, _white)
    ..groundBox(x + 0.05, z + 0.38, x + 0.2, z + 0.6, color)
    ..stand(x, z)
    ..cone(x, z, 0, 0.6, 0.02, 0.02, [_white], sides: 4)
    ..cone(x, z, 0.5, 0.72, 0.42, 0, [color, _white], sides: 10);

  void _pier(double z) {
    final from = coastAt(z) - 0.7;
    const length = 3.4;
    _front.shadow(from + 0.7, z, from + length, z + 0.55, 0.3);
    for (var x = from; x < from + length; x += 0.2) {
      _front.stand(x, z);
      if (((x - from) / 0.2).round() % 4 == 0) {
        _front.block(x, -0.1, z + 0.46, x + 0.08, 0.2, z + 0.54, _wood);
      }
      _front.block(x, 0.2, z, x + 0.17, 0.26, z + 0.55, _wood);
    }
    final end = from + length;
    _front
      ..stand(end + 0.3, z + 0.3)
      ..block(end, 0.2, z - 0.25, end + 0.85, 0.26, z + 0.8, _wood)
      ..block(end + 0.2, 0.26, z, end + 0.65, 0.62, z + 0.5, _wall)
      ..cone(end + 0.42, z + 0.25, 0.6, 1, 0.5, 0, [
        palette.sun.last,
        _white,
      ], sides: 8);
  }

  /// Small cars at the start of the road, one for each drive: up the road on its near side,
  /// down it on the far one.
  List<DioramaBuilder> _cars() {
    final colors = [
      palette.sun.last,
      palette.mustard,
      _white,
      palette.teal,
      _white,
      palette.sun.first,
    ];
    return [
      for (final (i, color) in colors.indexed)
        _car(SeasideTown._drives[i].$2 > 0 ? 4.8 : 5.16, color),
    ];
  }

  DioramaBuilder _car(double x, Color color) {
    final tire = palette.sea.last;
    return _builder(palette)
      ..shadow(x, 0, x + 0.24, 0.5, 0.2)
      ..stand(0, 0)
      ..block(x + 0.01, 0, 0.06, x + 0.23, 0.05, 0.44, tire)
      ..block(x, 0.05, 0, x + 0.24, 0.17, 0.5, color)
      ..block(x + 0.02, 0.17, 0.1, x + 0.22, 0.28, 0.4, _glass, top: color);
  }
}
