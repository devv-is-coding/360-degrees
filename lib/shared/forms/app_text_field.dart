import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A text field of a [FormSubmission] form. [name] is the field's name in the API, which its
/// server errors come back under; [check] gives what is wrong with the text, or null.
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.form,
    required this.name,
    required this.label,
    required this.controller,
    this.check,
    this.helper,
    this.keyboardType,
    this.capitalization = TextCapitalization.none,
    this.autofillHints,
    this.maxLength = 255,
    this.maxLines = 1,
    this.minLines = 1,
    this.prefix,
    this.action = TextInputAction.next,
    this.onSubmitted,
    this.obscure = false,
    this.suffix,
    super.key,
  });

  final FormSubmission form;
  final String name;
  final String label;
  final TextEditingController controller;
  final String? Function(String text)? check;
  final String? helper;
  final TextInputType? keyboardType;
  final TextCapitalization capitalization;
  final Iterable<String>? autofillHints;
  final int maxLength;

  /// More than one makes the field grow as it fills, and Enter start a new line.
  final int maxLines;

  /// How tall an empty field is, to show that more than a word is welcome.
  final int minLines;

  /// Shown before the text, such as a currency.
  final String? prefix;
  final TextInputAction action;
  final VoidCallback? onSubmitted;
  final bool obscure;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final onSubmitted = this.onSubmitted;
    final plain = obscure || keyboardType == TextInputType.emailAddress;
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: minLines > 1,
        helperText: helper,
        prefixText: prefix,
        suffixIcon: suffix,
      ),
      validator: (text) => form.serverError(name) ?? check?.call(text ?? ''),
      onChanged: (_) => form.edited(name),
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      keyboardType:
          keyboardType ?? (maxLines > 1 ? TextInputType.multiline : null),
      textCapitalization: capitalization,
      autofillHints: autofillHints,
      inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
      minLines: minLines,
      maxLines: maxLines,
      textInputAction: maxLines > 1 ? TextInputAction.newline : action,
      onFieldSubmitted: onSubmitted == null ? null : (_) => onSubmitted(),
      obscureText: obscure,
      autocorrect: !plain,
      enableSuggestions: !plain,
    );
  }
}
