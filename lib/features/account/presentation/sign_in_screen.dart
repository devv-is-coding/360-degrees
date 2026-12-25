import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/features/account/data/google_sign_in_available_provider.dart';
import 'package:dgte_degrees/features/account/data/transfer_controller.dart';
import 'package:dgte_degrees/features/account/data/transfer_proof.dart';
import 'package:dgte_degrees/features/account/presentation/account_entry.dart';
import 'package:dgte_degrees/features/account/presentation/google_button.dart';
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
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Signing in, by email or with Google. Once it works the router moves on, to [from] when the
/// customer came from a screen that needs it. An account with another agency can ask to move.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({this.from, super.key});

  final String? from;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen>
    with Submission, FormSubmission, AccountEntry {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  String? get returnTo => widget.from;

  @override
  Set<String> get fieldNames => const {'email', 'password'};

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final email = _email.text.trim();
    final password = _password.text;
    dropProof();
    final signedIn = await submit(
      () => orOfferMove(
        auth.signIn(email: email, password: password),
        EmailProof(email: email, password: password),
      ),
    );
    // Lets the phone offer to keep the password.
    if (signedIn) TextInput.finishAutofillContext();
  }

  /// To the sign-up form, which starts afresh.
  void _signUp() {
    dropProof();
    clearFailure();
    open(AppRoute.signUpPath);
  }

  /// Back to where the customer was, unless that screen needs them signed in.
  void _close() {
    final from = widget.from;
    final canReturn =
        from != null &&
        isOwnScreen(from) &&
        !AppRoute.forPath(from)!.requiresSignIn;
    context.go(canReturn ? from : AppRoute.root.path);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final transfer = ref.watch(transferControllerProvider);
    final onAskToMove = this.onAskToMove;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: FormPage(
        formKey: formKey,
        leading: CloseButton(onPressed: _close),
        showNotice: true,
        children: [
          ScreenHeading(l10n.signInHeading),
          const SizedBox(height: 24),
          if (transfer.value != null || transfer.hasError) ...[
            OutlinedButton.icon(
              onPressed: () => open(AppRoute.movePath),
              icon: const Icon(Icons.swap_horiz),
              label: Text(l10n.moveCard),
            ),
            const SizedBox(height: 24),
          ],
          AppTextField(
            form: this,
            name: 'email',
            label: l10n.fieldEmail,
            controller: _email,
            check: (text) => checkEmail(text, l10n),
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.username, AutofillHints.email],
          ),
          const SizedBox(height: 16),
          PasswordField(
            form: this,
            name: 'password',
            label: l10n.fieldPassword,
            controller: _password,
            check: (text) => text.isEmpty ? l10n.passwordRequired : null,
            autofillHint: AutofillHints.password,
            onSubmitted: _signIn,
          ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () =>
                  open(AppRoute.forgotPasswordPath, extra: _email.text.trim()),
              child: Text(l10n.signInForgot),
            ),
          ),
          const SizedBox(height: 12),
          FormFailure(
            failure: failure,
            actionLabel: onAskToMove == null ? null : l10n.moveAsk,
            onAction: onAskToMove,
          ),
          SubmitButton(
            label: l10n.signInAction,
            busy: busy,
            onPressed: _signIn,
          ),
          if (ref.watch(googleSignInAvailableProvider)) ...[
            const OrDivider(),
            GoogleButton(onPressed: busy ? null : enterWithGoogle),
          ],
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l10n.signInNew),
              TextButton(onPressed: _signUp, child: Text(l10n.signUpLink)),
            ],
          ),
        ],
      ),
    );
  }
}
