import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_sort.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sends only the filters that are set', () {
    expect(const ListingQuery().toParameters(), {'sort': 'newest'});
  });

  test('sends every filter under its API name', () {
    final query = ListingQuery(
      type: ListingType.tour,
      sort: ListingSort.priceHigh,
      minPrice: 100000,
      maxPrice: 119900,
      search: 'apo',
      locality: 'PH',
      departsFrom: CalendarDate.parse('2027-01-10'),
      departsTo: CalendarDate.parse('2027-02-01'),
    );

    expect(query.toParameters(), {
      'type': 'tour',
      'sort': '-price',
      'min_price': 100000,
      'max_price': 119900,
      'search': 'apo',
      'locality': 'PH',
      'from': '2027-01-10',
      'to': '2027-02-01',
    });
  });

  test('every sort has the name the API knows', () {
    expect(ListingSort.values.map((s) => s.apiName), [
      'newest',
      'price',
      '-price',
      'rating',
      'name',
      'departure',
    ]);
  });

  test('counts the filters a customer set: price, place and dates', () {
    expect(const ListingQuery(type: ListingType.hotel).filterCount, 0);
    expect(
      ListingQuery(
        minPrice: 1,
        maxPrice: 2,
        locality: 'Siquijor',
        departsFrom: CalendarDate.parse('2027-01-10'),
      ).filterCount,
      3,
    );
  });

  test('hotels and visas drop the filters only tours have', () {
    final tours = ListingQuery(
      minPrice: 5,
      locality: 'PH',
      departsFrom: CalendarDate.parse('2027-01-10'),
      departsTo: CalendarDate.parse('2027-01-12'),
    );

    expect(
      tours.withType(ListingType.hotel),
      const ListingQuery(type: ListingType.hotel, minPrice: 5),
    );
    expect(tours.withType(ListingType.tour).locality, 'PH');
    expect(tours.withType(null).type, isNull);
  });

  test('the words looked for stay with any type, and are no filter', () {
    const query = ListingQuery(search: 'palwa', minPrice: 5);

    expect(query.withType(ListingType.hotel).search, 'palwa');
    expect(query.filterCount, 1);
    expect(query.withoutFilters(), const ListingQuery(search: 'palwa'));
  });

  test('departure sorting goes when the type has no departures', () {
    const byDeparture = ListingQuery(sort: ListingSort.departure);

    expect(byDeparture.withType(ListingType.visa).sort, ListingSort.newest);
    expect(byDeparture.withType(ListingType.tour).sort, ListingSort.departure);
  });
}
