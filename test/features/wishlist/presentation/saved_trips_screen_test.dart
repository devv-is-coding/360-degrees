import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';
import '../../../support/wishlist_replies.dart';

void main() {
  late FakeApi api;
  late ProviderContainer container;

  setUp(
    () => api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()])
      ..on('GET', 'wishlist', [
        wishlistReply(['a', 'b']),
      ])
      ..on('POST', 'wishlist', [savedReply('a')])
      ..on('DELETE', 'wishlist/a', [const FakeReply.text(204, '')]),
  );

  Future<void> open(
    WidgetTester tester, {
    List<String> features = const ['catalog', 'reviews'],
    Size size = const Size(400, 900),
    double textScale = 1,
    String? path = '/account/saved',
  }) async {
    container = await pumpApp(
      tester,
      api,
      token: 't1',
      features: features,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go(path ?? '/account');
    await tester.pump();
    await tester.pump();
  }

  testWidgets('opens from the account, loading first', (tester) async {
    final answer = Completer<void>();
    api.hold('GET', 'wishlist', answer.future);
    await open(tester, path: null);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved trips'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    answer.complete();
    await tester.pumpAndSettle();
    expect(find.byType(ListingCard), findsNWidgets(2));
  });

  testWidgets('the account has no row for it without reviews in the plan', (
    tester,
  ) async {
    await open(tester, path: null, features: const ['catalog']);
    await tester.pumpAndSettle();
    expect(find.text('Saved trips'), findsNothing);
  });

  testWidgets('a trip taken off can be put back', (tester) async {
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove Trip a from saved trips'));
    await tester.pumpAndSettle();
    expect(find.text('Trip a'), findsNothing);
    expect(find.text('Trip b'), findsOneWidget);
    expect(api.requestsTo('DELETE', 'wishlist/a'), hasLength(1));

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Trip a'), findsOneWidget);
    expect(api.requestsTo('POST', 'wishlist'), hasLength(1));
  });

  testWidgets('one that could not be taken off returns to its place', (
    tester,
  ) async {
    api
      ..on('GET', 'wishlist', [
        wishlistReply(['b', 'a']),
      ])
      ..on('DELETE', 'wishlist/a', [const FakeReply.connectionError()]);
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove Trip a from saved trips'));
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('Trip b')).dy,
      lessThan(tester.getTopLeft(find.text('Trip a')).dy),
    );
    expect(find.text('Undo'), findsNothing);
    expect(find.textContaining("You're offline"), findsOneWidget);
  });

  testWidgets('an empty list says how to fill it', (tester) async {
    api.on('GET', 'wishlist', [wishlistReply([])]);
    await open(tester);
    await tester.pumpAndSettle();
    expect(find.text('No saved trips yet'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Find a trip'));
    await tester.pumpAndSettle();
    expect(
      container.read(appRouterProvider).routeInformationProvider.value.uri.path,
      '/explore',
    );
  });

  testWidgets('a failure can be tried again', (tester) async {
    api.on('GET', 'wishlist', [
      const FakeReply.connectionError(),
      wishlistReply(['a']),
    ]);
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Trip a'), findsOneWidget);
  });

  testWidgets('a trip opens, and back returns to the list', (tester) async {
    api
      ..on('GET', 'listings/a', [
        FakeReply.json(200, {
          'data': {
            ...fixture('catalog/tour.json')! as Map<String, Object?>,
            'slug': 'a',
          },
        }),
      ])
      ..on('GET', 'listings/a/availability', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Trip a'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Japan Discovery'), findsWidgets);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Trip b'), findsOneWidget);
  });

  testWidgets('fits a small phone at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    await open(tester, size: const Size(320, 640), textScale: 2);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Trip a'), findsOneWidget);
  });
}
