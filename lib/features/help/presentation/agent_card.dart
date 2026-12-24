import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Leads to the chat with an agent, and says how the open one stands.
class AgentCard extends ConsumerWidget {
  const AgentCard({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final session = ref.watch(sessionControllerProvider).value;
    final chat = session is SignedIn
        ? ref.watch(
            chatControllerProvider(session).select((chat) => chat.value),
          )
        : null;
    final note = switch (chat?.status) {
      ChatStatus.waiting => l10n.chatCardWaiting,
      ChatStatus.active => switch (chat!.agentName) {
        final name? => l10n.chatCardActive(name),
        null => l10n.chatCardActiveNoName,
      },
      _ => l10n.chatCardNote,
    };
    return MergeSemantics(
      child: Card(
        color: scheme.primary,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.support_agent_outlined,
                  size: 32,
                  color: scheme.onPrimary,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.chatTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        note,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.arrow_forward, color: scheme.onPrimary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
