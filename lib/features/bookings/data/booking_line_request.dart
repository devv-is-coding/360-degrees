import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:flutter/foundation.dart';

/// One option to book (docs/API.md, `POST bookings`, `lines`). A stay sends both days, a package
/// that is not on a tour [startsOn] alone, and anything else neither: the API refuses them. [answers] go by question id.
@immutable
class BookingLineRequest {
  const BookingLineRequest({
    required this.optionId,
    required this.quantity,
    this.startsOn,
    this.endsOn,
    this.adults,
    this.kids,
    this.answers = const {},
  });

  /// The most lines one booking takes, and the most of one option.
  static const int maxLines = 10;
  static const int maxQuantity = 50;

  /// The most adults, and the most kids, on one line.
  static const int maxGuests = 50;

  final int optionId;
  final int quantity;
  final CalendarDate? startsOn;
  final CalendarDate? endsOn;
  final int? adults;
  final int? kids;
  final Map<int, String> answers;

  Map<String, Object?> toJson() => {
    'option_id': optionId,
    'quantity': quantity,
    'starts_on': ?startsOn?.toJson(),
    'ends_on': ?endsOn?.toJson(),
    'adults': ?adults,
    'kids': ?kids,
    if (answers.isNotEmpty)
      'answers': {
        for (final MapEntry(:key, :value) in answers.entries) '$key': value,
      },
  };
}
