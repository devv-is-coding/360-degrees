import 'dart:math';

import 'package:dgte_degrees/features/intro/domain/camera.dart';
import 'package:dgte_degrees/features/intro/domain/pose.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';
import 'package:dgte_degrees/features/intro/domain/water.dart';
import 'package:flutter/animation.dart';

/// Everything in the opening animation at one moment. An airplane takes off from a small seaside
/// town; the view goes with it over the houses and the beach, and stays with a boat sailing out
/// while the agency's logo and name appear underneath.
///
/// Shares ([world], [stage], [logo], [name]) go from 0, not there, to 1.
final class IntroMoment {
  const IntroMoment._({
    required this.seconds,
    required this.camera,
    required this.airplane,
    required this.airplaneInView,
    required this.boat,
    required this.boatSpeed,
    required this.world,
    required this.stage,
    required this.logo,
    required this.logoScale,
    required this.name,
  });

  factory IntroMoment.at(Duration elapsed) {
    final ms = elapsed.inMicroseconds / 1000;
    final seconds = ms / 1000;
    final travel = _share(ms, 250, 2550, Curves.easeInOutSine);
    // Never quite still: the view keeps coming closer to the boat.
    final closer = _share(ms, 1500, 4300, Curves.easeOutSine);
    final sail = _share(ms, 1000, 4720, Curves.easeOutSine);
    return IntroMoment._(
      seconds: seconds,
      camera: Camera(
        target: Vec3.lerp(
          const Vec3(-0.6, 0.4, 0),
          Vec3(10.5 + 0.35 * closer, 0, 0.35),
          travel,
        ),
        zoom: 1 + 0.16 * closer,
        focus: 0.46 - 0.12 * travel,
      ),
      airplane: _airplane(seconds),
      airplaneInView: ms < _flightEnds,
      boat: _boat(seconds, sail),
      boatSpeed: 1 - 0.55 * sail,
      world: _share(ms, 0, 450, Curves.easeOut),
      stage: _share(ms, 1850, 2650, Curves.easeInOut),
      logo: _share(ms, 2350, 2750, Curves.easeOut),
      logoScale: 0.6 + 0.4 * _share(ms, 2350, 3000, Curves.easeOutBack),
      name: _share(ms, 2650, 3650, Curves.linear),
    );
  }

  /// How long the animation plays before it fades into the app.
  static const Duration length = Duration(milliseconds: 4300);

  /// How long that fade takes.
  static const Duration leaving = Duration(milliseconds: 420);

  static const double _flightEnds = 2900;

  /// How large the models are, whatever the size in their files.
  static const double airplaneScale = 3.3;
  static const double boatScale = 3.6;

  /// How far the airplane's middle is above its wheels, for an airplane of size 1.
  static const double _onWheels = 0.173;

  /// Time since the start, for what keeps moving, such as the waves.
  final double seconds;
  final Camera camera;
  final Pose airplane;
  final bool airplaneInView;
  final Pose boat;

  /// How strong the boat's wake is, 0 to 1.
  final double boatSpeed;

  /// The plain background of the opening screen turning into the scene.
  final double world;

  /// The scene making room for the logo and the name under it.
  final double stage;
  final double logo;
  final double logoScale;
  final double name;

  /// How far [ms] is between [from] and [to], eased by [curve].
  static double _share(double ms, double from, double to, Curve curve) =>
      curve.transform(((ms - from) / (to - from)).clamp(0, 1));

  /// Gathers speed along the runway, lifts its nose, and climbs out over the sea.
  static Pose _airplane(double seconds) {
    final rolling = max(0.0, seconds - 0.2);
    final flying = max(0.0, seconds - 0.95);
    final lift = Curves.easeInOut.transform((flying / 0.7).clamp(0, 1));
    return Pose(
      position: Vec3(
        -1.7 + 3.35 * pow(rolling, 2.05),
        _onWheels * airplaneScale + 1.7 * pow(flying, 1.6),
        -0.25 * pow(flying, 2),
      ),
      scale: airplaneScale,
      yaw: pi / 2 + 0.12 * flying,
      pitch: -0.24 * lift,
      roll: 0.16 * sin(1.5 * flying) * lift,
    );
  }

  /// Sails out from the beach on the waves, slower and slower.
  static Pose _boat(double seconds, double sail) {
    final x = 8.9 + 2.5 * sail;
    final z = 1.5 - 1.15 * sail;
    const reach = 0.5;
    double at(double dx, double dz) => waterHeight(x + dx, z + dz, seconds);
    return Pose(
      position: Vec3(x, waterline * boatScale + at(0, 0), z),
      scale: boatScale,
      yaw: atan2(1.15, 2.5) - 0.12 * sail,
      pitch: (at(0, -reach) - at(0, reach)) / (2 * reach),
      roll: 0.05 * (1 - sail) + (at(reach, 0) - at(-reach, 0)) / (2 * reach),
    );
  }

  /// How far the boat's middle sits above the water, for a boat of size 1.
  static const double waterline = 0.07;
}
