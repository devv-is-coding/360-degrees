import 'package:dgte_degrees/core/money/parse_amount.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Asks for all that can be returned on [booking], or part of it, and why. The agency decides.
class RefundForm extends ConsumerStatefulWidget {
  const RefundForm({
    required this.booking,
    required this.onSent,
    required this.onFailed,
    super.key,
  });

  final Booking booking;
  final VoidCallback onSent;

  /// Hears of a try that failed, which may have got through all the same.
  final VoidCallback onFailed;

  @override
  ConsumerState<RefundForm> createState() => _RefundFormState();
}

class _RefundFormState extends ConsumerState<RefundForm>
    with Submission, FormSubmission {
  final _amount = TextEditingController();
  final _reason = TextEditingController();
  bool _partly = false;

  @override
  Set<String> get fieldNames => {'reason', if (_partly) 'amount'};

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  int? get _minor =>
      parseAmount(_amount.text, widget.booking.refundable.currency);

  Future<void> _send() async {
    final sent = await submit(
      () => ref
          .read(bookingsRepositoryProvider)
          .askRefund(
            widget.booking.reference,
            reason: _reason.text.trim(),
            amountMinor: _partly ? _minor : null,
          ),
    );
    if (!mounted) return;
    if (sent) {
      widget.onSent();
    } else if (failure != null) {
      widget.onFailed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final most = widget.booking.refundable;
    return PopScope(
      canPop: !busy,
      child: FormPage(
        formKey: formKey,
        title: l10n.refundAsk,
        showNotice: true,
        children: [
          Text(l10n.refundNote, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          RadioGroup<bool>(
            groupValue: _partly,
            onChanged: (partly) => setState(() => _partly = partly ?? false),
            child: Column(
              children: [
                RadioListTile(
                  value: false,
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.refundAll(most.formatted)),
                ),
                RadioListTile(
                  value: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.refundPart),
                ),
              ],
            ),
          ),
          if (_partly) ...[
            const SizedBox(height: 8),
            AppTextField(
              form: this,
              name: 'amount',
              label: l10n.refundAmount,
              prefix:
                  '${NumberFormat.simpleCurrency(name: most.currency).currencySymbol} ',
              controller: _amount,
              maxLength: 16,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              check: (_) => switch (_minor) {
                final minor? when minor > 0 && minor <= most.amountMinor =>
                  null,
                _ => l10n.refundAmountRule(most.formatted),
              },
            ),
          ],
          const SizedBox(height: 16),
          AppTextField(
            form: this,
            name: 'reason',
            label: l10n.refundReason,
            controller: _reason,
            maxLength: 2000,
            maxLines: 6,
            capitalization: TextCapitalization.sentences,
            check: (text) =>
                text.trim().isEmpty ? l10n.refundReasonRequired : null,
          ),
          const SizedBox(height: 24),
          FormFailure(failure: failure),
          WriteActionGate(
            onPressed: _send,
            builder: (context, onPressed) => SubmitButton(
              label: l10n.refundSend,
              busy: busy,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}
