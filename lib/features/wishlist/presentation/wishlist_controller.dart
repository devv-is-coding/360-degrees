import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/wishlist/data/wishlist_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'wishlist_controller.g.dart';

/// The listings saved by the customer signed in with [session], the last saved first.
@riverpod
class WishlistController extends _$WishlistController {
  /// What each heart being sent was last set to, by slug.
  final Map<String, bool> _wanted = {};

  @override
  Future<List<ListingSummary>> build(SignedIn session) =>
      ref.watch(wishlistRepositoryProvider).saved();

  /// Saves [listing] or takes it off: shown at once, and undone when it fails, which it throws.
  /// Set again while the first is still on its way, the last one wins.
  Future<void> setSaved(ListingSummary listing, {required bool saved}) async {
    final slug = listing.slug;
    // The heart may be gone before the answer comes.
    final link = ref.keepAlive();
    try {
      if (state.hasError && !state.isLoading) ref.invalidateSelf();
      final before = await future;
      final place = before.indexWhere((other) => other.slug == slug);
      _show(listing, saved: saved);
      final isOnItsWay = _wanted.containsKey(slug);
      _wanted[slug] = saved;
      if (isOnItsWay) return;
      try {
        await _send(listing, place: place);
      } finally {
        _wanted.remove(slug);
      }
    } finally {
      link.close();
    }
  }

  /// Sends what [listing]'s heart is set to until it stays so. [place] is where it was in the
  /// list, -1 when it was not.
  Future<void> _send(ListingSummary listing, {required int place}) async {
    final slug = listing.slug;
    final repository = ref.read(wishlistRepositoryProvider);
    var known = place >= 0;
    while (_wanted[slug] != known) {
      final wanted = !known;
      try {
        await (wanted ? repository.save(slug) : repository.remove(slug));
      } on Object {
        if (ref.mounted) _show(listing, saved: known, place: place);
        rethrow;
      }
      if (!ref.mounted) return;
      known = wanted;
    }
    // The list may have been read again meanwhile, from before the change.
    _show(listing, saved: known);
  }

  void _show(ListingSummary listing, {required bool saved, int place = 0}) {
    final all = state.value;
    if (all == null) return;
    final at = all.indexWhere((other) => other.slug == listing.slug);
    if (saved == at >= 0) return;
    state = AsyncData(
      saved
          ? ([...all]..insert(place.clamp(0, all.length), listing))
          : ([...all]..removeAt(at)),
    );
  }
}
