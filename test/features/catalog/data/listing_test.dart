import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/booking_question_type.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_profile.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

Map<String, Object?> _json(String name) =>
    fixture('catalog/$name.json')! as Map<String, Object?>;

void main() {
  test('a tour reads with its profile, options and itinerary', () {
    final tour = Listing.fromJson(_json('tour'));

    expect(tour.summary.slug, 'japan-discovery');
    expect(tour.description, startsWith('A 12-day loop'));
    final profile = tour.profile! as TourProfile;
    expect(profile.maxAdults, 4);
    expect(profile.maxKids, 2);
    expect(profile.baggageAllowanceKg, 20);
    expect(profile.meetingPoint, 'NAIA Terminal 3, Manila');
    expect(profile.inclusions, contains('Daily breakfast'));
    expect(profile.departsOn, CalendarDate.parse('2026-12-01'));
    expect(tour.options.map((o) => o.name), ['Solo', 'Couple', 'Family (5)']);
    expect(tour.options.first.availability, OptionAvailability.capacity);
    expect(tour.options.first.price.amountMinor, 49900);
    expect(tour.itinerary!.stops.map((s) => s.location), [
      'Tokyo',
      'Hokkaido',
      'Okinawa',
    ]);
    expect(tour.itinerary!.route, hasLength(3));
  });

  test('a hotel reads with its profile, rooms and reviews', () {
    final hotel = Listing.fromJson(_json('hotel'));

    final profile = hotel.profile! as HotelProfile;
    expect(profile.maxAdults, 2);
    expect(profile.amenities, contains('Wi-Fi'));
    expect(profile.checkInTime, '14:00:00');
    expect(profile.checkOutTime, '12:00:00');
    expect(hotel.options.first.availability, OptionAvailability.nightly);
    expect(hotel.options.first.minNights, 1);
    expect(hotel.options.first.maxNights, 30);
    expect(hotel.reviews.single.customerName, 'Martina Larry Kassulke');
    expect(hotel.itinerary, isNull);
  });

  test('a visa reads with its profile', () {
    final visa = Listing.fromJson(_json('visa'));

    final profile = visa.profile! as VisaProfile;
    expect(profile.processingDaysMin, 5);
    expect(profile.processingDaysMax, 10);
    expect(profile.validityDays, 90);
    expect(profile.requirements, contains('Proof of funds'));
    expect(visa.options.first.availability, OptionAvailability.unlimited);
  });

  test('every profile field may be null, and so may the profile', () {
    for (final name in ['tour', 'hotel', 'visa']) {
      final json = _json(name);
      final empty = {
        for (final key in (json['profile']! as Map<String, Object?>).keys)
          key: null,
      };

      final listing = Listing.fromJson({...json, 'profile': empty});
      expect(listing.profile, isNotNull, reason: name);
      switch (listing.profile!) {
        case TourProfile(:final inclusions):
          expect(inclusions, isEmpty);
        case HotelProfile(:final amenities):
          expect(amenities, isEmpty);
        case VisaProfile(:final requirements):
          expect(requirements, isEmpty);
      }
      expect(Listing.fromJson({...json, 'profile': null}).profile, isNull);
    }
  });

  test('a route outside the plan is null, with the stops still there', () {
    final json = _json('tour');
    final itinerary = json['itinerary']! as Map<String, Object?>;

    final tour = Listing.fromJson({
      ...json,
      'itinerary': {...itinerary, 'route': null},
    });

    expect(tour.itinerary!.route, isNull);
    expect(tour.itinerary!.stops, hasLength(3));
  });

  test('values the app does not know never break the listing', () {
    final json = _json('hotel');
    final option = (json['options']! as List<Object?>).first;

    final listing = Listing.fromJson({
      ...json,
      'type': 'cruise',
      'options': [
        {...option! as Map<String, Object?>, 'availability': 'by_moon'},
      ],
      'media': const [
        {
          'url': 'https://img.example.com/a.glb',
          'type': 'hologram',
          'description': null,
          'featured': false,
        },
      ],
      'booking_questions': const [
        {
          'id': 1,
          'label': 'Mood',
          'type': 'emoji',
          'required': false,
          'choices': null,
        },
      ],
    });

    expect(listing.summary.type, ListingType.unknown);
    expect(listing.profile, isNull);
    expect(listing.options.single.availability, OptionAvailability.unknown);
    expect(listing.media.single.type, MediaType.unknown);
    expect(listing.bookingQuestions.single.type, BookingQuestionType.unknown);
  });

  test('booking questions read with their choices', () {
    final listing = Listing.fromJson({
      ..._json('tour'),
      'booking_questions': const [
        {
          'id': 7,
          'label': 'Shirt size',
          'type': 'choice',
          'required': true,
          'choices': ['S', 'M'],
        },
        {
          'id': 8,
          'label': 'Passport number',
          'type': 'short_text',
          'required': false,
          'choices': null,
        },
      ],
    });

    final [size, passport] = listing.bookingQuestions;
    expect(size.type, BookingQuestionType.choice);
    expect(size.required, isTrue);
    expect(size.choices, ['S', 'M']);
    expect(passport.type, BookingQuestionType.shortText);
    expect(passport.choices, isEmpty);
  });
}
