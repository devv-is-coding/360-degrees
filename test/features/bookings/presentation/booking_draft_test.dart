import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_draft.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

Listing _listing(String name, [Map<String, Object?> changes = const {}]) =>
    Listing.fromJson({
      ...fixture('catalog/$name.json')! as Map<String, Object?>,
      ...changes,
    });

void main() {
  final stay = Stay(
    CalendarDate.parse('2027-01-10'),
    CalendarDate.parse('2027-01-13'),
  );

  List<Map<String, Object?>> lines(
    BookingDraft draft,
    Listing listing, [
    Stay? stay,
  ]) => [for (final line in draft.toLines(listing, stay)) line.toJson()];

  test('books only what was chosen, in the order of the listing', () {
    final tour = _listing('tour');
    final draft = const BookingDraft()
        .withQuantity(3, 1)
        .withQuantity(2, 4)
        .withQuantity(2, 0)
        .withQuantity(1, 2);

    expect(lines(draft, tour), [
      {'option_id': 1, 'quantity': 2, 'adults': 2, 'kids': 0},
      {'option_id': 3, 'quantity': 1, 'adults': 1, 'kids': 0},
    ]);
  });

  test('sends the nights of a stay, and never those of a tour', () {
    final hotel = _listing('hotel');
    final room = hotel.options.first.id;
    expect(lines(const BookingDraft().withQuantity(room, 1), hotel, stay), [
      {
        'option_id': room,
        'quantity': 1,
        'starts_on': '2027-01-10',
        'ends_on': '2027-01-13',
        'adults': 1,
        'kids': 0,
      },
    ]);
    expect(
      lines(
        const BookingDraft().withQuantity(1, 1),
        _listing('tour'),
        stay,
      ).single,
      isNot(contains('starts_on')),
    );
  });

  test('a package on a hotel sends the day picked for it, and only that', () {
    final hotel = _listing('hotel', {
      'options': [
        {
          'id': 9,
          'name': 'New Year package',
          'description': null,
          'availability': 'capacity',
          'price': {
            'amount_minor': 500000,
            'currency': 'PHP',
            'formatted': '₱5,000.00',
          },
          'min_nights': null,
          'max_nights': null,
        },
      ],
    });
    expect(BookingDraft.needsDay(hotel, hotel.options.single), isTrue);
    final tour = _listing('tour');
    expect(BookingDraft.needsDay(tour, tour.options.first), isFalse);
    final room = _listing('hotel');
    expect(BookingDraft.needsDay(room, room.options.first), isFalse);

    final draft = const BookingDraft()
        .withQuantity(9, 2)
        .withDay(9, CalendarDate.parse('2026-12-31'));
    expect(draft.day(9), CalendarDate.parse('2026-12-31'));
    final line = lines(draft, hotel, stay).single;
    expect(line['starts_on'], '2026-12-31');
    expect(line, isNot(contains('ends_on')));
  });

  test('a visa has no guests', () {
    final visa = _listing('visa');
    final id = visa.options.first.id;
    expect(lines(const BookingDraft().withQuantity(id, 2), visa), [
      {'option_id': id, 'quantity': 2},
    ]);
  });

  test('adults follow the quantity until changed, within the limit', () {
    final tour = _listing('tour');
    var draft = const BookingDraft().withQuantity(1, 3);
    expect(draft.adults(tour, 1), 3);

    draft = draft.withAdults(1, 12).withKids(1, 6);
    expect(draft.adults(tour, 1), 12);
    expect(draft.kids(tour, 1), 6);

    // Four adults and two kids for each one booked.
    draft = draft.withQuantity(1, 1);
    expect(draft.adults(tour, 1), 4);
    expect(draft.kids(tour, 1), 2);
  });

  test('guests never pass what the API takes', () {
    final hotel = _listing('hotel');
    final room = hotel.options.first.id;
    final draft = const BookingDraft()
        .withQuantity(room, 50)
        .withAdults(room, 100)
        .withKids(room, 100);
    expect(draft.adults(hotel, room), 50);
    expect(draft.kids(hotel, room), 50);
  });

  test('sends the answers given, without the empty ones', () {
    final visa = _listing('visa');
    final id = visa.options.first.id;
    final draft = const BookingDraft()
        .withQuantity(id, 1)
        .withAnswer(id, 7, ' P123 ')
        .withAnswer(id, 8, '  ');
    expect(lines(draft, visa).single['answers'], {'7': 'P123'});
  });

  test('adds up each option, and nights only once they are picked', () {
    final tour = _listing('tour');
    final draft = const BookingDraft().withQuantity(1, 2).withQuantity(3, 1);
    expect(draft.total(tour, null)?.formatted, '₱1,997.00');
    expect(const BookingDraft().total(tour, null), isNull);

    final hotel = _listing('hotel');
    final room = hotel.options.first;
    final rooms = const BookingDraft().withQuantity(room.id, 2);
    expect(rooms.total(hotel, null), isNull);
    expect(rooms.total(hotel, stay), room.price * 6);
  });
}
