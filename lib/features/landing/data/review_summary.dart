import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';

/// The listings' reviews taken together: their [average] rating out of 5 and their [count].
class ReviewSummary {
  const ReviewSummary({required this.average, required this.count});

  final double average;
  final int count;
}

/// The reviews of [listings] together, each listing weighted by its number of reviews; null
/// when none has any.
ReviewSummary? summarizeReviews(List<ListingSummary> listings) {
  var count = 0;
  var total = 0.0;
  for (final listing in listings) {
    final average = listing.rating.average;
    if (average == null || listing.rating.count == 0) continue;
    count += listing.rating.count;
    total += average * listing.rating.count;
  }
  return count == 0
      ? null
      : ReviewSummary(average: total / count, count: count);
}
