import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The field at the foot of a conversation, with its send button. [onSend] gets the text
/// without the space around it, never an empty one, and empties [controller] itself once it
/// took the text. Null while nothing can be sent.
class MessageComposer extends StatelessWidget {
  const MessageComposer({
    required this.controller,
    required this.hint,
    required this.maxLength,
    required this.onSend,
    this.note,
    super.key,
  });

  final TextEditingController controller;
  final String hint;
  final int maxLength;
  final ValueChanged<String>? onSend;

  /// A small line under the field.
  final String? note;

  void _send() {
    final text = controller.text.trim();
    if (text.isNotEmpty) onSend?.call(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final note = this.note;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: ContentWidth(
          padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      minLines: 1,
                      maxLines: 4,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(maxLength),
                      ],
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      // Sending keeps the keyboard up for the next one.
                      onEditingComplete: () {},
                      decoration: InputDecoration(
                        hintText: hint,
                        fillColor: scheme.surface,
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ListenableBuilder(
                    listenable: controller,
                    builder: (context, _) => IconButton.filled(
                      onPressed:
                          onSend == null || controller.text.trim().isEmpty
                          ? null
                          : _send,
                      tooltip: AppLocalizations.of(context).chatSend,
                      // The theme's icon buttons are for plain surfaces.
                      style: IconButton.styleFrom(
                        foregroundColor: scheme.onPrimary,
                      ),
                      icon: const Icon(Icons.arrow_upward),
                    ),
                  ),
                ],
              ),
              if (note != null) ...[
                const SizedBox(height: 6),
                Text(
                  note,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
