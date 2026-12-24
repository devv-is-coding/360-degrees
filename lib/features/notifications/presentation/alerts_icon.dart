import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/notifications/presentation/notifications_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The [icon] of the Alerts tab, with how much is unread on it.
class AlertsIcon extends ConsumerWidget {
  const AlertsIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider).value;
    final unread = session is SignedIn
        ? ref.watch(
            notificationsControllerProvider(session)
                .select((feed) => NotificationsController.unreadOf(feed.value)),
          )
        : 0;
    if (unread == 0) return Icon(icon);
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: AppLocalizations.of(context).alertsUnread(unread),
      child: ExcludeSemantics(
        child: Badge(
          backgroundColor: scheme.primary,
          textColor: scheme.onPrimary,
          label: Text(unread > 99 ? '99+' : '$unread'),
          child: Icon(icon),
        ),
      ),
    );
  }
}
