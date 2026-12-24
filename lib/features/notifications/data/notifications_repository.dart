import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/features/notifications/data/app_notification.dart';

/// The signed-in customer's news (docs/API.md, *Notifications*).
class NotificationsRepository {
  NotificationsRepository(this._api);

  final ApiClient _api;

  /// The news, newest first; `meta.unread_count` counts what is unread in the whole feed.
  Future<ApiPage<AppNotification>> notifications() =>
      _api.getPage('notifications', item: AppNotification.fromJson);

  /// The news after those, from a page's [ApiPage.next].
  Future<ApiPage<AppNotification>> more(Uri next) =>
      _api.getPage('$next', item: AppNotification.fromJson);

  Future<void> markRead(int id) => _api.postNoContent('notifications/$id/read');

  Future<void> markAllRead() => _api.postNoContent('notifications/read-all');
}
