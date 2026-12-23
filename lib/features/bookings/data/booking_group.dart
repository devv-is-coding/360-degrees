import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/data/fulfilment_status.dart';

/// Where a booking belongs in the customer's list.
enum BookingGroup {
  /// Waiting for the agency, or still to come.
  upcoming,

  /// Over.
  past,

  /// Called off by the customer, the agency, or the hold running out.
  cancelled;

  /// The group of [booking] on the day [today]. One with a status the app does not know counts
  /// as upcoming, where it is seen first.
  static BookingGroup of(Booking booking, CalendarDate today) {
    switch (booking.status) {
      case BookingStatus.cancelled ||
          BookingStatus.rejected ||
          BookingStatus.expired:
        return cancelled;
      case BookingStatus.pending ||
          BookingStatus.approved ||
          BookingStatus.unknown:
        break;
    }
    switch (booking.fulfilmentStatus) {
      case FulfilmentStatus.completed || FulfilmentStatus.noShow:
        return past;
      case FulfilmentStatus.notStarted ||
          FulfilmentStatus.checkedIn ||
          FulfilmentStatus.unknown:
        break;
    }
    final lines = booking.lines;
    final isOver =
        lines.isNotEmpty &&
        lines.every((line) => line.endsOn?.isBefore(today) ?? false);
    return isOver ? past : upcoming;
  }
}
