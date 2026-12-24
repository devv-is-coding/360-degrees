import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/notifications/data/app_notification.dart';
import 'package:dgte_degrees/features/notifications/presentation/notification_tile.dart';
import 'package:dgte_degrees/features/notifications/presentation/notifications_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/paging/paged_feed_view.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/customer_scope.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:dgte_degrees/shared/widgets/screen_heading.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Alerts tab: the customer's news, newest first. The home screen reads it again whenever
/// the tab opens or the customer comes back to the app.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      CustomerScope(builder: (context, session) => _Feed(session: session));
}

class _Feed extends ConsumerWidget {
  const _Feed({required this.session});

  final SignedIn session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = notificationsControllerProvider(session);
    final feed = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final unread = NotificationsController.unreadOf(feed.value);

    Future<void> markAll() async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await controller.markAllRead();
      } on Exception catch (e) {
        messenger.showSnackBar(
          SnackBar(content: Text(AsyncValueView.failureMessage(e, l10n))),
        );
      }
    }

    void open(AppNotification news) {
      if (!ref.read(agencyReadOnlyProvider)) controller.markRead(news);
      if (news.bookingReference case final reference?) {
        context.go(AppRoute.bookingPath(reference));
      }
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PagedFeedView(
          feed: feed,
          onRefresh: () {
            ref.invalidate(provider);
            return ref.read(provider.future);
          },
          onRetry: () => ref.invalidate(provider),
          onLoadMore: controller.loadMore,
          headers: [
            SliverToBoxAdapter(
              child: ContentWidth(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandBar(),
                    const SizedBox(height: 24),
                    ScreenHeading(
                      l10n.tabNotifications,
                      intro: feed.value?.items.isNotEmpty ?? false
                          ? l10n.alertsIntro(unread)
                          : null,
                    ),
                    if (unread > 0)
                      WriteActionGate(
                        onPressed: markAll,
                        builder: (context, onPressed) => TextButton.icon(
                          onPressed: onPressed,
                          icon: const Icon(Icons.done_all),
                          label: Text(l10n.alertsMarkAll),
                        ),
                      ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
          itemBuilder: (news) =>
              NotificationTile(news: news, onTap: () => open(news)),
          empty: MessageView(
            icon: Icons.notifications_outlined,
            title: l10n.alertsEmptyTitle,
            message: l10n.alertsEmpty,
          ),
        ),
      ),
    );
  }
}
