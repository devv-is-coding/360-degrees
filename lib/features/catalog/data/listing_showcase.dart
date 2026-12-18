import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';

/// What a listing's page shows off: its [photos] in the agency's order, and its most recent
/// [reviews] (at most 10, newest first).
class ListingShowcase {
  const ListingShowcase({required this.photos, required this.reviews});

  final List<ListingMedia> photos;
  final List<ListingReview> reviews;
}
