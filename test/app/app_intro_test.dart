import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_screen.dart';
import 'package:dgte_degrees/features/intro/data/intro_models.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload_provider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/app_config_fixture.dart';
import '../support/fake_api.dart';
import '../support/memory_app_config_cache.dart';
import '../support/memory_token_store.dart';
import '../support/pump_app.dart';
import '../support/test_container.dart';

void main() {
  testWidgets('the app gets ready under the opening animation, which ends on '
      'Explore', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final models = (await tester.runAsync(() => IntroModels.load(rootBundle)))!;
    final api = FakeApi()
      ..on('GET', 'app-config', [
        FakeReply.json(200, {'data': appConfigDataWith(const {})}),
      ])
      ..on('GET', 'listings', [listingsPage([])]);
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
        introPreloadProvider.overrideWithValue(
          IntroPreload(Future.value(models)),
        ),
      ],
    );
    container.read(dioProvider).httpClientAdapter = api;
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const App()),
    );
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }

    // A second in, the animation still plays, and Explore is already waiting under it.
    final path = container
        .read(appRouterProvider)
        .routeInformationProvider
        .value
        .uri
        .path;
    expect(path, AppRoute.explore.path);
    expect(find.byType(ExploreScreen), findsNothing);
    expect(find.byType(ExploreScreen, skipOffstage: false), findsOneWidget);

    for (var i = 0; i < 260; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(find.byType(ExploreScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
