import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_attempts.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks before cancelling [booking], says what happens to money already paid, and stays open to
/// say why when it fails. Gives the cancelled booking; [onFailed] hears of a try that failed,
/// which may have got through all the same.
class CancelBookingDialog extends ConsumerStatefulWidget {
  const CancelBookingDialog({
    required this.booking,
    required this.onFailed,
    super.key,
  });

  final Booking booking;
  final VoidCallback onFailed;

  @override
  ConsumerState<CancelBookingDialog> createState() =>
      _CancelBookingDialogState();
}

class _CancelBookingDialogState extends ConsumerState<CancelBookingDialog>
    with Submission, FormSubmission {
  final _reason = TextEditingController();

  @override
  Set<String> get fieldNames => const {'reason'};

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _cancel() async {
    Booking? cancelled;
    await submit(
      () async => cancelled = await ref
          .read(bookingsRepositoryProvider)
          .cancel(widget.booking.reference, reason: _reason.text.trim()),
    );
    if (!mounted) return;
    if (cancelled == null) {
      if (failure != null) widget.onFailed();
      return;
    }
    ref.read(bookingAttemptsProvider.notifier).forgetAll();
    Navigator.of(context).pop(cancelled);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final booking = widget.booking;
    final paid = booking.amountPaid - booking.amountRefunded;
    return PopScope(
      canPop: !busy,
      child: AlertDialog(
        scrollable: true,
        title: Text(l10n.cancelTitle),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.cancelBody),
              if (paid.amountMinor > 0) ...[
                const SizedBox(height: 12),
                Text(
                  booking.balance.amountMinor == 0
                      ? l10n.cancelPaid(paid.formatted)
                      : l10n.cancelPartlyPaid(paid.formatted),
                ),
              ],
              const SizedBox(height: 16),
              AppTextField(
                form: this,
                name: 'reason',
                label: l10n.cancelReason,
                controller: _reason,
                maxLength: 500,
                capitalization: TextCapitalization.sentences,
                action: TextInputAction.done,
              ),
              if (failure != null) const SizedBox(height: 16),
              FormFailure(failure: failure),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: busy ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.cancelKeep),
          ),
          SubmitButton(
            label: l10n.cancelBooking,
            busy: busy,
            onPressed: _cancel,
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
          ),
        ],
      ),
    );
  }
}
