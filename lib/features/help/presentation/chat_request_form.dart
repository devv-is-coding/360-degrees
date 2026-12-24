import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/help/data/chat_repository.dart';
import 'package:dgte_degrees/features/help/presentation/chat_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/app_text_field.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/form_page.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Asks for an agent, with the first message. A customer without a name or number is sent to
/// add them, and finds what they typed when they come back.
class ChatRequestForm extends ConsumerStatefulWidget {
  const ChatRequestForm({
    required this.session,
    required this.onNotSent,
    super.key,
  });

  final SignedIn session;

  /// Gets the message when a chat was open already, which then takes this form's place.
  final ValueChanged<String> onNotSent;

  @override
  ConsumerState<ChatRequestForm> createState() => _ChatRequestFormState();
}

class _ChatRequestFormState extends ConsumerState<ChatRequestForm>
    with Submission, FormSubmission {
  final _message = TextEditingController();

  @override
  Set<String> get fieldNames => const {'message'};

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _ask() {
    final message = _message.text.trim();
    final onNotSent = widget.onNotSent;
    return submit(() async {
      final isSent = await ref
          .read(chatControllerProvider(widget.session).notifier)
          .open(message);
      if (!isSent) onNotSent(message);
    });
  }

  void _addDetails() {
    clearFailure();
    context.go(AppRoute.chatDetailsPath);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final needsDetails = switch (failure) {
      ApiRefusal(code: ChatRepository.profileIncomplete) => true,
      _ => false,
    };
    return FormPage(
      formKey: formKey,
      title: l10n.chatTitle,
      showNotice: true,
      children: [
        Text(l10n.chatAskIntro, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 16),
        AppTextField(
          form: this,
          name: 'message',
          label: l10n.chatMessageField,
          controller: _message,
          maxLength: 1000,
          minLines: 3,
          maxLines: 6,
          capitalization: TextCapitalization.sentences,
          check: (text) =>
              text.trim().isEmpty ? l10n.chatMessageRequired : null,
        ),
        const SizedBox(height: 24),
        FormFailure(
          failure: failure,
          actionLabel: needsDetails ? l10n.chatAddDetails : null,
          onAction: _addDetails,
        ),
        WriteActionGate(
          onPressed: _ask,
          builder: (context, onPressed) => SubmitButton(
            label: l10n.chatStart,
            busy: busy,
            onPressed: onPressed,
          ),
        ),
      ],
    );
  }
}
