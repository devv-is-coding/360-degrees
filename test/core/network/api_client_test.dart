import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';
import '../../support/fixtures.dart';

void main() {
  late FakeApi api;
  late ApiClient client;

  setUp(() {
    api = FakeApi();
    final dio = Dio(
      BaseOptions(baseUrl: 'https://dumaguete.devv-travels.world/api/v1/'),
    )..httpClientAdapter = api;
    client = ApiClient(dio);
  });

  String decodeName(Object? data) =>
      (data! as Map<String, Object?>)['name']! as String;

  group('success', () {
    test('unwraps data', () async {
      api.on('GET', 'me', [
        const FakeReply.json(200, {
          'data': {'name': 'Maria'},
        }),
      ]);

      expect(await client.get('me', decode: decodeName), 'Maria');
    });

    test('calls the path under the agency api base', () async {
      api.on('GET', 'listings', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);

      await client.get('listings', query: {'type': 'tour'}, decode: (d) => d);

      expect(
        api.requests.single.uri.toString(),
        'https://dumaguete.devv-travels.world/api/v1/listings?type=tour',
      );
    });

    test('sends Accept json', () async {
      api.on('GET', 'me', [
        const FakeReply.json(200, {'data': null}),
      ]);

      await client.get('me', decode: (d) => d);

      expect(api.requests.single.headers['Accept'], 'application/json');
    });

    test('post sends a json body and extra headers', () async {
      api.on('POST', 'bookings', [
        const FakeReply.json(201, {
          'data': {'name': 'BK-1'},
        }),
      ]);

      final name = await client.post(
        'bookings',
        body: {'listing': 'island-hopping'},
        headers: {'Idempotency-Key': 'key-1'},
        decode: decodeName,
      );

      final request = api.requests.single;
      expect(name, 'BK-1');
      expect(request.method, 'POST');
      expect(request.data, {'listing': 'island-hopping'});
      expect(request.contentType, 'application/json');
      expect(request.headers['Idempotency-Key'], 'key-1');
    });

    test('patch and put use their methods', () async {
      api
        ..on('PATCH', 'me', [
          const FakeReply.json(200, {
            'data': {'name': 'a'},
          }),
        ])
        ..on('PUT', 'me/password', [
          const FakeReply.json(200, {
            'data': {'name': 'b'},
          }),
        ]);

      expect(await client.patch('me', body: {'x': 1}, decode: decodeName), 'a');
      expect(
        await client.put('me/password', body: {'x': 1}, decode: decodeName),
        'b',
      );
    });

    test('delete and postNoContent accept an empty answer', () async {
      api
        ..on('DELETE', 'wishlist/island-hopping', [
          const FakeReply.text(204, ''),
        ])
        ..on('POST', 'auth/logout', [const FakeReply.text(204, '')]);

      await client.delete('wishlist/island-hopping');
      await client.postNoContent('auth/logout');

      expect(api.requests.map((r) => r.method), ['DELETE', 'POST']);
    });
  });

  group('failure', () {
    test('error body maps to ApiRefusal with code and message', () async {
      api.on('GET', 'me', [
        FakeReply.json(403, fixture('errors/account_inactive.json')),
      ]);

      await expectLater(
        client.get('me', decode: (d) => d),
        throwsA(
          isA<ApiRefusal>()
              .having((f) => f.code, 'code', 'account_inactive')
              .having(
                (f) => f.message,
                'message',
                'This account has been deactivated.',
              ),
        ),
      );
    });

    test('422 with errors maps to ApiValidation', () async {
      api.on('POST', 'auth/login', [
        FakeReply.json(422, fixture('errors/validation.json')),
      ]);

      await expectLater(
        client.post(
          'auth/login',
          body: const <String, Object?>{},
          decode: (d) => d,
        ),
        throwsA(isA<ApiValidation>()),
      );
    });

    test('non-json body maps to ApiUnexpected', () async {
      api.on('GET', 'app-config', [
        const FakeReply.text(502, '<html>Bad Gateway</html>'),
      ]);

      await expectLater(
        client.get('app-config', decode: (d) => d),
        throwsA(isA<ApiUnexpected>().having((f) => f.status, 'status', 502)),
      );
    });

    test('socket error maps to ApiNetworkFailure', () async {
      api.on('GET', 'app-config', [const FakeReply.connectionError()]);

      await expectLater(
        client.get('app-config', decode: (d) => d),
        throwsA(isA<ApiNetworkFailure>()),
      );
    });

    test('a success without data maps to ApiUnexpected', () async {
      api.on('GET', 'me', [
        const FakeReply.json(200, {'name': 'Maria'}),
      ]);

      await expectLater(
        client.get('me', decode: (d) => d),
        throwsA(isA<ApiUnexpected>().having((f) => f.status, 'status', 200)),
      );
    });

    test('a 2xx html body maps to ApiUnexpected', () async {
      api.on('GET', 'me', [const FakeReply.text(200, '<html>login</html>')]);

      await expectLater(
        client.get('me', decode: (d) => d),
        throwsA(isA<ApiUnexpected>()),
      );
    });

    test('a decode failure maps to ApiUnexpected, never a crash', () async {
      api.on('GET', 'me', [
        const FakeReply.json(200, {
          'data': {'name': 42},
        }),
      ]);

      await expectLater(
        client.get('me', decode: decodeName),
        throwsA(isA<ApiUnexpected>().having((f) => f.status, 'status', 200)),
      );
    });
  });
}
