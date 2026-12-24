import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/catalog_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';
import '../../../support/wishlist_replies.dart';

final _save = find.byTooltip('Save Trip a');
final _unsave = find.byTooltip('Remove Trip a from saved trips');

void main() {
  late FakeApi api;
  late ProviderContainer container;

  setUp(
    () => api = FakeApi()
      ..on('GET', 'listings', [
        listingsPage([listingItem('a')]),
      ])
      ..on('GET', 'wishlist', [wishlistReply([])])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'wishlist', [savedReply('a')])
      ..on('DELETE', 'wishlist/a', [const FakeReply.text(204, '')]),
  );

  Future<void> open(
    WidgetTester tester, {
    String? token = 't1',
    List<String> features = const ['catalog', 'reviews'],
    bool readOnly = false,
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      token: token,
      features: features,
      readOnly: readOnly,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
  }

  int saves() => api.requestsTo('POST', 'wishlist').length;
  int removals() => api.requestsTo('DELETE', 'wishlist/a').length;

  testWidgets('the heart shows what is saved', (tester) async {
    api.on('GET', 'wishlist', [
      wishlistReply(['a']),
    ]);
    await open(tester);
    expect(_unsave, findsOneWidget);
    expect(_save, findsNothing);
  });

  for (final scale in [1.0, 1.3]) {
    testWidgets('the heart covers no words under a short name, at $scale', (
      tester,
    ) async {
      await tester.runAsync(loadAppFonts);
      const summary = 'A boulevard-front hotel in the middle of the city.';
      api.on('GET', 'listings', [
        listingsPage([
          listingItem('a', {'summary': summary, 'departs_on': null}),
        ]),
      ]);
      await open(tester, textScale: scale);

      // The round background is what hides words, not the larger area that takes taps.
      final circle = find
          .ancestor(
            of: find.byIcon(Icons.favorite_border),
            matching: find.byType(Material),
          )
          .first;
      expect(
        tester.getRect(find.text(summary)).top,
        greaterThanOrEqualTo(tester.getRect(circle).bottom),
      );
    });
  }

  testWidgets('the heart saves at once, and again takes it off', (
    tester,
  ) async {
    final answer = Completer<void>();
    api.hold('POST', 'wishlist', answer.future);
    await open(tester);

    await tester.tap(_save);
    await tester.pump();
    expect(_unsave, findsOneWidget);
    answer.complete();
    await tester.pumpAndSettle();
    expect(api.requestsTo('POST', 'wishlist').single.data, {'listing': 'a'});

    await tester.tap(_unsave);
    await tester.pumpAndSettle();
    expect(_save, findsOneWidget);
    expect(removals(), 1);
    // The heart is not the card: its page did not open.
    expect(find.byType(BackButton), findsNothing);
  });

  testWidgets('the last of two quick taps wins', (tester) async {
    final answer = Completer<void>();
    api.hold('POST', 'wishlist', answer.future);
    await open(tester);

    await tester.tap(_save);
    await tester.pump();
    await tester.tap(_unsave);
    await tester.pump();
    expect(_save, findsOneWidget);
    expect(removals(), 0);
    answer.complete();
    await tester.pumpAndSettle();

    expect(_save, findsOneWidget);
    expect(saves(), 1);
    expect(removals(), 1);
  });

  testWidgets('a save that fails puts the heart back and says why', (
    tester,
  ) async {
    api.on('POST', 'wishlist', [
      const FakeReply.connectionError(),
      savedReply('a'),
    ]);
    await open(tester);

    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(_save, findsOneWidget);
    expect(find.textContaining("You're offline"), findsOneWidget);

    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(_unsave, findsOneWidget);
  });

  testWidgets('a heart works though the saved trips could not be read', (
    tester,
  ) async {
    api.on('GET', 'wishlist', [
      const FakeReply.connectionError(),
      wishlistReply([]),
    ]);
    await open(tester);

    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(_unsave, findsOneWidget);
    expect(saves(), 1);
  });

  testWidgets('a guest signs in, then the trip is saved', (tester) async {
    api
      ..on('POST', 'auth/login', [signedInReply()])
      ..on('GET', 'wishlist', [
        wishlistReply([]),
        wishlistReply(['a']),
      ]);
    await open(tester, token: null);
    expect(api.requestsTo('GET', 'wishlist'), isEmpty);

    await tester.tap(_save);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'bea@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(_unsave, findsOneWidget);
    expect(find.text('Trip a is in your saved trips.'), findsOneWidget);
    expect(api.requestsTo('POST', 'wishlist').single.data, {'listing': 'a'});
  });

  testWidgets('a guest who gives up saves nothing, now or later', (
    tester,
  ) async {
    await open(tester, token: null);
    await tester.tap(_save);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(_save, findsOneWidget);

    unawaited(
      container.read(sessionControllerProvider.notifier).signedIn('t2'),
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    expect(saves(), 0);
  });

  testWidgets('the next customer sees only their own hearts', (tester) async {
    api.on('GET', 'wishlist', [
      wishlistReply(['a']),
      wishlistReply([]),
    ]);
    await open(tester);
    expect(_unsave, findsOneWidget);

    unawaited(
      container.read(sessionControllerProvider.notifier).signedIn('t2'),
    );
    await tester.pumpAndSettle();
    expect(_save, findsOneWidget);
  });

  testWidgets('no hearts without reviews in the plan', (tester) async {
    await open(tester, features: const ['catalog']);
    expect(find.text('Trip a'), findsOneWidget);
    expect(_save, findsNothing);
    expect(api.requestsTo('GET', 'wishlist'), isEmpty);
  });

  testWidgets('a read-only agency shows the heart, but takes no taps', (
    tester,
  ) async {
    await open(tester, readOnly: true);
    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(saves(), 0);
    expect(_save, findsOneWidget);
  });

  testWidgets('the best rated photos and the trip page have the heart too', (
    tester,
  ) async {
    api
      ..on('GET', 'listings', [
        listingsPage([listingItem('a'), listingItem('b'), listingItem('c')]),
      ])
      ..on('GET', 'listings/a', [
        FakeReply.json(200, {
          'data': {
            ...fixture('catalog/tour.json')! as Map<String, Object?>,
            'slug': 'a',
            'name': 'Trip a',
            'image_url': null,
          },
        }),
      ])
      ..on('GET', 'listings/a/availability', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    await open(tester, size: const Size(400, 1800));
    expect(_save, findsNWidgets(2));

    container.read(appRouterProvider).go('/explore/a');
    await tester.pumpAndSettle();
    await tester.tap(_save);
    await tester.pumpAndSettle();
    expect(_unsave, findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(_unsave, findsNWidgets(2));
  });
}
