import 'dart:io';
import 'dart:typed_data';

import 'package:dgte_degrees/features/intro/data/glb_parser.dart';
import 'package:dgte_degrees/features/intro/domain/boat_parts.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('finds what shows of the bench in the boat, and nothing else', () {
    final file = File('assets/intro/boat.glb').readAsBytesSync();
    final mesh = parseGlb(ByteData.sublistView(file)).mesh;
    final p = mesh.positions;
    var bench = 0;
    for (var t = 0; t < p.length; t += 9) {
      double mean(List<double> of, int axis) =>
          (of[t + axis] + of[t + 3 + axis] + of[t + 6 + axis]) / 3;
      final middle = Vec3(mean(p, 0), mean(p, 1), mean(p, 2));
      final facing = Vec3(
        mean(mesh.normals, 0),
        mean(mesh.normals, 1),
        mean(mesh.normals, 2),
      );
      if (BoatParts.layerOf(middle, facing) != 1) continue;
      bench++;
      expect(BoatParts.staysDry(middle, facing), isTrue);
      // Light wood, unlike the dark hull.
      expect(mesh.colors[t], greaterThan(0.9));
    }
    // A plank: two triangles for its top and for each of its four sides.
    expect(bench, 10);
  });

  test('lets the water tint the outside of the hull and the oars', () {
    expect(
      BoatParts.staysDry(const Vec3(0, -0.1, 0.2), const Vec3(0, -0.3, 0.9)),
      isFalse,
    );
    expect(
      BoatParts.staysDry(const Vec3(0, -0.1, 0.45), const Vec3(0, 1, 0)),
      isFalse,
    );
  });
}
