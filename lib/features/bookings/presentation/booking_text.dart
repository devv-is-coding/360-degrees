import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';

/// What a booking is called: the listing booked, and how many others with it.
String bookingTitle(Booking booking, AppLocalizations l10n) {
  final names = {for (final line in booking.lines) line.listingName};
  return switch (names.length) {
    0 => l10n.bookingNumber(booking.reference),
    1 => names.single,
    final count => l10n.bookingMoreListings(names.first, count - 1),
  };
}

/// The one stay all of a booking is for, or null when it has none or its lines differ. A tour
/// has days of its own, and no nights.
Stay? bookingStay(Booking booking) {
  final stays = {
    for (final line in booking.lines)
      switch ((line.startsOn, line.endsOn)) {
        (final from?, final to?) when line.nights != null => Stay(from, to),
        _ => null,
      },
  };
  return stays.length == 1 ? stays.single : null;
}

/// The days all of a booking is for, or null when it has none or its lines differ.
String? bookingDates(Booking booking, String locale) {
  final dates = {
    for (final line in booking.lines) bookingLineDates(line, locale),
  };
  return dates.length == 1 ? dates.single : null;
}

/// The days of a line, or null for one without them.
String? bookingLineDates(BookingLine line, String locale) =>
    switch (line.startsOn) {
      null => null,
      final from => formatTripDates(from, line.endsOn, locale),
    };

/// Who a line is for, or null where it does not matter.
String? bookingLineGuests(BookingLine line, AppLocalizations l10n) {
  final adults = line.adults;
  final kids = line.kids ?? 0;
  if (adults == null || line.type == ListingType.visa) return null;
  return kids == 0
      ? l10n.bookingAdults(adults)
      : l10n.bookingAdultsAndKids(adults, kids);
}
