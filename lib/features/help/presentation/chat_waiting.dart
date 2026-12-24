import 'dart:async';

import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:dgte_degrees/features/help/data/agent_chat.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/features/help/presentation/speech_bubble.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// What was asked, until an agent takes the [chat]. After ten minutes it says they are busy.
class ChatWaiting extends ConsumerStatefulWidget {
  const ChatWaiting({required this.session, required this.chat, super.key});

  final SignedIn session;
  final AgentChat chat;

  @override
  ConsumerState<ChatWaiting> createState() => _ChatWaitingState();
}

class _ChatWaitingState extends ConsumerState<ChatWaiting> with Submission {
  static const Duration _long = Duration(minutes: 10);

  Timer? _timer;
  late bool _isLong;

  @override
  void initState() {
    super.initState();
    final left =
        _long - ref.read(clockProvider)().difference(widget.chat.createdAt);
    _isLong = left <= Duration.zero;
    if (!_isLong) _timer = Timer(left, () => setState(() => _isLong = true));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _withdraw() async {
    final messenger = ScaffoldMessenger.of(context);
    final done = AppLocalizations.of(context).chatWithdrawn;
    var isGone = false;
    // The form takes this one's place at once, so the message goes through the app's messenger.
    await run(() async {
      isGone = await ref
          .read(chatControllerProvider(widget.session).notifier)
          .withdraw();
    });
    if (isGone) messenger.showSnackBar(SnackBar(content: Text(done)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              SpeechBubble(
                text: widget.chat.openingMessage,
                isMine: true,
                speaker: l10n.chatSaidByYou,
              ),
              const SizedBox(height: 16),
              MessageView(
                icon: Icons.support_agent_outlined,
                title: l10n.chatCardWaiting,
                message: _isLong ? l10n.chatBusyNote : l10n.chatWaitingNote,
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: ContentWidth(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FormFailure(failure: failure),
                WriteActionGate(
                  onPressed: _withdraw,
                  builder: (context, onPressed) => OutlinedButton(
                    onPressed: busy ? null : onPressed,
                    child: Text(l10n.chatWithdraw),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
