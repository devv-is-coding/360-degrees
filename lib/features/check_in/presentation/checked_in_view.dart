import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Says that the customer is checked in, with [message] for where, and leads back to the booking
/// [reference].
class CheckedInView extends StatelessWidget {
  const CheckedInView({
    required this.reference,
    required this.message,
    super.key,
  });

  final String reference;
  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MessageView(
      icon: Icons.check,
      title: l10n.checkInDone,
      message: message,
      announce: true,
      actionLabel: l10n.checkInBack,
      onAction: () => context.go(AppRoute.bookingPath(reference)),
    );
  }
}
