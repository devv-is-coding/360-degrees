import 'dart:ui';

import 'package:dgte_degrees/features/intro/data/glb_parser.dart';
import 'package:dgte_degrees/features/intro/domain/mesh_model.dart';
import 'package:flutter/services.dart';

/// The two 3D models of the opening animation, ready to draw. [dispose] it when it has played.
class IntroModels {
  const IntroModels._({
    required this.airplane,
    required this.texture,
    required this.boat,
  });

  static Future<IntroModels> load(AssetBundle bundle) async {
    final (airplaneFile, boatFile) = await (
      bundle.load('assets/intro/airplane.glb'),
      bundle.load('assets/intro/boat.glb'),
    ).wait;
    final airplane = parseGlb(airplaneFile);
    final boat = parseGlb(boatFile);
    final codec = await instantiateImageCodec(airplane.textureBytes!);
    final frame = await codec.getNextFrame();
    codec.dispose();
    return IntroModels._(
      airplane: airplane.mesh,
      texture: frame.image,
      boat: boat.mesh,
    );
  }

  final MeshModel airplane;
  final Image texture;
  final MeshModel boat;

  void dispose() => texture.dispose();
}
