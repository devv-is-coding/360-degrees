import 'package:dgte_degrees/features/account/data/auth_service_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// For a customer who signed in with Google and so has no password where a form asks for one:
/// has a link to set one sent to their [email], the same as for a forgotten password.
class SetPasswordLink extends ConsumerStatefulWidget {
  const SetPasswordLink({required this.email, super.key});

  final String email;

  @override
  ConsumerState<SetPasswordLink> createState() => _SetPasswordLinkState();
}

class _SetPasswordLinkState extends ConsumerState<SetPasswordLink>
    with Submission {
  Future<void> _send() async {
    late String answer;
    final sent = await run(() async {
      answer = await ref.read(authServiceProvider).forgotPassword(widget.email);
    });
    if (sent && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(answer)));
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 12),
      TextButton(
        onPressed: busy ? null : _send,
        child: Text(
          AppLocalizations.of(context).passwordSetLink,
          textAlign: TextAlign.center,
        ),
      ),
      FormFailure(failure: failure),
    ],
  );
}
