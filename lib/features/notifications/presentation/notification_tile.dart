import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/notifications/data/app_notification.dart';
import 'package:dgte_degrees/features/notifications/data/notification_type.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// One piece of [news], all of it: what happened, the agency's words, and when. Unread, it has
/// a dot and a bolder title.
class NotificationTile extends StatelessWidget {
  const NotificationTile({required this.news, required this.onTap, super.key});

  final AppNotification news;
  final VoidCallback onTap;

  static IconData _iconOf(NotificationType type) => switch (type) {
    NotificationType.bookingCreated => Icons.luggage_outlined,
    NotificationType.bookingApproved => Icons.event_available_outlined,
    NotificationType.bookingRejected ||
    NotificationType.bookingCancelled => Icons.event_busy_outlined,
    NotificationType.paymentReceived ||
    NotificationType.paymentLinkGenerated ||
    NotificationType.paymentFailed => Icons.payments_outlined,
    NotificationType.invoiceSent => Icons.receipt_long_outlined,
    NotificationType.refundApproved ||
    NotificationType.refundRejected ||
    NotificationType.refundProcessed => Icons.currency_exchange,
    NotificationType.userRegistered ||
    NotificationType.profileUpdated => Icons.person_outline,
    NotificationType.passwordChanged => Icons.lock_outline,
    NotificationType.unknown => Icons.campaign_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final locale = Localizations.localeOf(context).toString();
    return MergeSemantics(
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppPalette.of(context).mist,
                  foregroundColor: scheme.primary,
                  child: Icon(_iconOf(news.type), size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        news.title,
                        style: text.titleMedium?.copyWith(
                          fontWeight: news.read ? null : FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(news.message, style: text.bodyMedium),
                      const SizedBox(height: 6),
                      Text(
                        formatMoment(news.createdAt, locale),
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!news.read) ...[
                  const SizedBox(width: 12),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Semantics(
                      label: AppLocalizations.of(context).alertsNew,
                      child: CircleAvatar(
                        radius: 5,
                        backgroundColor: scheme.primary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
