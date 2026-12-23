import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/data/account_provider.dart';
import 'package:dgte_degrees/features/account/presentation/set_password_link.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/password_field.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Changing the password, given the current one.
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen>
    with Submission, FormSubmission {
  final _current = TextEditingController();
  final _password = TextEditingController();

  @override
  Set<String> get fieldNames => const {'current_password', 'password'};

  @override
  void dispose() {
    _current.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _change() async {
    final messenger = ScaffoldMessenger.of(context);
    final changed = AppLocalizations.of(context).passwordChanged;
    final worked = await submit(
      () => ref
          .read(accountControllerProvider.notifier)
          .changePassword(current: _current.text, password: _password.text),
    );
    if (!worked || !mounted) return;
    TextInput.finishAutofillContext();
    context.go(AppRoute.account.path);
    messenger.showSnackBar(SnackBar(content: Text(changed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final email = ref.watch(accountProvider).value?.email;
    final onSend = ref.watch(agencyReadOnlyProvider) ? null : _change;
    return FormPage(
      formKey: formKey,
      title: l10n.accountPassword,
      children: [
        PasswordField(
          form: this,
          name: 'current_password',
          label: l10n.fieldCurrentPassword,
          controller: _current,
          check: (text) => text.isEmpty ? l10n.passwordRequired : null,
          autofillHint: AutofillHints.password,
          action: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        PasswordField(
          form: this,
          name: 'password',
          label: l10n.fieldNewPassword,
          controller: _password,
          check: (text) => checkNewPassword(text, l10n),
          helper: l10n.passwordRule,
          autofillHint: AutofillHints.newPassword,
          onSubmitted: onSend,
        ),
        const SizedBox(height: 24),
        FormFailure(failure: failure),
        SubmitButton(label: l10n.passwordChange, busy: busy, onPressed: onSend),
        if (email != null) SetPasswordLink(email: email),
      ],
    );
  }
}
