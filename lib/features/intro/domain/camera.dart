import 'dart:math';
import 'dart:ui';

import 'package:dgte_degrees/features/intro/domain/vec3.dart';

/// Looks down on the scene at a slant, always from the same side and with no vanishing point,
/// as on a model town: things keep their size wherever they are. It only moves along
/// ([target]) and comes closer ([zoom]).
///
/// On the screen x runs to the lower right, z to the lower left, and y up.
final class Camera {
  const Camera({required this.target, this.zoom = 1, this.focus = 0.42});

  /// How steeply it looks down: the sine and cosine of the angle.
  static const double _sine = 0.6;
  static const double _cosine = 0.8;

  static const Vec3 right = Vec3(sqrt1_2, 0, -sqrt1_2);
  static const Vec3 up = Vec3(-sqrt1_2 * _sine, _cosine, -sqrt1_2 * _sine);
  static const Vec3 forward = Vec3(
    -sqrt1_2 * _cosine,
    -_sine,
    -sqrt1_2 * _cosine,
  );

  /// How many units of the scene fit across the screen's shorter side.
  static const double _across = 7;

  /// What is in the middle of the picture.
  final Vec3 target;
  final double zoom;

  /// How far down the screen [target] is, 0 to 1.
  final double focus;

  /// Pixels for one unit of the scene.
  double unit(Size screen) => screen.shortestSide / _across * zoom;

  /// Where the scene's zero point is on [screen].
  Offset origin(Size screen) {
    final pixels = unit(screen);
    return Offset(
      screen.width / 2 - target.dot(right) * pixels,
      screen.height * focus + target.dot(up) * pixels,
    );
  }

  /// Where [point] is on [screen].
  Offset project(Vec3 point, Size screen) =>
      origin(screen) + flat(point) * unit(screen);

  /// Where [point] is in the picture, in units of the scene from its zero point: the same
  /// wherever the camera is.
  static Offset flat(Vec3 point) => Offset(point.dot(right), -point.dot(up));
}
