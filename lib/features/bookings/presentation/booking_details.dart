import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/presentation/booked_listings.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_banner.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_help.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_lines.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_payments.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_refunds.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_standing.dart';
import 'package:dgte_degrees/features/bookings/presentation/cancel_booking_dialog.dart';
import 'package:dgte_degrees/features/bookings/presentation/check_in_buttons.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_panel.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_state.dart';
import 'package:dgte_degrees/features/bookings/presentation/review_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/feature_gate.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Everything about one [booking], what is owed first, and what can still be done with it.
class BookingDetails extends ConsumerWidget {
  const BookingDetails({
    required this.booking,
    required this.payments,
    required this.pay,
    required this.onPay,
    required this.onReload,
    required this.onCancelled,
    required this.onReloadPayments,
    super.key,
  });

  final Booking booking;
  final AsyncValue<List<BookingPayment>> payments;
  final PayState pay;
  final VoidCallback onPay;
  final VoidCallback onReload;

  /// Gets the booking as it is once cancelled.
  final ValueChanged<Booking> onCancelled;
  final VoidCallback onReloadPayments;

  Future<void> _cancel(BuildContext context) async {
    var hasFailed = false;
    final cancelled = await showDialog<Booking>(
      context: context,
      builder: (_) => CancelBookingDialog(
        booking: booking,
        onFailed: () => hasFailed = true,
      ),
    );
    if (!context.mounted) return;
    if (cancelled == null) {
      if (hasFailed) onReload();
      return;
    }
    onCancelled(cancelled);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).cancelDone)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final note = _note(l10n);
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BookingBanner(booking: booking),
                const SizedBox(height: 16),
                BookingStanding(booking: booking),
                if (note != null) ...[
                  const SizedBox(height: 12),
                  Text(note, style: text.bodyLarge),
                ],
                if (booking.canPay) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: PayPanel(
                        booking: booking,
                        pay: pay,
                        onPay: onPay,
                        onHoldOver: onReload,
                      ),
                    ),
                  ),
                ],
                if (CheckInButtons.isNeeded(ref, booking)) ...[
                  const SizedBox(height: 16),
                  CheckInButtons(booking: booking),
                ],
                ListingSection(
                  title: l10n.bookingWhat,
                  child: BookingLines(booking: booking),
                ),
                BookedListings(booking: booking),
                BookingPayments(payments: payments, onRetry: onReloadPayments),
                if (booking.refunds.isNotEmpty)
                  BookingRefunds(refunds: booking.refunds),
                const SizedBox(height: 32),
                if (ReviewButton.isNeeded(ref, booking))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ReviewButton(booking: booking),
                  ),
                if (booking.canAskRefund)
                  FeatureGate(
                    feature: Feature.bookings,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: WriteActionGate(
                        onPressed: () =>
                            context.go(AppRoute.refundPath(booking.reference)),
                        builder: (context, onPressed) => OutlinedButton(
                          onPressed: onPressed,
                          child: Text(l10n.refundAsk),
                        ),
                      ),
                    ),
                  ),
                if (booking.canCancel)
                  WriteActionGate(
                    onPressed: () => _cancel(context),
                    builder: (context, onPressed) => TextButton(
                      onPressed: onPressed,
                      style: TextButton.styleFrom(
                        foregroundColor: theme.colorScheme.error,
                      ),
                      child: Text(l10n.cancelBooking),
                    ),
                  ),
                const SizedBox(height: 16),
                const BookingHelp(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        const SliverSafeArea(top: false, sliver: SliverToBoxAdapter()),
      ],
    );
  }

  String? _note(AppLocalizations l10n) => switch (booking.status) {
    BookingStatus.rejected => switch (booking.rejectionReason) {
      final reason? when reason.isNotEmpty => l10n.bookingRejectedWhy(reason),
      _ => l10n.bookingRejectedNote,
    },
    BookingStatus.expired => l10n.bookingExpiredNote,
    BookingStatus.pending ||
    BookingStatus.approved ||
    BookingStatus.cancelled ||
    BookingStatus.unknown => null,
  };
}
