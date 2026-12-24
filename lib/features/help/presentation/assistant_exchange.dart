import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';
import 'package:dgte_degrees/features/help/presentation/speech_bubble.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:material_ui/material_ui.dart';

/// One question to the assistant and its answer, or why there is none. The last one offers
/// what to do next.
class AssistantExchange extends StatelessWidget {
  const AssistantExchange({
    required this.turn,
    required this.isLast,
    required this.onAskAgain,
    required this.onAgent,
    super.key,
  });

  final AssistantTurn turn;
  final bool isLast;
  final VoidCallback onAskAgain;
  final VoidCallback onAgent;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final problem = turn.problem;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SpeechBubble(
          text: turn.question,
          isMine: true,
          speaker: l10n.chatSaidByYou,
        ),
        if (turn.answer.isNotEmpty)
          SpeechBubble(
            text: turn.answer,
            isMine: false,
            speaker: l10n.assistantSaid,
            // Read out whole, not piece by piece.
            announce: isLast && turn.isAnswered,
          )
        else if (turn.isAnswering)
          ContentWidth(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    semanticsLabel: l10n.assistantThinking,
                  ),
                ),
              ),
            ),
          ),
        if (problem != null)
          ContentWidth(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.error_outline, color: theme.colorScheme.error),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Semantics(
                      liveRegion: isLast,
                      child: Text(switch (problem) {
                        AssistantProblem.offline => l10n.assistantOffline,
                        AssistantProblem.busy => l10n.assistantBusy,
                        AssistantProblem.refused => l10n.assistantRefused,
                        AssistantProblem.unavailable =>
                          l10n.assistantUnavailable,
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (isLast && !turn.isAnswering)
          ContentWidth(
            child: Wrap(
              spacing: 8,
              children: [
                if (problem != null && problem != AssistantProblem.refused)
                  TextButton.icon(
                    onPressed: onAskAgain,
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n.retry),
                  ),
                TextButton.icon(
                  onPressed: onAgent,
                  icon: const Icon(Icons.support_agent_outlined),
                  label: Text(l10n.chatTitle),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );
  }
}
