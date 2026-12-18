import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

const _next = 'https://dumaguete.devv-travels.world/api/v1/listings?page=2';

Map<String, Object?> _item(
  String slug, [
  Map<String, Object?> changes = const {},
]) => {
  ...fixture('catalog/listing.json')! as Map<String, Object?>,
  'slug': slug,
  'name': 'Trip $slug',
  'image_url': null,
  ...changes,
};

void main() {
  late FakeApi api;

  setUp(() => api = FakeApi());

  Map<String, Object?> lastQuery() =>
      api.requestsTo('GET', 'listings').last.uri.queryParameters;

  testWidgets('shows the listings the API sends, to a guest', (tester) async {
    api.on('GET', 'listings', [
      listingsPage([
        _item('a'),
        _item('b', {
          'type': 'hotel',
          'departs_on': null,
          'returns_on': null,
          'rating': {'average': null, 'count': 0},
        }),
      ]),
    ]);
    await pumpApp(tester, api, size: const Size(400, 1400));
    await tester.pumpAndSettle();

    expect(find.byType(ListingCard), findsNWidgets(2));
    expect(find.text('Trip a'), findsOneWidget);
    expect(find.text('Tour · 10–13 Mar 2027'), findsOneWidget);
    expect(find.text('Hotel stay'), findsOneWidget);
    expect(find.text('from ₱1,299.00'), findsNWidgets(2));
    // Only the listing someone has reviewed has a rating.
    expect(find.text('4.5 (12)'), findsOneWidget);
    expect(
      api.requestsTo('GET', 'listings').single.headers,
      isNot(contains('authorization')),
    );
  });

  testWidgets('a listing with every optional value null still shows', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([
        _item('a', {
          'summary': null,
          'from_price': null,
          'rating': {'average': null, 'count': 0},
          'departs_on': null,
          'returns_on': null,
        }),
      ]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    expect(find.text('Trip a'), findsOneWidget);
    expect(find.textContaining('from'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a failure shows its message, and trying again loads', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      const FakeReply.connectionError(),
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    expect(
      find.text("You're offline. Check your connection and try again."),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Trip a'), findsOneWidget);
  });

  testWidgets('an agency with no listings says so', (tester) async {
    api.on('GET', 'listings', [listingsPage([])]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    expect(find.text('Nothing here yet'), findsOneWidget);
    expect(find.text('Clear filters'), findsNothing);
  });

  testWidgets('a type chip asks for that type only', (tester) async {
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([_item(r.uri.queryParameters['type'] ?? 'all')]),
    );
    await pumpApp(tester, api);
    await tester.pumpAndSettle();
    expect(find.text('Trip all'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel stays'));
    await tester.pumpAndSettle();

    expect(lastQuery()['type'], 'hotel');
    expect(find.text('Trip hotel'), findsOneWidget);
    expect(find.text('Trip all'), findsNothing);
  });

  testWidgets('sorting asks for that order', (tester) async {
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Sort'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Highest price').last);
    await tester.pumpAndSettle();

    expect(lastQuery()['sort'], '-price');
  });

  testWidgets('filters go out in centavos, and can be cleared', (tester) async {
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([
        if (!r.uri.queryParameters.containsKey('min_price')) _item('a'),
      ]),
    );
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Lowest price'),
      '1199',
    );
    await tester.enterText(find.widgetWithText(TextField, 'Place'), ' Cebu ');
    await tester.tap(find.text('Show results'));
    await tester.pumpAndSettle();

    expect(lastQuery()['min_price'], '119900');
    expect(lastQuery(), isNot(contains('max_price')));
    expect(lastQuery()['locality'], 'Cebu');
    expect(find.text('Nothing matches these filters'), findsOneWidget);

    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();

    expect(lastQuery(), {'sort': 'newest'});
    expect(find.text('Trip a'), findsOneWidget);
  });

  testWidgets('a lowest price above the highest is caught before asking', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Lowest price'),
      '500',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Highest price'),
      '100',
    );
    await tester.tap(find.text('Show results'));
    await tester.pumpAndSettle();

    expect(find.text('Must be at least the lowest price'), findsOneWidget);
    expect(api.requestsTo('GET', 'listings'), hasLength(1));
  });

  testWidgets('scrolling follows the next link until there is none', (
    tester,
  ) async {
    api.answer('GET', 'listings', (r) {
      final second = r.uri.queryParameters['page'] == '2';
      return listingsPage([
        for (var i = 0; i < 8; i++) _item(second ? 'n$i' : 'f$i'),
      ], next: second ? null : _next);
    });
    await pumpApp(tester, api);
    await tester.pumpAndSettle();
    expect(api.requestsTo('GET', 'listings'), hasLength(1));

    await tester.scrollUntilVisible(
      find.text('Trip n7'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Trip n7'), findsOneWidget);
    expect(api.requestsTo('GET', 'listings'), hasLength(2));
    expect(api.requestsTo('GET', 'listings').last.uri.toString(), _next);
  });

  testWidgets('a listing that moved to the next page shows once', (
    tester,
  ) async {
    api.answer('GET', 'listings', (r) {
      final second = r.uri.queryParameters['page'] == '2';
      return listingsPage(
        second ? [_item('a'), _item('b')] : [_item('a')],
        next: second ? null : _next,
      );
    });
    await pumpApp(tester, api, size: const Size(400, 2000));
    await tester.pumpAndSettle();

    // One card does not fill the screen, so the next page loads without a scroll.
    expect(find.text('Trip a'), findsOneWidget);
    expect(find.text('Trip b'), findsOneWidget);
  });

  testWidgets('a next page that fails keeps the list and offers a retry', (
    tester,
  ) async {
    var failed = false;
    api.answer('GET', 'listings', (r) {
      if (r.uri.queryParameters['page'] != '2') {
        return listingsPage([_item('a')], next: _next);
      }
      if (failed) return listingsPage([_item('b')]);
      failed = true;
      return const FakeReply.connectionError();
    });
    await pumpApp(tester, api, size: const Size(400, 2000));
    await tester.pumpAndSettle();

    expect(find.text('Trip a'), findsOneWidget);
    // It waits for the customer instead of asking again and again.
    expect(api.requestsTo('GET', 'listings'), hasLength(2));
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Trip b'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('pulling down asks again', (tester) async {
    api.on('GET', 'listings', [
      listingsPage([_item('old')]),
      listingsPage([_item('new')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.fling(find.text('Trip old'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Trip new'), findsOneWidget);
    expect(find.text('Trip old'), findsNothing);
  });

  testWidgets('without the catalog feature nothing is asked for', (
    tester,
  ) async {
    await pumpApp(tester, api, features: ['notifications']);
    await tester.pumpAndSettle();

    expect(find.text('Explore'), findsNothing);
    expect(api.requestsTo('GET', 'listings'), isEmpty);
  });

  testWidgets('long text on a small screen at double size fits', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([
        _item('a', {'name': 'Long name ' * 20, 'summary': 'Words ' * 200}),
      ]),
    ]);
    await pumpApp(tester, api, size: const Size(320, 640), textScale: 2);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
