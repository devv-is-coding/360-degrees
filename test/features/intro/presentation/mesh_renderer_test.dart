import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/mesh_model.dart';
import 'package:dgte_degrees/features/intro/domain/pose.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';
import 'package:dgte_degrees/features/intro/presentation/mesh_renderer.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

/// A red floor and a green one half a unit above it, both seen from above.
MeshModel _twoFloors() {
  const floor = <double>[-1, 0, 1, 1, 0, 1, 0, 0, -1];
  final low = [for (final v in floor) v];
  final high = [
    for (var i = 0; i < 9; i++) floor[i] + (i % 3 == 1 ? 0.5 : 0.0),
  ];
  final red = [
    for (var i = 0; i < 3; i++) ...[1.0, 0.0, 0.0],
  ];
  final green = [
    for (var i = 0; i < 3; i++) ...[0.0, 1.0, 0.0],
  ];
  return MeshModel(
    positions: Float32List.fromList([...low, ...high]),
    normals: Float32List.fromList([
      for (var i = 0; i < 6; i++) ...[0.0, 1.0, 0.0],
    ]),
    textureCoordinates: Float32List(12),
    colors: Float32List.fromList([...red, ...green]),
  );
}

Future<Color> _middleOf(MeshRenderer renderer) async {
  const size = Size(100, 100);
  final recorder = ui.PictureRecorder();
  renderer.draw(
    Canvas(recorder),
    size,
    pose: const Pose(position: Vec3(0, 0, 0), scale: 3),
    camera: const Camera(target: Vec3(0, 0, 0), focus: 0.5),
  );
  final image = await recorder.endRecording().toImage(100, 100);
  final bytes = (await image.toByteData())!;
  const at = (50 * 100 + 50) * 4;
  return Color.fromARGB(
    bytes.getUint8(at + 3),
    bytes.getUint8(at),
    bytes.getUint8(at + 1),
    bytes.getUint8(at + 2),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('draws the near over the far', () async {
    final colour = await _middleOf(MeshRenderer(_twoFloors()));
    expect(colour.g, greaterThan(colour.r));
  });

  test('draws a higher layer over a lower one, near or far', () async {
    final colour = await _middleOf(
      MeshRenderer(_twoFloors(), layerOf: (middle, _) => middle.y > 0 ? 0 : 1),
    );
    expect(colour.r, greaterThan(colour.g));
  });
}
