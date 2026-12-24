import 'dart:async';

import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/data/agent_chat.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/features/help/presentation/chat_conversation.dart';
import 'package:dgte_degrees/features/help/presentation/chat_request_form.dart';
import 'package:dgte_degrees/features/help/presentation/chat_session_provider.dart';
import 'package:dgte_degrees/features/help/presentation/chat_waiting.dart';
import 'package:dgte_degrees/features/help/presentation/end_chat_dialog.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's chat with an agent, from asking for one to its end.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      CustomerScope(builder: (context, session) => _Chat(session: session));
}

class _Chat extends ConsumerStatefulWidget {
  const _Chat({required this.session});

  final SignedIn session;

  @override
  ConsumerState<_Chat> createState() => _ChatState();
}

class _ChatState extends ConsumerState<_Chat> {
  late final AppLifecycleListener _lifecycle;

  /// Written for a new chat while one was open already: goes in that one's field.
  String _unsent = '';

  ChatControllerProvider get _provider =>
      chatControllerProvider(widget.session);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(_provider.notifier).refresh(),
    );
    // The Help tab may have read it a while ago.
    if (ref.read(_provider.exists)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(ref.read(_provider.notifier).refresh());
      });
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(_provider);
    final chat = state.value;
    final canChat = ref.watch(chatSessionProvider(widget.session));
    if (state.hasValue && chat == null && (canChat.value ?? false)) {
      return ChatRequestForm(
        session: widget.session,
        onNotSent: (message) {
          if (mounted) setState(() => _unsent = message);
        },
      );
    }
    final agent = chat?.agentName;
    return Scaffold(
      appBar: AppBar(
        title: Text(agent == null ? l10n.chatTitle : l10n.chatWith(agent)),
        actions: [
          if (chat?.status == ChatStatus.active)
            WriteActionGate(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => EndChatDialog(session: widget.session),
              ),
              builder: (context, onPressed) =>
                  TextButton(onPressed: onPressed, child: Text(l10n.chatEnd)),
            ),
        ],
      ),
      body: Column(
        children: [
          const ReadOnlyBanner(),
          Expanded(
            child: canChat.value ?? true
                ? AsyncValueView(
                    value: canChat.isLoading
                        ? const AsyncLoading<AgentChat?>()
                        : state,
                    onRetry: () => ref.invalidate(_provider),
                    data: (chat) => switch (chat) {
                      null => const SizedBox.shrink(),
                      _ when chat.status == ChatStatus.waiting => ChatWaiting(
                        session: widget.session,
                        chat: chat,
                      ),
                      _ => ChatConversation(
                        key: ValueKey(chat.id),
                        session: widget.session,
                        chat: chat,
                        unsent: _unsent,
                      ),
                    },
                  )
                // Signing in here did not reach Firebase, where the messages are.
                : MessageView(
                    icon: Icons.lock_outline,
                    message: l10n.chatSignInAgain,
                    actionLabel: l10n.chatSignIn,
                    // The router goes to sign-in, and comes back here.
                    onAction: () => unawaited(
                      ref.read(sessionControllerProvider.notifier).signOut(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
