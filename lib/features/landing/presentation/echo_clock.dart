import 'dart:async';

import 'package:flutter/foundation.dart';

/// The one slow clock every echoing ring follows, so all of them move in the same frame.
///
/// The rings spread about 25 pixels a second: [_step] moves them less than a pixel at a time,
/// which looks the same as drawing on every frame the screen can show, for a fraction of the
/// work. It runs only while someone listens.
class EchoClock extends ChangeNotifier {
  static const Duration _step = Duration(milliseconds: 33);

  static final EchoClock shared = EchoClock();

  Timer? _timer;

  /// How long the clock has run.
  Duration get elapsed => _elapsed;
  Duration _elapsed = Duration.zero;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _timer ??= Timer.periodic(_step, (_) {
      _elapsed += _step;
      notifyListeners();
    });
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (hasListeners) return;
    _timer?.cancel();
    _timer = null;
  }
}
