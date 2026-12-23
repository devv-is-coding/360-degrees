import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:material_ui/material_ui.dart';

/// A password field that can show what was typed, so no form asks for a password twice.
class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.form,
    required this.name,
    required this.label,
    required this.controller,
    required this.check,
    required this.autofillHint,
    this.helper,
    this.action = TextInputAction.done,
    this.onSubmitted,
    super.key,
  });

  final FormSubmission form;
  final String name;
  final String label;
  final TextEditingController controller;
  final String? Function(String text) check;

  /// [AutofillHints.password] or [AutofillHints.newPassword].
  final String autofillHint;
  final String? helper;
  final TextInputAction action;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  /// Next on the keyboard goes to the next field, past the button that shows the password.
  final _showFocus = FocusNode(skipTraversal: true);

  @override
  void dispose() {
    _showFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppTextField(
      form: widget.form,
      name: widget.name,
      label: widget.label,
      controller: widget.controller,
      check: widget.check,
      helper: widget.helper,
      autofillHints: [widget.autofillHint],
      action: widget.action,
      onSubmitted: widget.onSubmitted,
      obscure: _hidden,
      suffix: IconButton(
        focusNode: _showFocus,
        onPressed: () => setState(() => _hidden = !_hidden),
        tooltip: _hidden ? l10n.passwordShow : l10n.passwordHide,
        icon: Icon(
          _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
      ),
    );
  }
}
