import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_config_fixture.dart';
import 'fake_api.dart';
import 'memory_app_config_cache.dart';
import 'memory_token_store.dart';
import 'test_container.dart';

/// Starts the whole app on [api] as a guest, on a plan with [features], on 18 December 2026.
/// The caller pumps on. Links opened outside the app land in [opened].
Future<ProviderContainer> pumpApp(
  WidgetTester tester,
  FakeApi api, {
  List<String> features = const ['catalog', 'inventory'],
  Size size = const Size(400, 900),
  double textScale = 1,
  List<Uri>? opened,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  api.on('GET', 'app-config', [
    FakeReply.json(200, {
      'data': appConfigDataWith({'features': features}),
    }),
  ]);
  final container = testContainer(
    overrides: [
      appEnvironmentProvider.overrideWithValue(
        AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          isRelease: true,
        ),
      ),
      tokenStoreProvider.overrideWithValue(MemoryTokenStore()),
      appConfigCacheProvider.overrideWithValue(MemoryAppConfigCache()),
      todayProvider.overrideWithValue(CalendarDate.parse('2026-12-18')),
      linkLauncherProvider.overrideWithValue((link) async {
        opened?.add(link);
        return true;
      }),
    ],
  );
  container.read(dioProvider).httpClientAdapter = api;
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const App()),
  );
  return container;
}

/// A `GET listings` answer with [items]; [next] is the next page's URL.
FakeReply listingsPage(List<Map<String, Object?>> items, {String? next}) =>
    FakeReply.json(200, {
      'data': items,
      'links': {'first': null, 'last': null, 'prev': null, 'next': next},
      'meta': {
        'current_page': 1,
        'last_page': 1,
        'per_page': 20,
        'total': items.length,
      },
    });
