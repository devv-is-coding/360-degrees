import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/notifications/data/app_notification.dart';
import 'package:dgte_degrees/features/notifications/data/notifications_repository_provider.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/paging/paged_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_controller.g.dart';

/// The news of the customer signed in with [session], newest first, page by page.
@riverpod
class NotificationsController extends _$NotificationsController
    with PagedNotifier<AppNotification> {
  static const String _unread = 'unread_count';

  /// How much of the whole [feed] is unread, loaded or not.
  static int unreadOf(PagedFeed<AppNotification>? feed) =>
      switch (feed?.meta[_unread]) {
        final int count when count > 0 => count,
        _ => 0,
      };

  @override
  Future<PagedFeed<AppNotification>> build(SignedIn session) async {
    final page = await ref
        .watch(notificationsRepositoryProvider)
        .notifications();
    return PagedFeed<AppNotification>(idOf: (news) => news.id).withPage(page);
  }

  @override
  Future<ApiPage<AppNotification>> fetchMore(Uri next) =>
      ref.read(notificationsRepositoryProvider).more(next);

  /// Marks [news] read: shown at once, and quietly unread again when it does not get through.
  Future<void> markRead(AppNotification news) async {
    if (news.read) return;
    _show(news.id, read: true);
    try {
      await ref.read(notificationsRepositoryProvider).markRead(news.id);
    } on ApiFailure {
      if (ref.mounted) _show(news.id, read: false);
    }
  }

  /// Marks everything read, then reads the feed again.
  Future<void> markAllRead() async {
    await ref.read(notificationsRepositoryProvider).markAllRead();
    if (!ref.mounted) return;
    ref.invalidateSelf();
    await future;
  }

  void _show(int id, {required bool read}) {
    final feed = state.value;
    final news = feed?.items.where((news) => news.id == id).firstOrNull;
    if (feed == null || news == null || news.read == read) return;
    state = AsyncData(
      feed.replacing(news.copyWith(read: read)).withMeta({
        ...feed.meta,
        _unread: unreadOf(feed) + (read ? -1 : 1),
      }),
    );
  }
}
