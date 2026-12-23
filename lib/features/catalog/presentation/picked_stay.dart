import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'picked_stay.g.dart';

/// The nights picked for the listing [slug]. Kept while the app runs, so the ones picked on its
/// page are there on the booking form, also after signing in on the way. Signing out clears
/// them.
@Riverpod(keepAlive: true)
class PickedStay extends _$PickedStay {
  @override
  Stay? build(String slug) {
    ref.listen(sessionControllerProvider.select(tokenOf), (before, now) {
      if (before != null && now != before) state = null;
    });
    return null;
  }

  void pick(Stay stay) => state = stay;
}
