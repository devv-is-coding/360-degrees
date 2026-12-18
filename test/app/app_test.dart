import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_config_fixture.dart';
import '../support/fake_api.dart';
import '../support/memory_app_config_cache.dart';
import '../support/memory_token_store.dart';
import '../support/pump_app.dart';
import '../support/test_container.dart';

const unavailable = FakeReply.json(503, {
  'error': {'code': 'unavailable', 'message': 'Try again shortly.'},
});

FakeReply config([Map<String, Object?> changes = const {}]) =>
    FakeReply.json(200, {'data': appConfigDataWith(changes)});

Future<ProviderContainer> startApp(
  WidgetTester tester,
  List<FakeReply> appConfigReplies, {
  String? token,
}) async {
  final api = FakeApi()
    ..on('GET', 'app-config', appConfigReplies)
    ..on('GET', 'listings', [listingsPage([])]);
  final container = testContainer(
    overrides: [
      appEnvironmentProvider.overrideWithValue(
        AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          isRelease: true,
        ),
      ),
      tokenStoreProvider.overrideWithValue(MemoryTokenStore(token)),
      appConfigCacheProvider.overrideWithValue(MemoryAppConfigCache()),
    ],
  );
  container.read(dioProvider).httpClientAdapter = api;
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const App()),
  );
  return container;
}

String location(ProviderContainer container) =>
    container.read(appRouterProvider).routeInformationProvider.value.uri.path;

void main() {
  testWidgets('startup shows loading then home', (tester) async {
    await startApp(tester, [config()]);

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    final theme = Theme.of(tester.element(find.byType(NavigationBar)));
    expect(theme.colorScheme.primary, const Color(0xFF0E7490));
  });

  testWidgets('startup 503 shows retry', (tester) async {
    await startApp(tester, [unavailable, config()]);
    await tester.pumpAndSettle();

    expect(find.text('Try again shortly.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('startup offline without a cache shows the offline message', (
    tester,
  ) async {
    await startApp(tester, [const FakeReply.connectionError(), config()]);
    await tester.pumpAndSettle();

    expect(
      find.text("You're offline. Check your connection and try again."),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('home tabs follow features', (tester) async {
    await startApp(tester, [
      config({
        'features': ['catalog', 'notifications'],
      }),
    ]);
    await tester.pumpAndSettle();

    final bar = find.byType(NavigationBar);
    expect(
      find.descendant(of: bar, matching: find.text('Explore')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: bar, matching: find.text('Notifications')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: bar, matching: find.text('Account')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: bar, matching: find.text('Bookings')),
      findsNothing,
    );
  });

  testWidgets('tapping a tab opens it', (tester) async {
    final container = await startApp(tester, [config()], token: 't1');
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Account'),
      ),
    );
    await tester.pumpAndSettle();

    expect(location(container), AppRoute.account.path);
  });

  testWidgets('hidden feature route redirects home', (tester) async {
    final container = await startApp(tester, [
      config({
        'features': ['catalog'],
      }),
    ], token: 't1');
    await tester.pumpAndSettle();

    container.read(appRouterProvider).go(AppRoute.bookings.path);
    await tester.pumpAndSettle();

    expect(location(container), AppRoute.explore.path);
  });

  testWidgets('a token-only tab while signed out opens sign-in', (
    tester,
  ) async {
    final container = await startApp(tester, [config()]);
    await tester.pumpAndSettle();

    container.read(appRouterProvider).go(AppRoute.bookings.path);
    await tester.pumpAndSettle();

    expect(location(container), AppRoute.signIn.path);
    expect(find.text('Sign in'), findsWidgets);
  });

  testWidgets('read-only notice shows on home', (tester) async {
    await startApp(tester, [
      config({
        'agency': {
          'name': 'Dumaguete Branch',
          'status': 'suspended',
          'read_only': true,
          'notice':
              'The agency is suspended. You can still read your bookings.',
        },
      }),
    ]);
    await tester.pumpAndSettle();

    expect(
      find.text('The agency is suspended. You can still read your bookings.'),
      findsOneWidget,
    );
  });
}
