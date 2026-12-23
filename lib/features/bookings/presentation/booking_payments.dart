import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment.dart';
import 'package:dgte_degrees/features/bookings/data/payment_method.dart';
import 'package:dgte_degrees/features/bookings/data/payment_state.dart';
import 'package:dgte_degrees/features/bookings/presentation/amount_row.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/status_chip.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The [payments] on a booking; nothing while there are none. When they do not load, only this
/// part says so.
class BookingPayments extends StatelessWidget {
  const BookingPayments({
    required this.payments,
    required this.onRetry,
    super.key,
  });

  final AsyncValue<List<BookingPayment>> payments;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loaded = payments.value;
    if (loaded == null && payments.hasError && !payments.isLoading) {
      return ListingSection(
        title: l10n.paymentsTitle,
        child: Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.paymentsFailed),
            TextButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      );
    }
    if (loaded == null || loaded.isEmpty) return const SizedBox.shrink();
    final locale = Localizations.localeOf(context).toString();
    return ListingSection(
      title: l10n.paymentsTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, payment) in loaded.indexed) ...[
            if (i > 0) const Divider(height: 24),
            AmountRow(
              label: _method(payment.method, l10n),
              amount: payment.amount,
            ),
            if (payment.paidAt case final paidAt?)
              Text(formatMoment(paidAt, locale)),
            if (_state(payment.status, l10n) case (final label, final tone))
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: StatusChip(label, tone: tone),
              ),
          ],
        ],
      ),
    );
  }

  static String _method(PaymentMethod method, AppLocalizations l10n) =>
      switch (method) {
        PaymentMethod.cash => l10n.paymentCash,
        PaymentMethod.creditCard => l10n.paymentCard,
        PaymentMethod.stripe => l10n.paymentOnline,
        PaymentMethod.bankTransfer => l10n.paymentTransfer,
        PaymentMethod.unknown => l10n.paymentOther,
      };

  /// Only what is not simply paid.
  static (String, StatusTone)? _state(
    PaymentState status,
    AppLocalizations l10n,
  ) => switch (status) {
    PaymentState.pending => (l10n.paymentPending, StatusTone.warning),
    PaymentState.failed => (l10n.paymentFailed, StatusTone.negative),
    PaymentState.refunded => (l10n.bookingRefunded, StatusTone.neutral),
    PaymentState.partiallyRefunded => (
      l10n.bookingPartlyRefunded,
      StatusTone.neutral,
    ),
    PaymentState.succeeded || PaymentState.unknown => null,
  };
}
