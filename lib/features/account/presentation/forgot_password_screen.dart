import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/features/account/data/auth_service_provider.dart';
import 'package:dgte_degrees/features/account/presentation/step_done.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Asking for a link to choose a new password. The API answers the same whether or not the
/// email has an account, and its words are what shows. [email] is what was typed at sign-in.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({this.email, this.from, super.key});

  final String? email;
  final String? from;

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen>
    with Submission, FormSubmission {
  late final _email = TextEditingController(text: widget.email);
  String? _answer;

  @override
  Set<String> get fieldNames => const {'email'};

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _send() => submit(() async {
    _answer = await ref
        .read(authServiceProvider)
        .forgotPassword(_email.text.trim());
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final answer = _answer;
    if (answer != null) {
      return StepDone(
        title: l10n.checkInbox,
        message: answer,
        actionLabel: l10n.backToSignIn,
        onAction: () =>
            context.go(AppRoute.withReturn(AppRoute.signIn.path, widget.from)),
      );
    }
    return FormPage(
      formKey: formKey,
      title: l10n.forgotTitle,
      children: [
        Text(l10n.forgotIntro),
        const SizedBox(height: 24),
        AppTextField(
          form: this,
          name: 'email',
          label: l10n.fieldEmail,
          controller: _email,
          check: (text) => checkEmail(text, l10n),
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          action: TextInputAction.send,
          onSubmitted: _send,
        ),
        const SizedBox(height: 24),
        FormFailure(failure: failure),
        SubmitButton(label: l10n.sendLink, busy: busy, onPressed: _send),
      ],
    );
  }
}
