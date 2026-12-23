import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:material_ui/material_ui.dart';

/// Why a form was not accepted, above its button, read out as it appears. Nothing while
/// [failure] is null. One [action] can follow, when there is something else to try.
class FormFailure extends StatelessWidget {
  const FormFailure({
    required this.failure,
    this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final Object? failure;

  /// Shown instead of the failure's own words.
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final failure = this.failure;
    if (failure == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final actionLabel = this.actionLabel;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, color: scheme.error),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  liveRegion: true,
                  child: Text(
                    message ??
                        AsyncValueView.failureMessage(
                          failure,
                          AppLocalizations.of(context),
                        ),
                    style: TextStyle(color: scheme.error),
                  ),
                ),
                if (actionLabel != null) ...[
                  const SizedBox(height: 12),
                  OutlinedButton(onPressed: onAction, child: Text(actionLabel)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
