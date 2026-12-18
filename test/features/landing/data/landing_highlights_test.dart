import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/landing/data/review_summary.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

ListingSummary _listing(String slug, {double? average, int count = 0}) =>
    ListingSummary.fromJson({
      ...fixture('catalog/listing.json')! as Map<String, Object?>,
      'slug': slug,
      'rating': {'average': average, 'count': count},
    });

void main() {
  group('summarizeReviews', () {
    test('weights each listing by its number of reviews', () {
      final summary = summarizeReviews([
        _listing('a', average: 5, count: 3),
        _listing('b', average: 4, count: 1),
        _listing('c'),
      ]);

      expect(summary?.count, 4);
      expect(summary?.average, closeTo(4.75, 0.001));
    });

    test('no reviews gives no summary', () {
      expect(summarizeReviews([_listing('a'), _listing('b')]), isNull);
      expect(summarizeReviews(const []), isNull);
    });
  });
}
