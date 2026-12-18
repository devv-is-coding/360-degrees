import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';

/// A real customer [review] the landing page quotes, with the [listing] it is about.
class LandingReview {
  const LandingReview({required this.review, required this.listing});

  final ListingReview review;
  final ListingSummary listing;

  /// What the customer wrote: their words, or their title when they wrote no more.
  String get words {
    final content = review.content?.trim() ?? '';
    return content.isNotEmpty ? content : (review.title?.trim() ?? '');
  }
}
