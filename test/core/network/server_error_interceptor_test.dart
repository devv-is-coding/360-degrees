import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dgte_degrees/core/network/server_error_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

/// What the live backend answers when it fails under several requests at once.
const serverError = FakeReply.json(500, {'message': 'Server Error'});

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
      ServerErrorInterceptor(
        dio,
        wait: (d) async => waits.add(d),
        random: () => 0.5,
      ),
    );
    client = ApiClient(dio);
  });

  Object? identity(Object? d) => d;

  test('a GET the server fails on is asked again', () async {
    api.on('GET', 'listings', [serverError, ok]);

    expect(await client.get('listings', decode: identity), 'ok');
    expect(waits, [const Duration(milliseconds: 750)]);
    expect(api.requests, hasLength(2));
  });

  test('waits longer before the second try', () async {
    api.on('GET', 'listings', [
      serverError,
      const FakeReply.text(502, '<html>Bad Gateway</html>'),
      ok,
    ]);

    expect(await client.get('listings', decode: identity), 'ok');
    expect(waits, const [
      Duration(milliseconds: 750),
      Duration(milliseconds: 1500),
    ]);
  });

  test('gives up after two more tries', () async {
    api.on('GET', 'listings', [serverError, serverError, serverError, ok]);

    await expectLater(
      client.get('listings', decode: identity),
      throwsA(isA<ApiUnexpected>().having((f) => f.status, 'status', 500)),
    );
    expect(api.requests, hasLength(3));
  });

  test('requests that failed together do not come back together', () async {
    final spread = <Duration>[];
    for (final random in [0.0, 0.99]) {
      final dio = Dio(BaseOptions(baseUrl: 'https://dumaguete.example/api/v1/'))
        ..httpClientAdapter = (FakeApi()
          ..on('GET', 'listings', [serverError, ok]));
      dio.interceptors.add(
        ServerErrorInterceptor(
          dio,
          wait: (d) async => spread.add(d),
          random: () => random,
        ),
      );
      await ApiClient(dio).get('listings', decode: identity);
    }

    expect(spread.first, const Duration(milliseconds: 500));
    expect(spread.last, greaterThan(const Duration(milliseconds: 900)));
  });

  test('a write is never repeated, not even with an idempotency key', () async {
    api
      ..on('POST', 'bookings', [serverError, ok])
      ..on('DELETE', 'wishlist/a', [serverError, ok]);

    await expectLater(
      client.post(
        'bookings',
        headers: {IdempotencyKey.headerName: 'a-key'},
        decode: identity,
      ),
      throwsA(isA<ApiUnexpected>()),
    );
    await expectLater(
      client.delete('wishlist/a'),
      throwsA(isA<ApiUnexpected>()),
    );
    expect(waits, isEmpty);
    expect(api.requests, hasLength(2));
  });

  test('a 503 the API gives a reason for goes on at once', () async {
    api.on('GET', 'app-config', [
      const FakeReply.json(503, {
        'error': {'code': 'unavailable', 'message': 'Try again shortly.'},
      }),
      ok,
    ]);

    await expectLater(
      client.get('app-config', decode: identity),
      throwsA(isA<ApiUnavailable>()),
    );
    expect(waits, isEmpty);
  });

  test('a failure that would only repeat goes on at once', () async {
    api.on('GET', 'listings', [const FakeReply.text(501, 'No'), ok]);

    await expectLater(
      client.get('listings', decode: identity),
      throwsA(isA<ApiUnexpected>().having((f) => f.status, 'status', 501)),
    );
    expect(waits, isEmpty);
  });

  test('a refusal goes on at once', () async {
    api.on('GET', 'listings/gone', [
      const FakeReply.json(404, {
        'error': {'code': 'not_found', 'message': 'Not found.'},
      }),
      ok,
    ]);

    await expectLater(
      client.get('listings/gone', decode: identity),
      throwsA(isA<ApiRefusal>()),
    );
    expect(waits, isEmpty);
  });
}
