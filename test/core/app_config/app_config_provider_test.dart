import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_config_fixture.dart';
import '../../support/fake_api.dart';
import '../../support/memory_app_config_cache.dart';
import '../../support/memory_token_store.dart';
import '../../support/test_container.dart';

void main() {
  late FakeApi api;
  late MemoryAppConfigCache cache;

  ProviderContainer start() {
    final container = testContainer(
      overrides: [
        appEnvironmentProvider.overrideWithValue(
          AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.devv-travels.world',
            isRelease: true,
          ),
        ),
        tokenStoreProvider.overrideWithValue(MemoryTokenStore()),
        appConfigCacheProvider.overrideWithValue(cache),
      ],
    );
    container.read(dioProvider).httpClientAdapter = api;
    return container;
  }

  Matcher throwsFailure<T extends ApiFailure>() => throwsA(
    anyOf(
      isA<T>(),
      isA<ProviderException>().having(
        (e) => e.exception,
        'exception',
        isA<T>(),
      ),
    ),
  );

  setUp(() {
    api = FakeApi();
    cache = MemoryAppConfigCache();
  });

  test('loads app-config and caches it', () async {
    api.on('GET', 'app-config', [
      FakeReply.json(200, {'data': appConfigData()}),
    ]);
    final container = start();

    final config = await container.read(appConfigProvider.future);

    expect(config.branding.displayName, 'Dumaguete Tours');
    expect(cache.json, isNotNull);
  });

  test('503 unavailable surfaces ApiUnavailable', () async {
    api.on('GET', 'app-config', [
      const FakeReply.json(503, {
        'error': {'code': 'unavailable', 'message': 'Try again shortly.'},
      }),
    ]);
    cache.json = null;

    await expectLater(
      start().read(appConfigProvider.future),
      throwsFailure<ApiUnavailable>(),
    );
  });

  test('503 does not fall back to the cache', () async {
    api.on('GET', 'app-config', [
      FakeReply.json(200, {'data': appConfigData()}),
      const FakeReply.json(503, {
        'error': {'code': 'unavailable', 'message': 'Try again shortly.'},
      }),
    ]);
    final container = start();
    await container.read(appConfigProvider.future);

    container.invalidate(appConfigProvider);

    await expectLater(
      container.read(appConfigProvider.future),
      throwsFailure<ApiUnavailable>(),
    );
  });

  test('network failure falls back to cached config', () async {
    api.on('GET', 'app-config', [
      FakeReply.json(200, {'data': appConfigData()}),
      const FakeReply.connectionError(),
    ]);
    final first = start();
    await first.read(appConfigProvider.future);

    final config = await start().read(appConfigProvider.future);

    expect(config.branding.displayName, 'Dumaguete Tours');
    expect(api.requests, hasLength(2));
  });

  test('no cache and offline surfaces ApiNetworkFailure', () async {
    api.on('GET', 'app-config', [const FakeReply.connectionError()]);

    await expectLater(
      start().read(appConfigProvider.future),
      throwsFailure<ApiNetworkFailure>(),
    );
  });

  test('an unreadable cache and offline surfaces ApiNetworkFailure', () async {
    cache.json = '{"not": "a config"';
    api.on('GET', 'app-config', [const FakeReply.connectionError()]);

    await expectLater(
      start().read(appConfigProvider.future),
      throwsFailure<ApiNetworkFailure>(),
    );
  });

  test('hasFeature follows the plan', () async {
    api.on('GET', 'app-config', [
      FakeReply.json(200, {
        'data': appConfigDataWith({
          'features': ['catalog'],
        }),
      }),
    ]);
    final container = start();
    await container.read(appConfigProvider.future);

    expect(container.read(hasFeatureProvider(Feature.catalog)), isTrue);
    expect(container.read(hasFeatureProvider(Feature.chat)), isFalse);
  });

  test('feature_not_in_plan triggers app-config refresh', () async {
    api
      ..on('GET', 'app-config', [
        FakeReply.json(200, {'data': appConfigData()}),
      ])
      ..on('GET', 'chat-requests', [
        const FakeReply.json(403, {
          'error': {
            'code': 'feature_not_in_plan',
            'message': 'No chat.',
            'feature': 'chat',
          },
        }),
      ]);
    final container = start();
    container.listen(appConfigProvider, (_, _) {});
    await container.read(appConfigProvider.future);

    await expectLater(
      container.read(apiClientProvider).get('chat-requests', decode: (d) => d),
      throwsA(isA<ApiFeatureNotInPlan>()),
    );
    await container.read(appConfigProvider.future);

    expect(api.requestsTo('GET', 'app-config'), hasLength(2));
  });

  test(
    'agency_read_only mid-session refreshes app-config into read-only',
    () async {
      final paused = appConfigDataWith({
        'agency': {
          ...(appConfigData()['agency']! as Map<String, Object?>),
          'status': 'paused',
          'read_only': true,
          'notice': 'Paused.',
        },
      });
      api
        ..on('GET', 'app-config', [
          FakeReply.json(200, {'data': appConfigData()}),
          FakeReply.json(200, {'data': paused}),
        ])
        ..on('POST', 'wishlist', [
          const FakeReply.json(403, {
            'error': {'code': 'agency_read_only', 'message': 'Paused.'},
          }),
        ]);
      final container = start();
      container.listen(appConfigProvider, (_, _) {});
      await container.read(appConfigProvider.future);
      expect(container.read(agencyReadOnlyProvider), isFalse);

      await expectLater(
        container.read(apiClientProvider).post('wishlist', decode: (d) => d),
        throwsA(isA<ApiReadOnly>()),
      );
      await container.read(appConfigProvider.future);

      expect(container.read(agencyReadOnlyProvider), isTrue);
    },
  );
}
