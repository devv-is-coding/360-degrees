import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

Map<String, Object?> _listing([Map<String, Object?> changes = const {}]) => {
  ...fixture('catalog/listing.json')! as Map<String, Object?>,
  ...changes,
};

void main() {
  test('parses API.md listing example', () {
    final listing = ListingSummary.fromJson(_listing());

    expect(listing.slug, 'apo-island');
    expect(listing.name, 'Apo Island Day Trip');
    expect(listing.type, ListingType.tour);
    expect(listing.summary, 'Snorkel with sea turtles…');
    expect(
      listing.fromPrice,
      const Money(amountMinor: 129900, currency: 'PHP', formatted: '₱1,299.00'),
    );
    expect(listing.imageUrl, isNotNull);
    expect(listing.rating.average, 4.5);
    expect(listing.rating.count, 12);
    expect(listing.departsOn, CalendarDate.parse('2027-03-10'));
    expect(listing.returnsOn, CalendarDate.parse('2027-03-13'));
  });

  test('unknown type parses to unknown', () {
    final listing = ListingSummary.fromJson(_listing({'type': 'cruise'}));

    expect(listing.type, ListingType.unknown);
  });

  test('null average rating is allowed', () {
    // A listing nobody has reviewed yet, as the local seed data sends it.
    final listing = ListingSummary.fromJson(
      _listing({
        'rating': {'average': null, 'count': 0},
      }),
    );

    expect(listing.rating.average, isNull);
    expect(listing.rating.count, 0);
  });

  test('null dates and image on a hotel', () {
    final listing = ListingSummary.fromJson(
      _listing({
        'type': 'hotel',
        'departs_on': null,
        'returns_on': null,
        'image_url': null,
      }),
    );

    expect(listing.type, ListingType.hotel);
    expect(listing.departsOn, isNull);
    expect(listing.returnsOn, isNull);
    expect(listing.imageUrl, isNull);
  });

  test('null from_price is allowed', () {
    // A published listing whose options are all inactive: the backend sends no price
    // (docs/API.md: null "when the listing has none").
    final listing = ListingSummary.fromJson(_listing({'from_price': null}));

    expect(listing.fromPrice, isNull);
  });
}
