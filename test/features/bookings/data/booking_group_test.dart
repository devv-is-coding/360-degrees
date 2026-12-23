import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_group.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/booking_replies.dart';

void main() {
  final today = CalendarDate.parse('2026-12-18');

  BookingGroup of(Map<String, Object?> changes) =>
      BookingGroup.of(Booking.fromJson(booking(changes)), today);

  Map<String, Object?> stay(String from, String to) => {
    'status': 'approved',
    'lines': [
      {
        ...(booking()['lines']! as List<Object?>).single!
            as Map<String, Object?>,
        'starts_on': from,
        'ends_on': to,
      },
    ],
  };

  test('waiting or approved is upcoming, and so is an unknown status', () {
    for (final status in ['pending', 'approved', 'mystery']) {
      expect(of({'status': status}), BookingGroup.upcoming, reason: status);
    }
  });

  test('called off in any way is cancelled', () {
    for (final status in ['cancelled', 'rejected', 'expired']) {
      expect(of({'status': status}), BookingGroup.cancelled, reason: status);
    }
  });

  test('done, or a stay that ended, is past', () {
    for (final done in ['completed', 'no_show']) {
      expect(
        of({'status': 'approved', 'fulfilment_status': done}),
        BookingGroup.past,
        reason: done,
      );
    }
    expect(of(stay('2026-12-15', '2026-12-17')), BookingGroup.past);
    // They leave today.
    expect(of(stay('2026-12-15', '2026-12-18')), BookingGroup.upcoming);
  });
}
