import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppEnvironment.fromValues', () {
    test('builds https api base', () {
      final env = AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      );

      expect(env.agencyDomain, 'dumaguete.devv-travels.world');
      expect(
        env.apiBase,
        Uri.parse('https://dumaguete.devv-travels.world/api/v1/'),
      );
      expect(env.devConnectHost, isNull);
    });

    test('keeps the port', () {
      final env = AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.localhost:8000',
        scheme: 'http',
        devConnectHost: '127.0.0.1',
        isRelease: false,
      );

      expect(env.apiBase, Uri.parse('http://dumaguete.localhost:8000/api/v1/'));
      expect(env.apiBase.port, 8000);
      expect(env.devConnectHost, '127.0.0.1');
    });

    test('release refuses http', () {
      expect(
        () => AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          scheme: 'http',
          isRelease: true,
        ),
        throwsStateError,
      );
    });

    test('release refuses devConnectHost', () {
      expect(
        () => AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          devConnectHost: '127.0.0.1',
          isRelease: true,
        ),
        throwsStateError,
      );
    });

    test('domain with a path or scheme throws ArgumentError', () {
      for (final domain in [
        'https://dumaguete.devv-travels.world',
        'dumaguete.devv-travels.world/api/v1',
        'dumaguete.devv-travels.world?x=1',
        'user@dumaguete.devv-travels.world',
        'dumaguete.localhost:65536',
        'dumaguete.localhost:0',
        '',
        ' dumaguete.devv-travels.world',
      ]) {
        expect(
          () =>
              AppEnvironment.fromValues(agencyDomain: domain, isRelease: false),
          throwsArgumentError,
          reason: domain,
        );
      }
    });

    test('unsupported scheme throws ArgumentError', () {
      expect(
        () => AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          scheme: 'ftp',
          isRelease: false,
        ),
        throwsArgumentError,
      );
    });

    test('devConnectHost needs http, the local stack', () {
      expect(
        () => AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          devConnectHost: '127.0.0.1',
          isRelease: false,
        ),
        throwsArgumentError,
      );
    });

    test('devConnectHost with a port or scheme throws ArgumentError', () {
      for (final host in ['127.0.0.1:8000', 'http://127.0.0.1', '']) {
        expect(
          () => AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.localhost:8000',
            scheme: 'http',
            devConnectHost: host,
            isRelease: false,
          ),
          throwsArgumentError,
          reason: host,
        );
      }
    });
  });

  group('AppEnvironment app key', () {
    AppEnvironment withKey(String? appKey) => AppEnvironment.fromValues(
      agencyDomain: 'agency.example',
      appKey: appKey,
      isRelease: true,
    );

    test('is kept as given, and may be missing', () {
      expect(withKey('test-app-key').appKey, 'test-app-key');
      expect(withKey(null).appKey, isNull);
    });

    test('refuses the backend master key and values a header cannot hold', () {
      for (final key in [
        'base64:bWFkZS11cA==',
        'BASE64:bWFkZS11cA==',
        'made up',
        'made-up\n',
        'made-üp',
        '',
      ]) {
        expect(() => withKey(key), throwsArgumentError, reason: key);
      }
    });

    test('never appears in the error', () {
      for (final key in ['base64:bWFkZS11cA==', 'made up']) {
        try {
          withKey(key);
          fail('accepted $key');
        } on ArgumentError catch (error) {
          expect(error.toString(), isNot(contains(key)));
          expect(error.toString(), contains('CUSTOMER_API_KEY'));
        }
      }
    });
  });

  group('AppEnvironment.fromDefines', () {
    // `flutter test` runs without --dart-define, so neither is set here.
    test('neither a key nor a domain throws StateError', () {
      expect(AppEnvironment.fromDefines, throwsStateError);
    });
  });
}
