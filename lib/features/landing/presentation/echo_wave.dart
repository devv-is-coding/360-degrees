import 'package:material_ui/material_ui.dart';

/// One ring of an echo at a moment of its life: how far it has spread, from 0 (at the inner
/// edge) to 1 (at the outer edge), and how strongly it shows, from 0 (unseen) to 1.
@immutable
class EchoWave {
  const EchoWave({required this.spread, required this.strength});

  /// The wave at [time], counted in whole lives: 0 is its birth, 1 its next birth. It appears
  /// softly, rushes out and slows down as it nears the edge, fading as it goes.
  factory EchoWave.at(double time) {
    final life = time % 1.0;
    final appear = (life / 0.12).clamp(0.0, 1.0);
    return EchoWave(
      spread: Curves.easeOutCubic.transform(life),
      strength: appear * (1 - Curves.easeIn.transform(life)),
    );
  }

  final double spread;
  final double strength;
}
