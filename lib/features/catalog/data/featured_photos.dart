import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';

/// The most photos shown in turn.
const int mostFeaturedPhotos = 6;

/// The featured photo of each of the first [listings] that has one, each picture once, to show
/// in turn: at the top of Explore and in the landing page's hero. Kinds without pictures, such
/// as visas, add none.
List<Uri> featuredPhotos(Iterable<ListingSummary> listings) => listings
    .where((listing) => listing.type.hasPhotos)
    .map((listing) => listing.imageUrl)
    .nonNulls
    .toSet()
    .take(mostFeaturedPhotos)
    .toList(growable: false);
