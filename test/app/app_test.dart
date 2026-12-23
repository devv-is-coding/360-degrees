import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_config_fixture.dart';
import '../support/fake_api.dart';
import '../support/memory_app_config_cache.dart';
import '../support/memory_token_store.dart';
import '../support/pump_app.dart';
import '../support/real_fonts.dart';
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

  testWidgets('broken branding never keeps the customer out', (tester) async {
    await startApp(tester, [
      config({
        'branding': {'display_name': null, 'primary_color': 'red-ish'},
      }),
    ]);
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
      find.descendant(of: bar, matching: find.text('Alerts')),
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

  testWidgets('tab names stay on one line at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 780);
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await startApp(tester, [config()]);
    await tester.pumpAndSettle();

    final names = find.descendant(
      of: find.byType(NavigationBar),
      matching: find.byType(RichText),
    );
    final heights = {
      for (final name in names.evaluate())
        if ((name.widget as RichText).text.toPlainText().length > 1)
          name.size!.height,
    };
    expect(heights.single, lessThan(40), reason: 'one line each');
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

    container.read(appRouterProvider).go(AppRoute.notifications.path);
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

  group('under a status bar', () {
    const statusBar = 50.0;
    const headerGap = 16.0;

    void showStatusBar(WidgetTester tester) {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(400, 900);
      tester.view.padding = const FakeViewPadding(top: statusBar);
      addTearDown(tester.view.reset);
    }

    testWidgets('home leaves room for it once', (tester) async {
      showStatusBar(tester);
      await startApp(tester, [config()]);
      await tester.pumpAndSettle();

      expect(tester.getRect(find.byType(BrandBar)).top, statusBar + headerGap);
    });

    testWidgets('the read-only notice takes the room instead of the screen', (
      tester,
    ) async {
      showStatusBar(tester);
      await startApp(tester, [
        config({
          'agency': {
            'name': 'Dumaguete Branch',
            'status': 'suspended',
            'read_only': true,
            'notice': 'The agency is suspended.',
          },
        }),
      ]);
      await tester.pumpAndSettle();

      final notice = tester.getRect(find.byType(ReadOnlyBanner));
      final heading = tester.getRect(find.byType(BrandBar));
      expect(notice.top, 0);
      expect(
        tester.getTopLeft(find.text('The agency is suspended.')).dy,
        greaterThan(statusBar),
      );
      expect(heading.top, notice.bottom + headerGap);
    });
  });
}
