import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment_status.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/data/fulfilment_status.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/status_chip.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:material_ui/material_ui.dart';

/// Where a [booking] stands: how far it has come, and how far it is paid while that matters. A
/// status the app does not know is left out.
class BookingStanding extends StatelessWidget {
  const BookingStanding({required this.booking, super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        if (_stage(l10n) case (final label, final tone))
          StatusChip(label, tone: tone),
        if (booking.isOpen || booking.amountPaid.amountMinor > 0)
          if (_payment(l10n) case (final label, final tone))
            StatusChip(label, tone: tone),
      ],
    );
  }

  (String, StatusTone)? _stage(AppLocalizations l10n) =>
      switch (booking.status) {
        BookingStatus.pending => (l10n.bookingPending, StatusTone.warning),
        BookingStatus.approved => switch (booking.fulfilmentStatus) {
          FulfilmentStatus.checkedIn => (
            l10n.bookingCheckedIn,
            StatusTone.positive,
          ),
          FulfilmentStatus.completed => (
            l10n.bookingCompleted,
            StatusTone.neutral,
          ),
          FulfilmentStatus.noShow => (l10n.bookingNoShow, StatusTone.negative),
          FulfilmentStatus.notStarted || FulfilmentStatus.unknown => (
            l10n.bookingApproved,
            StatusTone.positive,
          ),
        },
        BookingStatus.rejected => (l10n.bookingRejected, StatusTone.negative),
        BookingStatus.cancelled => (l10n.bookingCancelled, StatusTone.neutral),
        BookingStatus.expired => (l10n.bookingExpired, StatusTone.negative),
        BookingStatus.unknown => null,
      };

  (String, StatusTone)? _payment(AppLocalizations l10n) =>
      switch (booking.paymentStatus) {
        BookingPaymentStatus.unpaid => (l10n.bookingUnpaid, StatusTone.warning),
        BookingPaymentStatus.partiallyPaid => (
          l10n.bookingPartlyPaid,
          StatusTone.warning,
        ),
        BookingPaymentStatus.paid => (l10n.bookingPaid, StatusTone.positive),
        BookingPaymentStatus.refunded => (
          l10n.bookingRefunded,
          StatusTone.neutral,
        ),
        BookingPaymentStatus.partiallyRefunded => (
          l10n.bookingPartlyRefunded,
          StatusTone.neutral,
        ),
        BookingPaymentStatus.unknown => null,
      };
}
