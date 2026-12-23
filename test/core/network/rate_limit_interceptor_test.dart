import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dgte_degrees/core/network/rate_limit_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

FakeReply tooMany([String retryAfter = '7']) => FakeReply.json(
  429,
  const {
    'error': {'code': 'too_many_requests', 'message': 'Too many requests.'},
  },
  headers: {
    'retry-after': [retryAfter],
  },
);

const ok = FakeReply.json(200, {'data': 'ok'});

void main() {
  late FakeApi api;
  late ApiClient client;
  late List<Duration> waits;

  setUp(() {
    api = FakeApi();
    waits = [];
    final dio = Dio(BaseOptions(baseUrl: 'https://dumaguete.example/api/v1/'))
      ..httpClientAdapter = api;
    dio.interceptors.add(
      RateLimitInterceptor(dio, wait: (d) async => waits.add(d)),
    );
    client = ApiClient(dio);
  });

  Object? identity(Object? d) => d;

  test('429 waits Retry-After then retries once', () async {
    api.on('GET', 'listings', [tooMany(), ok]);

    expect(await client.get('listings', decode: identity), 'ok');
    expect(waits, [const Duration(seconds: 7)]);
    expect(api.requests, hasLength(2));
  });

  test('a wait of 60 seconds is still waited out', () async {
    api.on('GET', 'listings', [tooMany('60'), ok]);

    expect(await client.get('listings', decode: identity), 'ok');
    expect(waits, [const Duration(seconds: 60)]);
  });

  test('a longer wait fails at once and says how long', () async {
    api.on('GET', 'listings', [tooMany('61'), ok]);

    await expectLater(
      client.get('listings', decode: identity),
      throwsA(
        isA<ApiRateLimited>().having(
          (f) => f.retryAfter,
          'retryAfter',
          const Duration(seconds: 61),
        ),
      ),
    );
    expect(waits, isEmpty);
    expect(api.requests, hasLength(1));
  });

  test('second 429 throws ApiRateLimited', () async {
    api.on('GET', 'listings', [tooMany('3'), tooMany('9')]);

    await expectLater(
      client.get('listings', decode: identity),
      throwsA(
        isA<ApiRateLimited>().having(
          (f) => f.retryAfter,
          'retryAfter',
          const Duration(seconds: 9),
        ),
      ),
    );
    expect(waits, [const Duration(seconds: 3)]);
    expect(api.requests, hasLength(2));
  });

  test('429 on a POST without a key throws at once', () async {
    api.on('POST', 'auth/login', [tooMany(), ok]);

    await expectLater(
      client.post(
        'auth/login',
        body: const {'email': 'a@b.c'},
        decode: identity,
      ),
      throwsA(isA<ApiRateLimited>()),
    );
    expect(waits, isEmpty);
    expect(api.requests, hasLength(1));
  });

  test('retry reuses the idempotency key', () async {
    final key = IdempotencyKey.newAttempt();
    api.on('POST', 'bookings', [tooMany(), ok]);

    final result = await client.post(
      'bookings',
      body: const {'listing': 'island-hopping'},
      headers: key.header,
      decode: identity,
    );

    expect(result, 'ok');
    expect(api.requests.map((r) => r.headers['Idempotency-Key']), [
      key.value,
      key.value,
    ]);
    expect(api.requests.map((r) => r.data), [
      {'listing': 'island-hopping'},
      {'listing': 'island-hopping'},
    ]);
  });

  test('other errors pass through untouched', () async {
    api.on('GET', 'listings', [
      const FakeReply.json(503, {
        'error': {'code': 'unavailable', 'message': 'Down for a moment.'},
      }),
    ]);

    await expectLater(
      client.get('listings', decode: identity),
      throwsA(isA<ApiUnavailable>()),
    );
    expect(waits, isEmpty);
  });
}
