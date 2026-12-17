import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

const base = 'https://dumaguete.example/api/v1/';

Map<String, Object?> pageBody(
  List<String> names, {
  String? next,
  int total = 3,
}) => {
  'data': [
    for (final name in names) {'name': name},
  ],
  'links': {
    'first': '${base}auth/sessions?page=1',
    'last': '${base}auth/sessions?page=2',
    'prev': null,
    'next': next,
  },
  'meta': {
    'current_page': 1,
    'per_page': 2,
    'total': total,
    'path': '${base}auth/sessions',
  },
};

String itemName(Map<String, Object?> json) => json['name']! as String;

void main() {
  late FakeApi api;
  late ApiClient client;

  setUp(() {
    api = FakeApi();
    client = ApiClient(
      Dio(BaseOptions(baseUrl: base))..httpClientAdapter = api,
    );
  });

  test('page follows links.next until null', () async {
    api.on('GET', 'auth/sessions', [
      FakeReply.json(
        200,
        pageBody(['a', 'b'], next: '${base}auth/sessions?page=2'),
      ),
      FakeReply.json(200, pageBody(['c'])),
    ]);

    final first = await client.getPage('auth/sessions', item: itemName);
    final second = await client.getPage(first.next.toString(), item: itemName);

    expect(first.items, ['a', 'b']);
    expect(first.total, 3);
    expect(first.next, Uri.parse('${base}auth/sessions?page=2'));
    expect(first.meta['current_page'], 1);
    expect(second.items, ['c']);
    expect(second.next, isNull);
    expect(api.requests.map((r) => r.uri.toString()), [
      '${base}auth/sessions',
      '${base}auth/sessions?page=2',
    ]);
  });

  test('page refuses a next link on another host', () async {
    await expectLater(
      client.getPage(
        'https://evil.example/api/v1/auth/sessions?page=2',
        item: itemName,
      ),
      throwsA(isA<ApiUnexpected>()),
    );
    await expectLater(
      client.getPage(
        'http://dumaguete.example/api/v1/auth/sessions?page=2',
        item: itemName,
      ),
      throwsA(isA<ApiUnexpected>()),
    );
    expect(api.requests, isEmpty);
  });

  test('page sends query filters on the first call', () async {
    api.on('GET', 'listings', [
      FakeReply.json(200, pageBody(['a'])),
    ]);

    await client.getPage('listings', query: {'type': 'tour'}, item: itemName);

    expect(api.requests.single.uri.toString(), '${base}listings?type=tour');
  });

  test(
    'a page whose data is not a list of objects maps to ApiUnexpected',
    () async {
      api.on('GET', 'listings', [
        const FakeReply.json(200, {
          'data': ['a'],
          'links': <String, Object?>{},
          'meta': <String, Object?>{},
        }),
      ]);

      await expectLater(
        client.getPage('listings', item: itemName),
        throwsA(isA<ApiUnexpected>()),
      );
    },
  );

  test('a page item that fails to decode maps to ApiUnexpected', () async {
    api.on('GET', 'listings', [
      const FakeReply.json(200, {
        'data': [
          {'name': 7},
        ],
        'links': {'next': null},
        'meta': {'total': 1},
      }),
    ]);

    await expectLater(
      client.getPage('listings', item: itemName),
      throwsA(isA<ApiUnexpected>()),
    );
  });
}
