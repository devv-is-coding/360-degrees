import 'dart:math';

import 'package:dgte_degrees/features/landing/presentation/echo_wave.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a wave starts unseen at the inner edge', () {
    final wave = EchoWave.at(0);

    expect(wave.spread, 0);
    expect(wave.strength, 0);
  });

  test('a wave spreads outward over its life', () {
    final spreads = [
      for (final t in [0.1, 0.3, 0.5, 0.7, 0.9]) EchoWave.at(t).spread,
    ];

    for (var i = 1; i < spreads.length; i++) {
      expect(spreads[i], greaterThan(spreads[i - 1]));
    }
    expect(EchoWave.at(0.999).spread, closeTo(1, 0.01));
  });

  test('a wave shows fully early on, then fades as it spreads', () {
    final peak = [for (var i = 0; i < 100; i++) EchoWave.at(i / 100).strength]
        .reduce(max);

    expect(peak, closeTo(1, 0.05));
    expect(EchoWave.at(0.5).strength, greaterThan(EchoWave.at(0.8).strength));
    expect(EchoWave.at(0.999).strength, lessThan(0.01));
  });

  test('time wraps around, so the wave repeats', () {
    expect(EchoWave.at(1.25).spread, EchoWave.at(0.25).spread);
    expect(EchoWave.at(1.25).strength, EchoWave.at(0.25).strength);
  });
}
