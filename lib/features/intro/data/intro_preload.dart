import 'dart:async';

import 'package:dgte_degrees/features/intro/data/intro_models.dart';

/// The opening animation's models, already loading while the app starts. Whoever [take]s them
/// owns them: nothing here holds on to them afterwards.
class IntroPreload {
  IntroPreload(Future<IntroModels> models) : _models = models {
    // Whoever takes them hears of a failure; until then it must not count as unhandled.
    unawaited(models.then<void>((_) {}, onError: (_) {}));
  }

  Future<IntroModels>? _models;

  /// The models, the first time; null after that, so the animation plays once per launch.
  Future<IntroModels>? take() {
    final models = _models;
    _models = null;
    return models;
  }
}
