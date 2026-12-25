import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';

/// A real picture from the agency's catalogue, as the landing page shows it: where it is
/// ([url]), what it shows ([description], null when the agency wrote none) and the [listing]
/// it belongs to.
class LandingPhoto {
  const LandingPhoto({
    required this.url,
    required this.description,
    required this.listing,
  });

  /// The listings' main pictures (`image_url`), shown until their full photo sets load. Kinds
  /// without pictures, such as visas, add none.
  static List<LandingPhoto> fromListings(List<ListingSummary> listings) => [
    for (final listing in listings)
      if (listing.imageUrl case final url? when listing.type.hasPhotos)
        LandingPhoto(url: url, description: null, listing: listing),
  ];

  final Uri url;
  final String? description;
  final ListingSummary listing;
}
