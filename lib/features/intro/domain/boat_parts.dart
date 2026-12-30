import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// Tells the parts of the boat model apart, by the middle of a triangle and the way it faces.
abstract final class BoatParts {
  /// The top and the sides of the bench, not the sloping hull close around it.
  static bool _isTheBench(Vec3 middle, Vec3 facing) =>
      middle.x.abs() < 0.27 &&
      middle.z.abs() < 0.08 &&
      middle.y < -0.045 &&
      middle.y > -0.1 &&
      (facing.y <= 0 || facing.y > 0.9);

  /// The inner sides of the hull face up, between its ends and its sides.
  static bool _isTheInside(Vec3 middle, Vec3 facing) =>
      facing.y > 0 && middle.x.abs() < 0.42 && middle.z.abs() < 0.24;

  /// Whether the hull keeps the water out of it.
  static bool staysDry(Vec3 middle, Vec3 facing) =>
      _isTheBench(middle, facing) || _isTheInside(middle, facing);

  /// The hull seen from inside, then the bench in it, then all the rest.
  static int layerOf(Vec3 middle, Vec3 facing) {
    if (_isTheBench(middle, facing)) return 1;
    return _isTheInside(middle, facing) && middle.y < 0.04 ? 0 : 2;
  }
}
