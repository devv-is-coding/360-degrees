import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/app_config_fixture.dart';
import '../support/fake_api.dart';
import '../support/memory_app_config_cache.dart';
import '../support/pump_app.dart';

void main() {
  FakeReply config(List<String> features) => FakeReply.json(200, {
    'data': appConfigDataWith({'features': features}),
  });

  void leaveAndReturn(WidgetTester tester) {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
  }

  testWidgets('coming back to the app reads the plan again', (tester) async {
    final api = FakeApi()..on('GET', 'listings', [listingsPage([])]);
    await pumpApp(tester, api, features: const ['catalog']);
    await tester.pumpAndSettle();
    expect(find.text('Bookings'), findsNothing);

    api.on('GET', 'app-config', [
      config(['catalog', 'bookings']),
    ]);
    leaveAndReturn(tester);
    await tester.pumpAndSettle();

    expect(find.text('Bookings'), findsOneWidget);
  });

  testWidgets('coming back without a connection changes nothing', (
    tester,
  ) async {
    final api = FakeApi()..on('GET', 'listings', [listingsPage([])]);
    await pumpApp(tester, api, features: const ['catalog', 'bookings']);
    await tester.pumpAndSettle();

    api.on('GET', 'app-config', [
      const FakeReply.json(503, {
        'error': {'code': 'unavailable', 'message': 'Try again shortly.'},
      }),
    ]);
    leaveAndReturn(tester);
    await tester.pumpAndSettle();

    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Try again shortly.'), findsNothing);
  });

  testWidgets('an app opened offline catches up once it is online', (
    tester,
  ) async {
    final cache = MemoryAppConfigCache()
      ..json = jsonEncode(
        appConfigDataWith({
          'features': ['catalog'],
        }),
      );
    final api = FakeApi()..on('GET', 'listings', [listingsPage([])]);
    await pumpApp(
      tester,
      api,
      configCache: cache,
      appConfig: [
        const FakeReply.connectionError(),
        // The connection is back before the server is.
        const FakeReply.text(502, 'Bad gateway'),
        config(['catalog', 'bookings']),
      ],
    );
    await tester.pumpAndSettle();
    expect(find.text('Bookings'), findsNothing);

    for (var i = 0; i < 2; i++) {
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();
    }

    expect(find.text('Bookings'), findsOneWidget);
    // Online again: it stops asking.
    final asked = api.requestsTo('GET', 'app-config').length;
    await tester.pump(const Duration(minutes: 5));
    expect(api.requestsTo('GET', 'app-config'), hasLength(asked));
  });
}
