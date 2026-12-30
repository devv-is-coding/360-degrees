import 'package:dgte_degrees/features/intro/domain/coast.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/domain/vec3.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

const _phone = Size(400, 890);

IntroMoment _at(int milliseconds) =>
    IntroMoment.at(Duration(milliseconds: milliseconds));

Offset _onScreen(IntroMoment moment, Vec3 point) =>
    moment.camera.project(point, _phone);

void main() {
  test('lasts 3 to 5 seconds, with the fade into the app', () {
    final whole = IntroMoment.length + IntroMoment.leaving;
    expect(whole, greaterThanOrEqualTo(const Duration(seconds: 3)));
    expect(whole, lessThanOrEqualTo(const Duration(seconds: 5)));
  });

  test('opens on the plain paper of the opening screen', () {
    final start = _at(0);
    expect(start.world, 0);
    expect(start.stage, 0);
    expect(start.logo, 0);
    expect(start.name, 0);
  });

  test('takes off: along the runway first, then always up and on', () {
    final wheelsDown = _at(0).airplane.position.y;
    expect(_at(900).airplane.position.y, wheelsDown);
    var before = _at(960).airplane.position;
    for (var ms = 1000; ms <= 2800; ms += 40) {
      final now = _at(ms).airplane.position;
      expect(now.y, greaterThan(before.y));
      expect(now.x, greaterThan(before.x));
      before = now;
    }
  });

  test('has left the screen when the airplane is no longer drawn', () {
    final last = [
      for (var ms = 0; ms < 4300; ms += 10)
        if (_at(ms).airplaneInView) _at(ms),
    ].last;
    final middle = _onScreen(last, last.airplane.position);
    final reach = 0.5 * IntroMoment.airplaneScale * last.camera.unit(_phone);
    expect(
      (Offset.zero & _phone).inflate(reach).contains(middle),
      isFalse,
      reason: 'at $middle, reaching $reach',
    );
  });

  test('never leaves the screen without the airplane or the boat', () {
    final screen = Offset.zero & _phone;
    for (var ms = 0; ms <= IntroMoment.length.inMilliseconds; ms += 20) {
      final now = _at(ms);
      expect(
        (now.airplaneInView &&
                screen.contains(_onScreen(now, now.airplane.position))) ||
            screen.contains(_onScreen(now, now.boat.position)),
        isTrue,
        reason: 'at $ms ms',
      );
    }
  });

  test('ends with the boat above the logo, still sailing', () {
    for (final ms in [2600, 3400, 4300]) {
      final now = _at(ms);
      final boat = _onScreen(now, now.boat.position);
      expect((boat.dx - _phone.width / 2).abs(), lessThan(60));
      expect(boat.dy / _phone.height, inInclusiveRange(0.22, 0.4));
    }
    expect(
      (_at(4300).boat.position - _at(4200).boat.position).length,
      greaterThan(0.002),
    );
  });

  test('floats the boat on the sea: it bobs and tilts, but only a little', () {
    final heights = <double>[];
    for (var ms = 1000; ms <= 4300; ms += 50) {
      final boat = _at(ms).boat;
      heights.add(boat.position.y);
      expect(boat.position.x, greaterThan(coastAt(boat.position.z) + 0.8));
      expect(boat.roll.abs(), lessThan(0.16));
      expect(boat.pitch.abs(), lessThan(0.16));
    }
    heights.sort();
    expect(heights.last - heights.first, inInclusiveRange(0.04, 0.2));
  });

  test('ends on the logo and the name', () {
    final end = IntroMoment.at(IntroMoment.length);
    expect(end.stage, 1);
    expect(end.logo, 1);
    expect(end.logoScale, closeTo(1, 1e-9));
    expect(end.name, 1);
  });

  test('never jumps: a frame moves the picture and the models a little', () {
    var before = _at(0);
    for (var ms = 16; ms < IntroMoment.length.inMilliseconds; ms += 16) {
      final now = _at(ms);
      expect((now.camera.target - before.camera.target).length, lessThan(0.16));
      if (now.airplaneInView) {
        expect(
          (_onScreen(now, now.airplane.position) -
                  _onScreen(before, before.airplane.position))
              .distance,
          lessThan(_phone.width / 20),
          reason: 'airplane at $ms ms',
        );
      }
      expect((now.boat.position - before.boat.position).length, lessThan(0.06));
      before = now;
    }
  });
}
