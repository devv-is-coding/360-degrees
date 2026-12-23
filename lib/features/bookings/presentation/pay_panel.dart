import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/hold_countdown.dart';
import 'package:dgte_degrees/features/bookings/presentation/pay_state.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// What is left to pay on a [booking], until when it is held, and the way to pay: Stripe's page
/// when the agency's plan has card payments, the agency itself otherwise.
class PayPanel extends ConsumerWidget {
  const PayPanel({
    required this.booking,
    required this.pay,
    required this.onPay,
    required this.onHoldOver,
    super.key,
  });

  final Booking booking;
  final PayState pay;
  final VoidCallback onPay;
  final VoidCallback onHoldOver;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final byCard = ref.watch(hasFeatureProvider(Feature.stripePayments));
    final expiresAt = booking.expiresAt;
    final news = switch (pay.step) {
      PayStep.checking => l10n.payChecking,
      PayStep.late => l10n.payNotYet,
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.bookingBalance, style: text.bodyLarge),
              LargeHeading(
                child: Text(
                  booking.balance.formatted,
                  style: text.displaySmall,
                ),
              ),
            ],
          ),
        ),
        if (booking.isHeld && expiresAt != null) ...[
          const SizedBox(height: 16),
          HoldCountdown(
            from: booking.createdAt,
            until: expiresAt,
            onOver: onHoldOver,
          ),
        ],
        const SizedBox(height: 20),
        if (byCard) ...[
          FormFailure(
            failure: pay.pageFailed ? pay : pay.failure,
            message: pay.pageFailed ? l10n.payPageFailed : null,
          ),
          if (news != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Semantics(
                liveRegion: true,
                child: Text(news, style: text.bodyLarge),
              ),
            ),
          WriteActionGate(
            onPressed: onPay,
            builder: (context, onPressed) => SubmitButton(
              label: l10n.payNow,
              busy: pay.step == PayStep.opening,
              onPressed: onPressed,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.payOnStripe,
            textAlign: TextAlign.center,
            style: text.bodyMedium,
          ),
        ] else
          Text(l10n.payAtAgency, style: text.bodyLarge),
      ],
    );
  }
}
