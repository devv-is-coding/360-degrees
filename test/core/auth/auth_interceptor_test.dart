import 'package:dgte_degrees/core/auth/auth_interceptor.dart';
import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

const base = 'https://dumaguete.devv-travels.world/api/v1/';

FakeReply refusal(
  int status,
  String code, [
  Map<String, Object?> extra = const {},
]) => FakeReply.json(status, {
  'error': {'code': code, 'message': 'Refused: $code', ...extra},
});

void main() {
  late FakeApi api;
  late ApiClient client;
  String? token;
  late List<String> rejected;
  late int configRefreshes;

  setUp(() {
    api = FakeApi();
    token = 't1';
    rejected = [];
    configRefreshes = 0;
    final dio = Dio(BaseOptions(baseUrl: base))..httpClientAdapter = api;
    dio.interceptors.add(
      AuthInterceptor(
        apiBase: Uri.parse(base),
        token: () async => token,
        onUnauthenticated: (sent) async => rejected.add(sent),
        onAppConfigStale: () => configRefreshes++,
      ),
    );
    client = ApiClient(dio);
  });

  Object? identity(Object? d) => d;

  test('token is sent only to the agency host', () async {
    api
      ..on('GET', 'me', [
        const FakeReply.json(200, {'data': 'me'}),
      ])
      ..on('GET', '/elsewhere', [
        const FakeReply.json(200, {'data': 'x'}),
      ]);

    await client.get('me', decode: identity);
    await client.get('https://evil.example/elsewhere', decode: identity);
    await client.get(
      'http://dumaguete.devv-travels.world/elsewhere',
      decode: identity,
    );

    expect(api.requests.map((r) => r.headers['Authorization']), [
      'Bearer t1',
      null,
      null,
    ]);
  });

  test('no token, no Authorization header', () async {
    token = null;
    api.on('GET', 'listings', [
      const FakeReply.json(200, {'data': <Object?>[]}),
    ]);

    await client.get('listings', decode: identity);

    expect(api.requests.single.headers.containsKey('Authorization'), isFalse);
  });

  test('unauthenticated response reports the token that was sent', () async {
    api.on('GET', 'me', [refusal(401, 'unauthenticated')]);

    await expectLater(
      client.get('me', decode: identity),
      throwsA(isA<ApiUnauthenticated>()),
    );
    expect(rejected, ['t1']);
  });

  test('a refusal that is not unauthenticated keeps the session', () async {
    api.on('POST', 'auth/login', [refusal(401, 'invalid_credentials')]);

    await expectLater(
      client.post(
        'auth/login',
        body: const <String, Object?>{},
        decode: identity,
      ),
      throwsA(isA<ApiRefusal>()),
    );
    expect(rejected, isEmpty);
  });

  test('unauthenticated without a token sent reports nothing', () async {
    token = null;
    api.on('GET', 'me', [refusal(401, 'unauthenticated')]);

    await expectLater(
      client.get('me', decode: identity),
      throwsA(isA<ApiUnauthenticated>()),
    );
    expect(rejected, isEmpty);
  });

  test('feature_not_in_plan triggers app-config refresh', () async {
    api.on('GET', 'chat-requests', [
      refusal(403, 'feature_not_in_plan', {'feature': 'chat'}),
    ]);

    await expectLater(
      client.get('chat-requests', decode: identity),
      throwsA(isA<ApiFeatureNotInPlan>()),
    );
    expect(configRefreshes, 1);
  });

  test('agency_read_only triggers app-config refresh', () async {
    api.on('POST', 'wishlist', [refusal(403, 'agency_read_only')]);

    await expectLater(
      client.post('wishlist', decode: identity),
      throwsA(isA<ApiReadOnly>()),
    );
    expect(configRefreshes, 1);
  });
}
