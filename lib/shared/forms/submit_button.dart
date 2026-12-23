import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// A form's main button. While [busy] it shows progress in place of its words, at the same
/// size, and takes no taps; null [onPressed] disables it.
class SubmitButton extends StatelessWidget {
  const SubmitButton({
    required this.label,
    required this.busy,
    required this.onPressed,
    this.style,
    super.key,
  });

  final String label;
  final bool busy;
  final VoidCallback? onPressed;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: busy ? null : onPressed,
    style: style,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Visibility.maintain(visible: !busy, child: Text(label)),
        if (busy)
          SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              semanticsLabel: AppLocalizations.of(context).loading,
            ),
          ),
      ],
    ),
  );
}
