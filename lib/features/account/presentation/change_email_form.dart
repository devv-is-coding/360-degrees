import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/features/account/presentation/set_password_link.dart';
import 'package:dgte_degrees/features/account/presentation/step_done.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/password_field.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Has a link sent to a new email. The change happens in Firebase once it is opened, and the
/// API follows (docs/API.md, *The account*); until then [current] stays.
class ChangeEmailForm extends ConsumerStatefulWidget {
  const ChangeEmailForm({required this.current, super.key});

  final String current;

  @override
  ConsumerState<ChangeEmailForm> createState() => _ChangeEmailFormState();
}

class _ChangeEmailFormState extends ConsumerState<ChangeEmailForm>
    with Submission, FormSubmission {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _sentTo;

  @override
  Set<String> get fieldNames => const {'email', 'password'};

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _send() => submit(() async {
    final newEmail = _email.text.trim();
    await ref
        .read(firebaseSessionProvider)
        .changeEmail(
          email: widget.current,
          password: _password.text,
          newEmail: newEmail,
        );
    _sentTo = newEmail;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sentTo = _sentTo;
    if (sentTo != null) {
      return StepDone(
        title: l10n.checkInbox,
        message: l10n.emailChangeSent(sentTo, widget.current),
        actionLabel: l10n.done,
        onAction: () => context.go(AppRoute.account.path),
      );
    }
    final onSend = ref.watch(agencyReadOnlyProvider) ? null : _send;
    return FormPage(
      formKey: formKey,
      title: l10n.accountEmail,
      children: [
        Text(l10n.emailChangeIntro(widget.current)),
        const SizedBox(height: 24),
        AppTextField(
          form: this,
          name: 'email',
          label: l10n.fieldNewEmail,
          controller: _email,
          check: (text) => checkEmail(text, l10n),
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
        ),
        const SizedBox(height: 16),
        PasswordField(
          form: this,
          name: 'password',
          label: l10n.fieldPassword,
          controller: _password,
          check: (text) => text.isEmpty ? l10n.passwordRequired : null,
          autofillHint: AutofillHints.password,
          onSubmitted: onSend,
        ),
        const SizedBox(height: 24),
        FormFailure(failure: failure),
        SubmitButton(label: l10n.sendLink, busy: busy, onPressed: onSend),
        SetPasswordLink(email: widget.current),
      ],
    );
  }
}
