import 'package:material_ui/material_ui.dart';

/// A check of a form that belongs to no single field, such as "choose at least one": takes part
/// in the form's validation, and shows what [check] says is wrong, read out as it appears. With
/// [live] it follows every change, for once the customer has tried to send the form.
class FormCheck extends StatelessWidget {
  const FormCheck({required this.check, required this.live, super.key});

  final String? Function() check;
  final bool live;

  @override
  Widget build(BuildContext context) => FormField<void>(
    validator: (_) => check(),
    autovalidateMode: live
        ? AutovalidateMode.always
        : AutovalidateMode.disabled,
    builder: (field) {
      final error = field.errorText;
      if (error == null) return const SizedBox.shrink();
      final theme = Theme.of(context);
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Semantics(
          liveRegion: true,
          child: Text(
            error,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ),
      );
    },
  );
}
