import 'dart:async';

import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/help/data/agent_chat.dart';
import 'package:dgte_degrees/features/help/data/chat_message.dart';
import 'package:dgte_degrees/features/help/data/chat_room_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/features/help/presentation/chat_messages_provider.dart';
import 'package:dgte_degrees/features/help/presentation/message_composer.dart';
import 'package:dgte_degrees/features/help/presentation/speech_bubble.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/bottom_action_bar.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The messages of a [chat] an agent took, the newest at the foot, and the field to answer.
/// Once it has ended the messages stay, and a new chat can be started.
class ChatConversation extends ConsumerStatefulWidget {
  const ChatConversation({
    required this.session,
    required this.chat,
    this.unsent = '',
    super.key,
  });

  final SignedIn session;
  final AgentChat chat;

  /// What is in the field at first.
  final String unsent;

  @override
  ConsumerState<ChatConversation> createState() => _ChatConversationState();
}

class _ChatConversationState extends ConsumerState<ChatConversation> {
  late final _message = TextEditingController(text: widget.unsent);

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  /// Sends [text]. The message shows at once; when it is refused it goes back in the field.
  Future<void> _send(String text) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    _message.clear();
    try {
      await ref.read(chatRoomProvider).send(widget.chat.firestorePath, text);
    } on ChatRoomFailure catch (failure) {
      if (mounted) {
        // Not over what they typed meanwhile.
        if (_message.text.isEmpty) _message.text = text;
        // It may have ended without this phone hearing of it.
        unawaited(
          ref.read(chatControllerProvider(widget.session).notifier).refresh(),
        );
      }
      messenger.showSnackBar(
        SnackBar(
          content: Text(switch (failure.problem) {
            ChatRoomProblem.offline => l10n.errorOffline,
            ChatRoomProblem.refused ||
            ChatRoomProblem.unavailable => l10n.chatRefused,
          }),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = chatMessagesProvider(
      widget.session,
      widget.chat.firestorePath,
    );
    final messages = ref.watch(provider);
    final loaded = messages.value;
    return Column(
      children: [
        // Firestore stops at an error, and the last messages stay: say so, or the customer
        // thinks nobody answers.
        if (loaded != null && messages.hasError)
          _Stalled(onRetry: () => ref.invalidate(provider)),
        Expanded(
          child: switch (messages) {
            _ when loaded != null => _list(loaded, l10n),
            AsyncError(isLoading: false, :final error) => MessageView(
              icon: Icons.cloud_off_outlined,
              message: switch (error) {
                ChatRoomFailure(problem: ChatRoomProblem.offline) =>
                  l10n.errorOffline,
                _ => l10n.chatUnreadable,
              },
              actionLabel: l10n.retry,
              onAction: () => ref.invalidate(provider),
            ),
            _ => Center(
              child: CircularProgressIndicator(semanticsLabel: l10n.loading),
            ),
          },
        ),
        if (widget.chat.isOpen)
          MessageComposer(
            controller: _message,
            hint: l10n.chatWrite,
            maxLength: 2000,
            onSend: _send,
          )
        else
          BottomActionBar(
            info: Semantics(
              liveRegion: true,
              child: Text(l10n.chatEnded, textAlign: TextAlign.center),
            ),
            action: FilledButton(
              onPressed: ref
                  .read(chatControllerProvider(widget.session).notifier)
                  .forget,
              child: Text(l10n.chatNew),
            ),
          ),
      ],
    );
  }

  /// Built from the foot up, so the newest is always in view.
  Widget _list(List<ChatMessage> messages, AppLocalizations l10n) {
    final locale = Localizations.localeOf(context).toString();
    final now = ref.read(clockProvider)();
    final agent = widget.chat.agentName;
    return ListView.builder(
      reverse: true,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: messages.length + 2,
      itemBuilder: (context, index) {
        if (index == messages.length + 1) {
          return SpeechBubble(
            text: widget.chat.openingMessage,
            isMine: true,
            speaker: l10n.chatSaidByYou,
            note: formatRecent(widget.chat.createdAt, now, locale),
          );
        }
        if (index == messages.length) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: agent == null
                ? null
                : Text(
                    l10n.chatJoined(agent),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
          );
        }
        final message = messages[messages.length - 1 - index];
        final sentAt = message.sentAt;
        return SpeechBubble(
          key: ValueKey(message.id),
          text: message.text,
          isMine: message.isMine,
          speaker: message.isMine ? l10n.chatSaidByYou : l10n.chatSaidByAgent,
          note: sentAt == null
              ? l10n.chatSending
              : formatRecent(sentAt, now, locale),
          announce: index == 0 && !message.isMine,
        );
      },
    );
  }
}

/// Says that new messages do not come in, with a way to listen again.
class _Stalled extends StatelessWidget {
  const _Stalled({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.errorContainer,
      child: ContentWidth(
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  l10n.chatStalled,
                  style: TextStyle(color: scheme.onErrorContainer),
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: scheme.onErrorContainer,
              ),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
