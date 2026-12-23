import 'dart:math' as math;

import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line_request.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/listing_option.dart';
import 'package:dgte_degrees/features/catalog/data/listing_profile.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter/foundation.dart';

/// What the customer has filled in on the booking form of one listing, by option id. An option
/// taken off keeps the rest of its answers, in case it comes back.
@immutable
class BookingDraft {
  const BookingDraft({
    this._quantities = const {},
    this._adults = const {},
    this._kids = const {},
    this._answers = const {},
  });

  final Map<int, int> _quantities;
  final Map<int, int> _adults;
  final Map<int, int> _kids;

  /// By option id and question id.
  final Map<(int, int), String> _answers;

  /// Whether the guests of [option] are asked for: a visa has none.
  static bool hasGuests(ListingOption option) => switch (option.availability) {
    OptionAvailability.capacity || OptionAvailability.nightly => true,
    OptionAvailability.unlimited || OptionAvailability.unknown => false,
  };

  int quantity(int optionId) => _quantities[optionId] ?? 0;

  /// The adults of an option: as many as are booked until the customer says otherwise.
  int adults(Listing listing, int optionId) =>
      (_adults[optionId] ?? quantity(optionId)).clamp(
        1,
        maxAdults(listing, optionId),
      );

  int kids(Listing listing, int optionId) =>
      math.min(_kids[optionId] ?? 0, maxKids(listing, optionId));

  /// The most adults an option takes: the listing's limit for each one booked.
  int maxAdults(Listing listing, int optionId) =>
      _limit(switch (listing.profile) {
        TourProfile(:final maxAdults) => maxAdults,
        HotelProfile(:final maxAdults) => maxAdults,
        VisaProfile() || null => null,
      }, optionId);

  int maxKids(Listing listing, int optionId) =>
      _limit(switch (listing.profile) {
        TourProfile(:final maxKids) => maxKids,
        HotelProfile() || VisaProfile() || null => null,
      }, optionId);

  int _limit(int? each, int optionId) => each == null
      ? BookingLineRequest.maxGuests
      : math.min(
          each * math.max(1, quantity(optionId)),
          BookingLineRequest.maxGuests,
        );

  String? answer(int optionId, int questionId) =>
      _answers[(optionId, questionId)];

  BookingDraft withQuantity(int optionId, int quantity) =>
      _copy(quantities: {..._quantities, optionId: quantity});

  BookingDraft withAdults(int optionId, int adults) =>
      _copy(adults: {..._adults, optionId: adults});

  BookingDraft withKids(int optionId, int kids) =>
      _copy(kids: {..._kids, optionId: kids});

  BookingDraft withAnswer(int optionId, int questionId, String answer) =>
      _copy(answers: {..._answers, (optionId, questionId): answer});

  /// The options of [listing] to book, in its order.
  List<ListingOption> chosen(Listing listing) => [
    for (final option in listing.options)
      if (quantity(option.id) > 0) option,
  ];

  /// The booking as the API takes it. Only an option booked by the night gets the days of the
  /// [stay].
  List<BookingLineRequest> toLines(Listing listing, Stay? stay) => [
    for (final option in chosen(listing))
      BookingLineRequest(
        optionId: option.id,
        quantity: quantity(option.id),
        startsOn: _nightly(option) ? stay?.from : null,
        endsOn: _nightly(option) ? stay?.to : null,
        adults: hasGuests(option) ? adults(listing, option.id) : null,
        kids: hasGuests(option) ? kids(listing, option.id) : null,
        answers: {
          for (final MapEntry(key: (id, question), :value) in _answers.entries)
            if (id == option.id && value.trim().isNotEmpty)
              question: value.trim(),
        },
      ),
  ];

  /// What it comes to; null with nothing chosen, or while the nights are not picked.
  Money? total(Listing listing, Stay? stay) {
    final options = chosen(listing);
    if (options.isEmpty || (stay == null && options.any(_nightly))) return null;
    return [
      for (final option in options)
        option.price *
            quantity(option.id) *
            (_nightly(option) ? stay!.nights : 1),
    ].reduce((sum, price) => sum + price);
  }

  static bool _nightly(ListingOption option) =>
      option.availability == OptionAvailability.nightly;

  BookingDraft _copy({
    Map<int, int>? quantities,
    Map<int, int>? adults,
    Map<int, int>? kids,
    Map<(int, int), String>? answers,
  }) => BookingDraft(
    quantities: quantities ?? _quantities,
    adults: adults ?? _adults,
    kids: kids ?? _kids,
    answers: answers ?? _answers,
  );
}
