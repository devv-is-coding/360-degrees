import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:material_ui/material_ui.dart';

/// Something said in a conversation: the customer's on the end side in the agency's colour,
/// the other's on the start side. [speaker] is only read out, [note] is the small line under
/// it, such as the time.
class SpeechBubble extends StatelessWidget {
  const SpeechBubble({
    required this.text,
    required this.isMine,
    required this.speaker,
    this.note,
    this.announce = false,
    super.key,
  });

  final String text;
  final bool isMine;
  final String speaker;
  final String? note;

  /// Whether a screen reader reads it as it appears.
  final bool announce;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    const round = Radius.circular(18);
    const tip = Radius.circular(4);
    final note = this.note;
    return ContentWidth(
      child: Align(
        alignment: isMine
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            top: 4,
            bottom: 4,
            start: isMine ? 48 : 0,
            end: isMine ? 0 : 48,
          ),
          child: MergeSemantics(
            child: Semantics(
              label: speaker,
              liveRegion: announce,
              child: Column(
                crossAxisAlignment: isMine
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: isMine
                          ? scheme.primary
                          : scheme.surfaceContainerLow,
                      border: isMine
                          ? null
                          : Border.all(color: scheme.outlineVariant),
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: round,
                        topEnd: round,
                        bottomStart: isMine ? round : tip,
                        bottomEnd: isMine ? tip : round,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Text(
                        text,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: isMine ? scheme.onPrimary : scheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  if (note != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        note,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
