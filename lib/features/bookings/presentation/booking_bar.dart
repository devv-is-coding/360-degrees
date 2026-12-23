import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_attempts.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/bottom_action_bar.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:material_ui/material_ui.dart';

/// Below the booking form, always in view: what it comes to, why it was refused, and the button
/// that sends it.
class BookingBar extends StatelessWidget {
  const BookingBar({
    required this.total,
    required this.failure,
    required this.busy,
    required this.onSend,
    super.key,
  });

  /// Null until it can be worked out.
  final Money? total;
  final Object? failure;
  final bool busy;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final total = this.total;
    return BottomActionBar(
      above: FormFailure(
        failure: failure,
        // It may have been booked: the same key makes trying again safe.
        message: BookingAttempts.isUnsure(failure) ? l10n.bookUnsure : null,
      ),
      info: total == null
          ? null
          : MergeSemantics(
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                children: [
                  Text(l10n.bookTotal, style: text.titleLarge),
                  Text(
                    total.formatted,
                    style: text.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
      action: WriteActionGate(
        onPressed: onSend,
        builder: (context, onPressed) => SubmitButton(
          label: l10n.bookSend,
          busy: busy,
          onPressed: onPressed,
        ),
      ),
    );
  }
}
