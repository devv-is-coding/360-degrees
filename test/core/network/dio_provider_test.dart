import 'dart:convert';
import 'dart:io';

import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';
import '../../support/test_container.dart';

ProviderContainer containerFor(AppEnvironment env) =>
    testContainer(overrides: [appEnvironmentProvider.overrideWithValue(env)]);

void main() {
  test('dio uses the agency api base and bounded timeouts', () {
    final container = containerFor(
      AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      ),
    );

    final options = container.read(dioProvider).options;

    expect(options.baseUrl, 'https://dumaguete.devv-travels.world/api/v1/');
    expect(options.connectTimeout, isNotNull);
    expect(options.receiveTimeout, isNotNull);
    expect(options.sendTimeout, isNotNull);
  });

  test(
    'dev connection reaches the dev host and keeps the agency Host header',
    () async {
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      final hosts = <String?>[];
      server.listen((request) {
        hosts.add(request.headers.value(HttpHeaders.hostHeader));
        request.response
          ..statusCode = 200
          ..headers.contentType = ContentType.json
          ..write(jsonEncode({'data': request.uri.path}))
          ..close();
      });
      // `.invalid` never resolves (RFC 2606), so only the dev connection can reach the server.
      final container = containerFor(
        AppEnvironment.fromValues(
          agencyDomain: 'agency.invalid:${server.port}',
          scheme: 'http',
          devConnectHost: '127.0.0.1',
          isRelease: false,
        ),
      );

      final path = await container
          .read(apiClientProvider)
          .get('app-config', decode: (data) => data! as String);

      expect(path, '/api/v1/app-config');
      expect(hosts, ['agency.invalid:${server.port}']);
    },
  );

  test('dio retries a rate-limited GET once', () async {
    final container = containerFor(
      AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      ),
    );
    final api = FakeApi();
    container.read(dioProvider).httpClientAdapter = api;
    api.on('GET', 'listings', [
      const FakeReply.json(
        429,
        {
          'error': {'code': 'too_many_requests', 'message': 'Slow down.'},
        },
        headers: {
          'retry-after': ['0'],
        },
      ),
      const FakeReply.json(200, {'data': 'ok'}),
    ]);

    final result = await container
        .read(apiClientProvider)
        .get('listings', decode: (data) => data);

    expect(result, 'ok');
    expect(api.requests, hasLength(2));
  });

  test('dio asks again when the server breaks on a GET', () async {
    final container = containerFor(
      AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      ),
    );
    final api = FakeApi();
    container.read(dioProvider).httpClientAdapter = api;
    api.on('GET', 'listings', [
      const FakeReply.json(500, {'message': 'Server Error'}),
      const FakeReply.json(200, {'data': 'ok'}),
    ]);

    final result = await container
        .read(apiClientProvider)
        .get('listings', decode: (data) => data);

    expect(result, 'ok');
    expect(api.requests, hasLength(2));
  });

  test(
    'a GET sends no Content-Type, so it alone causes no CORS preflight',
    () async {
      final container = containerFor(
        AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          isRelease: true,
        ),
      );
      final api = FakeApi();
      container.read(dioProvider).httpClientAdapter = api;
      api.on('GET', 'listings', [
        const FakeReply.json(200, {'data': 'ok'}),
      ]);

      await container.read(apiClientProvider).get('listings', decode: (d) => d);

      final headers = api.requests.single.headers;
      expect(
        headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('content-type')),
      );
      expect(api.requests.single.contentType, isNull);
    },
  );

  test(
    'every request carries the app key of the build, if it has one',
    () async {
      for (final appKey in ['test-app-key', null]) {
        final container = containerFor(
          AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.devv-travels.world',
            appKey: appKey,
            isRelease: true,
          ),
        );
        final api = FakeApi();
        container.read(dioProvider).httpClientAdapter = api;
        api
          ..on('GET', 'app-config', [
            const FakeReply.json(200, {'data': 'ok'}),
          ])
          ..on('POST', 'auth/login', [
            const FakeReply.json(200, {'data': 'ok'}),
          ]);

        final client = container.read(apiClientProvider);
        await client.get('app-config', decode: (d) => d);
        await client.post('auth/login', body: {'a': 'b'}, decode: (d) => d);

        expect(api.requests, hasLength(2));
        for (final request in api.requests) {
          expect(request.headers['X-App-Key'], appKey);
          expect(request.headers.containsKey('X-App-Key'), appKey != null);
        }
      }
    },
  );

  test('a request with a body sends Content-Type json', () async {
    final container = containerFor(
      AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      ),
    );
    final api = FakeApi();
    container.read(dioProvider).httpClientAdapter = api;
    api.on('POST', 'auth/login', [
      const FakeReply.json(200, {'data': 'ok'}),
    ]);

    await container
        .read(apiClientProvider)
        .post('auth/login', body: {'email': 'a@b.c'}, decode: (d) => d);

    expect(api.requests.single.contentType, startsWith('application/json'));
  });
}
