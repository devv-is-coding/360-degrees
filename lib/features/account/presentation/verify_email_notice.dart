import 'package:dgte_degrees/features/account/data/account_repository_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks a customer to confirm their [email], and can have the link sent again.
class VerifyEmailNotice extends ConsumerStatefulWidget {
  const VerifyEmailNotice({required this.email, super.key});

  final String email;

  @override
  ConsumerState<VerifyEmailNotice> createState() => _VerifyEmailNoticeState();
}

class _VerifyEmailNoticeState extends ConsumerState<VerifyEmailNotice>
    with Submission {
  Future<void> _resend() async {
    late String answer;
    final sent = await run(() async {
      answer = await ref.read(accountRepositoryProvider).resendVerification();
    });
    if (sent && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(answer)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.verifyTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(l10n.verifyBody(widget.email)),
            const SizedBox(height: 16),
            FormFailure(failure: failure),
            WriteActionGate(
              onPressed: _resend,
              builder: (context, onPressed) => OutlinedButton(
                onPressed: busy ? null : onPressed,
                child: Text(l10n.verifyResend),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
