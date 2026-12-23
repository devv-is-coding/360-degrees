import 'package:dgte_degrees/features/bookings/data/booking_refund.dart';
import 'package:dgte_degrees/features/bookings/data/refund_status.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/status_chip.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:material_ui/material_ui.dart';

/// The money asked back on a booking, and what the agency decided.
class BookingRefunds extends StatelessWidget {
  const BookingRefunds({required this.refunds, super.key});

  final List<BookingRefund> refunds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return ListingSection(
      title: l10n.refundsTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, refund) in refunds.indexed) ...[
            if (i > 0) const Divider(height: 24),
            Wrap(
              spacing: 16,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(refund.amount.formatted, style: text.titleMedium),
                if (_status(refund.status, l10n) case (final label, final tone))
                  StatusChip(label, tone: tone),
              ],
            ),
            if (refund.reason case final reason? when reason.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(reason),
            ],
            if (refund.decisionReason case final reason?
                when reason.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(l10n.refundDecision(reason)),
            ],
            if (refund.status == RefundStatus.failed) ...[
              const SizedBox(height: 4),
              Text(l10n.refundFailedNote),
            ],
          ],
        ],
      ),
    );
  }

  static (String, StatusTone)? _status(
    RefundStatus status,
    AppLocalizations l10n,
  ) => switch (status) {
    RefundStatus.requested => (l10n.refundRequested, StatusTone.warning),
    RefundStatus.approved => (l10n.refundApproved, StatusTone.positive),
    RefundStatus.rejected => (l10n.refundRejected, StatusTone.negative),
    RefundStatus.processed => (l10n.refundProcessed, StatusTone.positive),
    RefundStatus.failed => (l10n.refundFailed, StatusTone.warning),
    RefundStatus.unknown => null,
  };
}
