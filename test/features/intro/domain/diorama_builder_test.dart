import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/diorama_builder.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

const _red = Color(0xFFFF0000);
const _blue = Color(0xFF0000FF);

DioramaBuilder _builder() => DioramaBuilder(
  shade: const Color(0xFF000000),
  shadowColor: const Color(0x20000000),
);

void main() {
  test('keeps the three sides of a block that show, the top the brightest', () {
    final (corners, colors) =
        (_builder()
              ..stand(0, 0)
              ..block(0, 0, 0, 1, 1, 1, _red))
            .build();
    // Two triangles for each side.
    expect(colors, hasLength(3 * 2 * 3));
    expect(corners, hasLength(colors.length * 2));
    final reds = [
      for (var i = 0; i < colors.length; i += 6) colors[i] >> 16 & 0xFF,
    ];
    final [right, left, top] = reds;
    expect(top, greaterThan(left));
    expect(left, greaterThan(right));
  });

  test('leaves out what faces away', () {
    final (_, colors) =
        (_builder()
              ..stand(0, 0)
              ..face(const [Vec3(0, 0, 0), Vec3(0, 1, 0), Vec3(1, 1, 0)], _red))
            .build();
    expect(colors, isEmpty);
  });

  test('draws the ground first, then far things before near ones', () {
    final (_, colors) =
        (_builder()
              ..stand(5, 5)
              ..wallZ(5, 0, 0, 1, 1, _red, lit: false)
              ..stand(-5, -5)
              ..wallZ(-5, 0, 0, 1, 1, _blue, lit: false)
              ..groundBox(0, 0, 1, 1, const Color(0xFF00FF00)))
            .build();
    expect(
      [for (var i = 0; i < colors.length; i += 6) colors[i] & 0xFFFFFFFF],
      [0xFF00FF00, _blue.toARGB32(), _red.toARGB32()],
    );
  });

  test('the camera sees x to the lower right, z to the lower left, y up', () {
    const camera = Camera(target: Vec3(0, 0, 0));
    const screen = Size(400, 800);
    final middle = camera.project(const Vec3(0, 0, 0), screen);
    final x = camera.project(const Vec3(1, 0, 0), screen) - middle;
    final z = camera.project(const Vec3(0, 0, 1), screen) - middle;
    final y = camera.project(const Vec3(0, 1, 0), screen) - middle;
    expect(x.dx > 0 && x.dy > 0, isTrue);
    expect(z.dx < 0 && z.dy > 0, isTrue);
    expect(y.dx.abs() < 1e-9 && y.dy < 0, isTrue);
  });
}
