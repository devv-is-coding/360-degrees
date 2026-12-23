import 'package:dgte_degrees/features/account/presentation/name_controllers.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:material_ui/material_ui.dart';

/// The fields of a customer's name and mobile number, the same when signing up and when
/// changing them.
class NameFields extends StatelessWidget {
  const NameFields({
    required this.form,
    required this.controllers,
    this.lastAction = TextInputAction.next,
    this.onSubmitted,
    super.key,
  });

  /// The fields' names in the API.
  static const Set<String> names = {
    'first_name',
    'middle_name',
    'last_name',
    'contact_number',
  };

  final FormSubmission form;
  final NameControllers controllers;
  final TextInputAction lastAction;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          form: form,
          name: 'first_name',
          label: l10n.fieldFirstName,
          controller: controllers.first,
          check: (text) => checkRequired(text, l10n.firstNameRequired),
          keyboardType: TextInputType.name,
          capitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.givenName],
        ),
        const SizedBox(height: 16),
        AppTextField(
          form: form,
          name: 'middle_name',
          label: l10n.fieldMiddleName,
          controller: controllers.middle,
          keyboardType: TextInputType.name,
          capitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.middleName],
        ),
        const SizedBox(height: 16),
        AppTextField(
          form: form,
          name: 'last_name',
          label: l10n.fieldLastName,
          controller: controllers.last,
          check: (text) => checkRequired(text, l10n.lastNameRequired),
          keyboardType: TextInputType.name,
          capitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.familyName],
        ),
        const SizedBox(height: 16),
        AppTextField(
          form: form,
          name: 'contact_number',
          label: l10n.fieldContactNumber,
          controller: controllers.contactNumber,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          maxLength: 20,
          action: lastAction,
          onSubmitted: onSubmitted,
        ),
      ],
    );
  }
}
