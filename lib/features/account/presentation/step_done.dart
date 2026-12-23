import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:material_ui/material_ui.dart';

/// The screen after a link was sent by email: what happens next, and one way on.
class StepDone extends StatelessWidget {
  const StepDone({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: SafeArea(
      child: MessageView(
        icon: Icons.mark_email_unread_outlined,
        title: title,
        announce: true,
        message: message,
        actionLabel: actionLabel,
        onAction: onAction,
      ),
    ),
  );
}
