import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_showcase.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/landing/data/landing_photo.dart';
import 'package:dgte_degrees/features/landing/data/landing_review.dart';

/// What the landing page shows of the newest listings: their [photos], and one real [review]
/// to quote (null when none is good enough to quote).
class LandingShowcase {
  const LandingShowcase({required this.photos, required this.review});

  /// Before the listings' pages load: their main pictures, and no review.
  LandingShowcase.fromListings(List<ListingSummary> listings)
    : photos = LandingPhoto.fromListings(listings),
      review = null;

  final List<LandingPhoto> photos;
  final LandingReview? review;
}

/// Reads each of [listings]' pages with [showcaseOf], in parallel.
///
/// Photos: every picture, in listing order, each listing's featured one first; a listing whose
/// page cannot be read, or has no pictures, keeps its main picture; a picture used twice shows
/// once; a visa's page is read for its reviews only.
///
/// Review: of the reviews with words and four stars or more, the best rated, then the newest.
/// Never a made-up one: with none, there is no review.
Future<LandingShowcase> collectLandingShowcase(
  List<ListingSummary> listings,
  Future<ListingShowcase> Function(String slug) showcaseOf,
) async {
  final pages = await Future.wait([
    for (final listing in listings) _read(listing, showcaseOf),
  ]);
  final seen = <Uri>{};
  final photos = <LandingPhoto>[];
  final reviews = <LandingReview>[];
  for (final (i, page) in pages.indexed) {
    final listing = listings[i];
    if (page == null || page.photos.isEmpty || !listing.type.hasPhotos) {
      photos.addAll(
        LandingPhoto.fromListings([listing]).where((p) => seen.add(p.url)),
      );
    } else {
      final ordered = [
        ...page.photos.where((m) => m.featured),
        ...page.photos.where((m) => !m.featured),
      ];
      for (final m in ordered) {
        if (seen.add(m.url)) {
          photos.add(
            LandingPhoto(
              url: m.url,
              description: m.description,
              listing: listing,
            ),
          );
        }
      }
    }
    for (final review in page?.reviews ?? const <ListingReview>[]) {
      final quoted = LandingReview(review: review, listing: listing);
      if (review.rating >= 4 && quoted.words.isNotEmpty) reviews.add(quoted);
    }
  }
  reviews.sort((a, b) {
    final byRating = b.review.rating.compareTo(a.review.rating);
    if (byRating != 0) return byRating;
    final epoch = DateTime.utc(0);
    return (b.review.createdAt ?? epoch).compareTo(a.review.createdAt ?? epoch);
  });
  return LandingShowcase(
    photos: photos,
    review: reviews.isEmpty ? null : reviews.first,
  );
}

Future<ListingShowcase?> _read(
  ListingSummary listing,
  Future<ListingShowcase> Function(String slug) showcaseOf,
) async {
  try {
    return await showcaseOf(listing.slug);
  } on ApiFailure {
    return null;
  }
}
