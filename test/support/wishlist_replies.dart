import 'catalog_replies.dart';
import 'fake_api.dart';

/// docs/API.md's wishlist entry around `Trip <slug>`.
Map<String, Object?> savedEntry(
  String slug, [
  Map<String, Object?> changes = const {},
]) => {
  'saved_at': '2026-12-10T02:17:02+00:00',
  'listing': listingItem(slug, changes),
};

/// A `GET wishlist` answer with those trips.
FakeReply wishlistReply(List<String> slugs) => FakeReply.json(200, {
  'data': [for (final slug in slugs) savedEntry(slug)],
});

/// What saving a trip answers.
FakeReply savedReply(String slug) =>
    FakeReply.json(201, {'data': savedEntry(slug)});
