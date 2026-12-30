import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// Where a model is, how large, and which way it faces. Angles are in radians: [roll] around
/// its length (z), then [pitch] around x, then [yaw] around y.
final class Pose {
  const Pose({
    required this.position,
    this.scale = 1,
    this.yaw = 0,
    this.pitch = 0,
    this.roll = 0,
  });

  final Vec3 position;
  final double scale;
  final double yaw;
  final double pitch;
  final double roll;
}
