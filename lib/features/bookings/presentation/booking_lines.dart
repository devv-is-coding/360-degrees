import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/amount_row.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_text.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// What was booked, option by option, and what it all comes to.
class BookingLines extends StatelessWidget {
  const BookingLines({required this.booking, super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final severalListings =
        booking.lines.map((line) => line.listingName).toSet().length > 1;
    // The banner above shows it already.
    final hasOneDate = bookingDates(booking, locale) != null;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final line in booking.lines) ...[
          if (severalListings)
            Text(line.listingName, style: theme.textTheme.bodyMedium),
          AmountRow(
            label: l10n.bookingLine(line.quantity, line.optionName),
            amount: line.lineTotal,
            style: theme.textTheme.titleMedium,
          ),
          if (!hasOneDate)
            if (bookingLineDates(line, locale) case final dates?)
              Text(switch (line.nights) {
                null => dates,
                final nights => l10n.listingStay(dates, nights),
              }, style: muted),
          if (bookingLineGuests(line, l10n) case final guests?)
            Text(guests, style: muted),
          const SizedBox(height: 12),
        ],
        const Divider(),
        const SizedBox(height: 12),
        AmountRow(
          label: l10n.bookTotal,
          amount: booking.total,
          style: theme.textTheme.titleMedium,
        ),
        if (booking.amountPaid.amountMinor > 0)
          AmountRow(label: l10n.bookingPaid, amount: booking.amountPaid),
        if (booking.amountRefunded.amountMinor > 0)
          AmountRow(
            label: l10n.bookingRefunded,
            amount: booking.amountRefunded,
          ),
      ],
    );
  }
}
