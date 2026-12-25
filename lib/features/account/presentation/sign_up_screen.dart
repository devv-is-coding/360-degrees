import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/account/data/google_sign_in_available_provider.dart';
import 'package:dgte_degrees/features/account/presentation/account_entry.dart';
import 'package:dgte_degrees/features/account/presentation/google_button.dart';
import 'package:dgte_degrees/features/account/presentation/name_controllers.dart';
import 'package:dgte_degrees/features/account/presentation/name_fields.dart';
import 'package:dgte_degrees/features/account/presentation/or_divider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/password_field.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/screen_heading.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Making an account, by email or with Google, which also signs in to it; the router then moves
/// on, to [from] when the customer came from a screen that needs it.
class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({this.from, super.key});

  final String? from;

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen>
    with Submission, FormSubmission, AccountEntry {
  final _names = NameControllers();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  String? get returnTo => widget.from;

  @override
  Set<String> get fieldNames => const {
    ...NameFields.names,
    'email',
    'password',
  };

  @override
  void dispose() {
    _names.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    dropProof();
    final signedUp = await submit(
      () => auth.register(
        firstName: _names.first.text.trim(),
        middleName: _names.middle.text.trim(),
        lastName: _names.last.text.trim(),
        contactNumber: _names.contactNumber.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
      ),
    );
    // Lets the phone offer to keep the password.
    if (signedUp) TextInput.finishAutofillContext();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A paused agency takes no new account, by Google either.
    final isClosed = ref.watch(agencyReadOnlyProvider);
    final onSend = isClosed ? null : _signUp;
    final onAskToMove = this.onAskToMove;
    return FormPage(
      formKey: formKey,
      showNotice: true,
      children: [
        ScreenHeading(l10n.signUpHeading),
        const SizedBox(height: 24),
        // First, so nobody fills in the form for nothing.
        if (ref.watch(googleSignInAvailableProvider)) ...[
          FormFailure(
            failure: triedGoogle ? failure : null,
            actionLabel: onAskToMove == null ? null : l10n.moveAsk,
            onAction: onAskToMove,
          ),
          GoogleButton(onPressed: busy || isClosed ? null : enterWithGoogle),
          const OrDivider(),
        ],
        NameFields(form: this, controllers: _names),
        const SizedBox(height: 16),
        AppTextField(
          form: this,
          name: 'email',
          label: l10n.fieldEmail,
          controller: _email,
          check: (text) => checkEmail(text, l10n),
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.newUsername, AutofillHints.email],
        ),
        const SizedBox(height: 16),
        PasswordField(
          form: this,
          name: 'password',
          label: l10n.fieldPassword,
          controller: _password,
          check: (text) => checkNewPassword(text, l10n),
          helper: l10n.passwordRule,
          autofillHint: AutofillHints.newPassword,
          onSubmitted: onSend,
        ),
        const SizedBox(height: 24),
        FormFailure(failure: triedGoogle ? null : failure),
        SubmitButton(label: l10n.signUpAction, busy: busy, onPressed: onSend),
      ],
    );
  }
}
