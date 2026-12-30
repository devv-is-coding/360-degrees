import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:dgte_degrees/features/intro/data/glb_parser.dart';
import 'package:dgte_degrees/features/intro/domain/mesh_model.dart';
import 'package:flutter_test/flutter_test.dart';

ByteData _file(String name) =>
    ByteData.sublistView(File('assets/intro/$name').readAsBytesSync());

/// The size of [mesh] along x, y and z.
List<double> _size(MeshModel mesh) => [
  for (var axis = 0; axis < 3; axis++)
    () {
      final along = [
        for (var i = axis; i < mesh.positions.length; i += 3) mesh.positions[i],
      ];
      return along.reduce(max) - along.reduce(min);
    }(),
];

void main() {
  test('reads the whole airplane, with its texture', () {
    final plane = parseGlb(_file('airplane.glb'));

    expect(plane.mesh.triangleCount, 1772);
    expect(plane.textureBytes, isNotNull);
    // A PNG file.
    expect(plane.textureBytes!.sublist(1, 4), 'PNG'.codeUnits);
  });

  test('reads the whole boat, with its own colours', () {
    final boat = parseGlb(_file('boat.glb'));

    expect(boat.mesh.triangleCount, 1060);
    expect(boat.textureBytes, isNull);
    // The dark wood of the hull: 0.19 in the file's linear light is 0.47 on a screen.
    expect(boat.mesh.colors[0], closeTo(0.473, 0.01));
    expect(boat.mesh.colors[1], closeTo(0.332, 0.01));
  });

  test(
    'brings both to the same size, though one file is 2,000 times larger',
    () {
      for (final name in ['airplane.glb', 'boat.glb']) {
        final mesh = parseGlb(_file(name)).mesh;
        expect(_size(mesh).reduce(max), closeTo(1, 1e-5), reason: name);
        for (var axis = 0; axis < 3; axis++) {
          final along = [
            for (var i = axis; i < mesh.positions.length; i += 3)
              mesh.positions[i],
          ];
          expect(along.reduce(max) + along.reduce(min), closeTo(0, 1e-5));
        }
      }
    },
  );

  test('refuses a file that is not a model', () {
    expect(() => parseGlb(ByteData(4)), throwsFormatException);
    expect(() => parseGlb(ByteData(64)), throwsFormatException);
  });
}
