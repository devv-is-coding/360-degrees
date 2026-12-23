import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// What a screen shows instead of content: nothing to list, no connection, a refusal. An
/// [icon] in the logo's gold ring, an optional [title], the [message] and at most one action.
/// Centred when there is room, and scrolls when there is not.
class MessageView extends StatelessWidget {
  const MessageView({
    required this.icon,
    required this.message,
    this.title,
    this.announce = false,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String? title;
  final String message;

  /// Whether a screen reader reads the [title] as it appears: for one that replaces what the
  /// customer was doing.
  final bool announce;

  /// The button's words; it shows only when [onAction] is given too.
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = AppPalette.of(context);
    final title = this.title;
    final actionLabel = this.actionLabel;
    final onAction = this.onAction;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: palette.ring),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Icon(icon, size: 32, color: palette.gold),
                ),
              ),
              const SizedBox(height: 20),
              if (title != null) ...[
                Semantics(
                  header: true,
                  liveRegion: announce,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: title == null ? null : palette.muted,
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 24),
                FilledButton(onPressed: onAction, child: Text(actionLabel)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
