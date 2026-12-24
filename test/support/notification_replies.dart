import 'fake_api.dart';
import 'fixtures.dart';

/// docs/API.md's notification example, with some keys replaced.
Map<String, Object?> notification([Map<String, Object?> changes = const {}]) =>
    {...fixture('notification.json')! as Map<String, Object?>, ...changes};

/// A `GET notifications` answer; [unread] counts the whole feed, not only [items].
FakeReply notificationsPage(
  List<Map<String, Object?>> items, {
  required int unread,
  String? next,
}) => FakeReply.json(200, {
  'data': items,
  'links': {'first': null, 'last': null, 'prev': null, 'next': next},
  'meta': {
    'current_page': 1,
    'last_page': 1,
    'per_page': 20,
    'total': items.length,
    'unread_count': unread,
  },
});
