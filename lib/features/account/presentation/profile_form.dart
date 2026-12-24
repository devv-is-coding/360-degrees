import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/presentation/name_controllers.dart';
import 'package:dgte_degrees/features/account/presentation/name_fields.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Changes the details of [account].
class ProfileForm extends ConsumerStatefulWidget {
  const ProfileForm({required this.account, this.returnTo, super.key});

  final Account account;

  /// The path to go to once saved; the account's when null.
  final String? returnTo;

  @override
  ConsumerState<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<ProfileForm>
    with Submission, FormSubmission {
  late final _names = NameControllers(widget.account);

  @override
  Set<String> get fieldNames => NameFields.names;

  @override
  void dispose() {
    _names.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final saved = AppLocalizations.of(context).profileSaved;
    final worked = await submit(
      () => ref
          .read(accountControllerProvider.notifier)
          .save(
            firstName: _names.first.text.trim(),
            middleName: _names.middle.text.trim(),
            lastName: _names.last.text.trim(),
            contactNumber: _names.contactNumber.text.trim(),
          ),
    );
    if (!worked || !mounted) return;
    context.go(widget.returnTo ?? AppRoute.account.path);
    messenger.showSnackBar(SnackBar(content: Text(saved)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSend = ref.watch(agencyReadOnlyProvider) ? null : _save;
    return FormPage(
      formKey: formKey,
      title: l10n.accountDetails,
      children: [
        NameFields(
          form: this,
          controllers: _names,
          lastAction: TextInputAction.done,
          onSubmitted: onSend,
        ),
        const SizedBox(height: 24),
        FormFailure(failure: failure),
        SubmitButton(label: l10n.save, busy: busy, onPressed: onSend),
      ],
    );
  }
}
