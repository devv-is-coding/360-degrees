import 'fixtures.dart';

/// docs/API.md's listing example under another [slug], as `Trip <slug>`, with some keys
/// replaced.
Map<String, Object?> listingItem(
  String slug, [
  Map<String, Object?> changes = const {},
]) => {
  ...fixture('catalog/listing.json')! as Map<String, Object?>,
  'slug': slug,
  'name': 'Trip $slug',
  'image_url': null,
  ...changes,
};
