import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/detail_line.dart';
import 'package:material_ui/material_ui.dart';

/// Shown before the first question: who writes the answers, what happens to what is typed, and
/// that it is for adults. Gives true once accepted.
class AssistantNotice extends StatelessWidget {
  const AssistantNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.assistantNoticeTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          for (final (icon, text) in [
            (Icons.auto_awesome_outlined, l10n.assistantNoticeGoogle),
            (Icons.lock_outline, l10n.assistantNoticePrivate),
            (Icons.send_outlined, l10n.assistantNoticeSent),
            (Icons.info_outline, l10n.assistantNoticeWrong),
            (Icons.person_outline, l10n.assistantNoticeAdult),
          ])
            DetailLine(icon: icon, text: text),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.notNow),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.assistantAccept),
        ),
      ],
    );
  }
}
