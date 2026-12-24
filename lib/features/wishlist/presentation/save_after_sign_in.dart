import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'save_after_sign_in.g.dart';

/// The trip whose heart a guest tapped, on their way to sign in. The home screen takes it when
/// they are back: it is saved if they signed in, and forgotten if they gave up.
@Riverpod(keepAlive: true)
class SaveAfterSignIn extends _$SaveAfterSignIn {
  @override
  ListingSummary? build() => null;

  void remember(ListingSummary listing) => state = listing;

  /// The trip, which is then forgotten.
  ListingSummary? take() {
    final listing = state;
    if (listing != null) state = null;
    return listing;
  }
}
