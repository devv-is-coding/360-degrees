import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/app_key_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

const _base = 'https://agency.example/api/v1/';

void main() {
  test('the app key is sent only to the agency host', () async {
    final api = FakeApi();
    for (final path in ['listings', '/elsewhere']) {
      api.on('GET', path, [
        const FakeReply.json(200, {'data': 'ok'}),
      ]);
    }
    final dio = Dio(BaseOptions(baseUrl: _base))
      ..httpClientAdapter = api
      ..interceptors.add(
        AppKeyInterceptor(apiBase: Uri.parse(_base), appKey: 'test-app-key'),
      );
    final client = ApiClient(dio);

    await client.get('listings', decode: (d) => d);
    await client.get('https://evil.example/elsewhere', decode: (d) => d);
    await client.get('http://agency.example/elsewhere', decode: (d) => d);

    expect(api.requests.map((r) => r.headers['X-App-Key']), [
      'test-app-key',
      null,
      null,
    ]);
  });
}
