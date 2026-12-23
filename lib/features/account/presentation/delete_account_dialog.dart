import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks before deleting the account, says what it means, and stays open to say why when it
/// fails.
class DeleteAccountDialog extends ConsumerStatefulWidget {
  const DeleteAccountDialog({required this.email, super.key});

  final String email;

  @override
  ConsumerState<DeleteAccountDialog> createState() =>
      _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends ConsumerState<DeleteAccountDialog>
    with Submission {
  Future<void> _delete() async {
    final deleted = await run(
      () => ref.read(accountControllerProvider.notifier).deleteAccount(),
    );
    if (deleted && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return PopScope(
      canPop: !busy,
      child: AlertDialog(
        scrollable: true,
        title: Text(l10n.deleteTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.deleteBody(widget.email)),
            if (failure != null) const SizedBox(height: 16),
            FormFailure(failure: failure),
          ],
        ),
        actions: [
          TextButton(
            onPressed: busy ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.deleteKeep),
          ),
          SubmitButton(
            label: l10n.deleteConfirm,
            busy: busy,
            onPressed: _delete,
            style: FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
          ),
        ],
      ),
    );
  }
}
