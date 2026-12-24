import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks before ending the chat of [session], and stays open to say why when it fails.
class EndChatDialog extends ConsumerStatefulWidget {
  const EndChatDialog({required this.session, super.key});

  final SignedIn session;

  @override
  ConsumerState<EndChatDialog> createState() => _EndChatDialogState();
}

class _EndChatDialogState extends ConsumerState<EndChatDialog> with Submission {
  Future<void> _end() async {
    final ended = await run(
      () => ref.read(chatControllerProvider(widget.session).notifier).close(),
    );
    if (ended && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.chatEndTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.chatEndBody),
          if (failure != null) const SizedBox(height: 16),
          FormFailure(failure: failure),
        ],
      ),
      actions: [
        TextButton(
          onPressed: busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.chatKeep),
        ),
        SubmitButton(label: l10n.chatEnd, busy: busy, onPressed: _end),
      ],
    );
  }
}
