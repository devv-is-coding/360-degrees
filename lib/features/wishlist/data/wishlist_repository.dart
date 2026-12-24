import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';

/// The signed-in customer's saved listings (docs/API.md, *Wishlist*).
class WishlistRepository {
  WishlistRepository(this._api);

  final ApiClient _api;

  /// Those still on sale, the last saved first.
  Future<List<ListingSummary>> saved() => _api.get(
    'wishlist',
    decode: (data) => [
      for (final entry in data! as List<Object?>)
        ListingSummary.fromJson(
          (entry! as Map<String, Object?>)['listing']! as Map<String, Object?>,
        ),
    ],
  );

  /// Saves the listing [slug]. Again is harmless.
  Future<void> save(String slug) =>
      _api.postNoContent('wishlist', body: {'listing': slug});

  /// Takes the listing [slug] off.
  Future<void> remove(String slug) =>
      _api.delete('wishlist/${Uri.encodeComponent(slug)}');
}
