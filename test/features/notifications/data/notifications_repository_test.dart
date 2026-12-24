import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/features/notifications/data/notification_type.dart';
import 'package:dgte_degrees/features/notifications/data/notifications_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_api.dart';
import '../../../support/notification_replies.dart';

const _next = 'https://agency.example/api/v1/notifications?page=2';

void main() {
  late FakeApi api;
  late NotificationsRepository repository;

  setUp(() {
    api = FakeApi();
    repository = NotificationsRepository(
      ApiClient(
        Dio(BaseOptions(baseUrl: 'https://agency.example/api/v1/'))
          ..httpClientAdapter = api,
      ),
    );
  });

  test('reads the feed with its unread count, page by page', () async {
    api.on('GET', 'notifications', [
      notificationsPage([notification()], unread: 7, next: _next),
      notificationsPage([
        notification({'id': 2}),
      ], unread: 7),
    ]);
    final page = await repository.notifications();
    final news = page.items.single;
    expect(news.id, 88);
    expect(news.type, NotificationType.bookingApproved);
    expect(news.title, 'Booking approved');
    expect(news.message, 'Your booking BK-QZTR-104233 is confirmed.');
    expect(news.bookingReference, 'BK-QZTR-104233');
    expect(news.read, isFalse);
    expect(news.createdAt, DateTime.utc(2026, 12, 12, 5));
    expect(page.meta['unread_count'], 7);

    final more = await repository.more(page.next!);
    expect(more.items.single.id, 2);
  });

  test('reads every type of docs/API.md', () async {
    const names = [
      'user_registered',
      'profile_updated',
      'booking_created',
      'booking_approved',
      'booking_rejected',
      'booking_cancelled',
      'payment_received',
      'payment_link_generated',
      'payment_failed',
      'invoice_sent',
      'refund_approved',
      'refund_rejected',
      'refund_processed',
      'password_changed',
    ];
    api.on('GET', 'notifications', [
      notificationsPage([
        for (final name in names) notification({'type': name}),
      ], unread: 0),
    ]);
    final page = await repository.notifications();
    expect(
      page.items.map((news) => news.type).toSet(),
      NotificationType.values.toSet()..remove(NotificationType.unknown),
    );
  });

  test('an unknown type is plain news', () async {
    api.on('GET', 'notifications', [
      notificationsPage([
        notification({'type': 'loyalty_points', 'booking_reference': null}),
      ], unread: 1),
    ]);
    final news = (await repository.notifications()).items.single;
    expect(news.type, NotificationType.unknown);
    expect(news.bookingReference, isNull);
  });

  test('marks one read, or all', () async {
    api
      ..on('POST', 'notifications/88/read', [
        FakeReply.json(200, {
          'data': notification({'read': true}),
        }),
      ])
      ..on('POST', 'notifications/read-all', [const FakeReply.text(204, '')]);
    await repository.markRead(88);
    await repository.markAllRead();
    expect(api.requests.map((request) => request.method), ['POST', 'POST']);
  });
}
