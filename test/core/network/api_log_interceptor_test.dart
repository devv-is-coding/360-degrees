import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_log_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

void main() {
  test('token never appears in logs', () async {
    final lines = <String>[];
    final api = FakeApi()
      ..on('POST', 'auth/login', [
        const FakeReply.json(200, {
          'data': {'token': '12|secret-token', 'user': <String, Object?>{}},
        }),
      ])
      ..on('GET', 'me', [
        const FakeReply.json(401, {
          'error': {'code': 'unauthenticated', 'message': 'Sign in again.'},
        }),
      ]);
    final dio = Dio(BaseOptions(baseUrl: 'https://dumaguete.example/api/v1/'))
      ..httpClientAdapter = api
      ..interceptors.add(ApiLogInterceptor(log: lines.add));
    final client = ApiClient(dio);

    await client.post(
      'auth/login',
      body: const {'email': 'maria@example.com', 'password': 'hunter22'},
      headers: const {'Authorization': 'Bearer 12|old-token'},
      decode: (d) => d,
    );
    await client.get('me', decode: (d) => d).catchError((Object _) => null);

    final log = lines.join('\n');
    expect(lines, isNotEmpty);
    expect(log, contains('POST'));
    expect(log, contains('/api/v1/auth/login'));
    expect(log, contains('401'));
    for (final secret in [
      'secret-token',
      'old-token',
      'Bearer',
      'hunter22',
      'maria@example.com',
    ]) {
      expect(log, isNot(contains(secret)), reason: secret);
    }
  });
}
