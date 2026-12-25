import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_hero.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/loved_listings.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/status_bar_shade.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';
import '../../../support/whole_words.dart';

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
    expect(find.text('10–13 Mar 2027'), findsOneWidget);
    expect(find.text('4 days'), findsOneWidget);
    expect(find.text('Tour'), findsOneWidget);
    expect(find.text('Hotel stay'), findsOneWidget);
    expect(find.text('from ₱1,299.00'), findsNWidgets(2));
    // Only the listing someone has reviewed has a rating.
    expect(find.text('4.5'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('Rated 4.5 out of 5, from 12 reviews')),
      findsOneWidget,
    );
    expect(
      api.requestsTo('GET', 'listings').single.headers,
      isNot(contains('authorization')),
    );
  });

  testWidgets('opens with a heading, and the type chips stay while scrolling', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([for (var i = 0; i < 10; i++) _item('$i')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    final heading = find.text('Explore the world together', findRichText: true);
    expect(heading.hitTestable(), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();

    expect(heading.hitTestable(), findsNothing);
    expect(
      find.widgetWithText(ChoiceChip, 'All').hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets('the heading keeps its words whole at 320 px and 200%', (
    tester,
  ) async {
    await tester.runAsync(loadAppFonts);
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api, size: const Size(320, 640), textScale: 2);
    await tester.pumpAndSettle();

    expectWholeWords(
      tester,
      find.text('Explore the world together', findRichText: true),
    );
  });

  testWidgets('the filters clear the phone\'s own buttons', (tester) async {
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api, size: const Size(400, 500));
    tester.view.viewPadding = const FakeViewPadding(bottom: 48);
    tester.view.padding = const FakeViewPadding(bottom: 48);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(TextField).last, const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(
      tester.getRect(find.widgetWithText(FilledButton, 'Show results')).bottom,
      lessThanOrEqualTo(500 - 48),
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

  testWidgets('opens on the tours, and the other chips ask for theirs', (
    tester,
  ) async {
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([_item(r.uri.queryParameters['type'] ?? 'all')]),
    );
    await pumpApp(tester, api);
    await tester.pumpAndSettle();
    final chip = find.widgetWithText(ChoiceChip, 'Tours');
    expect(tester.widget<ChoiceChip>(chip).selected, isTrue);
    expect(api.requestsTo('GET', 'listings'), hasLength(1));
    expect(find.text('Trip tour'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel stays'));
    await tester.pumpAndSettle();

    expect(lastQuery()['type'], 'hotel');
    expect(find.text('Trip hotel'), findsOneWidget);
    expect(find.text('Trip tour'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();
    expect(lastQuery(), isNot(contains('type')));
    expect(find.text('Trip all'), findsOneWidget);
  });

  testWidgets('searching looks by name or place, and clearing ends it', (
    tester,
  ) async {
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([_item(r.uri.queryParameters['search'] ?? 'all')]),
    );
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), ' Siquijor ');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(lastQuery()['search'], 'Siquijor');
    expect(lastQuery(), isNot(contains('locality')));
    expect(find.text('Trip Siquijor'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(lastQuery(), isNot(contains('search')));
    expect(find.text('Siquijor'), findsNothing);
  });

  testWidgets('searching from the hotels stays with the hotels', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel stays'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Cebu');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(lastQuery(), containsPair('type', 'hotel'));
    expect(lastQuery(), containsPair('search', 'Cebu'));
  });

  testWidgets('a search that finds nothing says what for, and can be cleared', (
    tester,
  ) async {
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([
        if (!r.uri.queryParameters.containsKey('search')) _item('all'),
      ]),
    );
    await pumpApp(tester, api, size: const Size(400, 1400));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Atlantis');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Nothing found for “Atlantis”'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Trip all'), findsOneWidget);
    expect(find.text('Atlantis'), findsNothing);
  });

  group('destinations', () {
    void places(List<(String, int)> places) => api.on('GET', 'destinations', [
      FakeReply.json(200, {
        'data': [
          for (final (name, trips) in places)
            {
              'name': name,
              'country_code': 'PH',
              'image_url': null,
              'trips': trips,
            },
        ],
      }),
    ]);

    testWidgets('a place lists its tours, and tapped again all of them', (
      tester,
    ) async {
      places([('Apo Island', 2), ('Siquijor', 1)]);
      api.answer(
        'GET',
        'listings',
        (r) =>
            listingsPage([_item(r.uri.queryParameters['locality'] ?? 'all')]),
      );
      await pumpApp(tester, api, size: const Size(400, 1400));
      await tester.pumpAndSettle();
      expect(find.text('Where we go'), findsOneWidget);
      expect(find.text('2 trips'), findsOneWidget);
      expect(find.text('1 trip'), findsOneWidget);

      await tester.tap(find.text('Apo Island'));
      await tester.pumpAndSettle();
      expect(lastQuery()['locality'], 'Apo Island');
      expect(find.text('Trips to Apo Island'), findsOneWidget);
      expect(find.text('Trip Apo Island'), findsOneWidget);
      // Still there, to pick another or go back to all.
      await tester.tap(find.text('Apo Island'));
      await tester.pumpAndSettle();
      expect(lastQuery(), isNot(contains('locality')));
      expect(find.text('Trip all'), findsOneWidget);
    });

    testWidgets('a screen reader hears which place is picked', (tester) async {
      places([('Apo Island', 2)]);
      api.on('GET', 'listings', [
        listingsPage([_item('a')]),
      ]);
      await pumpApp(tester, api, size: const Size(400, 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apo Island'));
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(find.text('Apo Island')),
        isSemantics(isButton: true, isSelected: true),
      );
    });

    testWidgets('are not shown for hotels, or while searching', (tester) async {
      places([('Apo Island', 2)]);
      api.on('GET', 'listings', [
        listingsPage([_item('a')]),
      ]);
      await pumpApp(tester, api, size: const Size(400, 1400));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel stays'));
      await tester.pumpAndSettle();
      expect(find.text('Where we go'), findsNothing);
      await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
      await tester.pumpAndSettle();
      expect(find.text('Where we go'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Cebu');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(find.text('Where we go'), findsNothing);
    });

    testWidgets('that fail or are none leave the page as it is', (
      tester,
    ) async {
      for (final reply in [
        const FakeReply.connectionError(),
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]) {
        api
          ..on('GET', 'destinations', [reply])
          ..on('GET', 'listings', [
            listingsPage([_item('a')]),
          ]);
        await pumpApp(tester, api, size: const Size(400, 1400));
        await tester.pumpAndSettle();
        expect(find.text('Where we go'), findsNothing);
        expect(find.text('Trip a'), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('long names fit a small phone at double size', (tester) async {
      places([('The Marine Sanctuary of Apo Island ' * 2, 12)]);
      api.on('GET', 'listings', [
        listingsPage([_item('a')]),
      ]);
      await pumpApp(tester, api, size: const Size(320, 900), textScale: 2);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('a place set in the filters heads the list', (tester) async {
    api.on('GET', 'listings', [
      listingsPage([_item('a')]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Place'), 'Bohol');
    await tester.tap(find.text('Show results'));
    await tester.pumpAndSettle();
    expect(find.text('Trips to Bohol'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Bohol'), findsNothing);
  });

  testWidgets('well rated listings also show in a row, best first', (
    tester,
  ) async {
    Map<String, Object?> rated(String slug, double average) => _item(slug, {
      'rating': {'average': average, 'count': 3},
    });
    api.answer(
      'GET',
      'listings',
      (r) => listingsPage([
        rated('good', 4.2),
        rated('poor', 3.1),
        rated('best', 4.9),
        rated('fine', 4),
      ]),
    );
    await pumpApp(tester, api, size: const Size(900, 1600));
    await tester.pumpAndSettle();
    final row = find.byType(LovedListings);
    double x(String slug) => tester
        .getTopLeft(find.descendant(of: row, matching: find.text('Trip $slug')))
        .dx;
    expect(x('best'), lessThan(x('good')));
    expect(x('good'), lessThan(x('fine')));
    expect(
      find.descendant(of: row, matching: find.text('Trip poor')),
      findsNothing,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel stays'));
    await tester.pumpAndSettle();
    expect(row, findsNothing);
  });

  testWidgets('the top shows the featured photos, never a visa\'s', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([
        _item('v', {'type': 'visa', 'image_url': 'https://img.example/v.jpg'}),
        _item('h', {'type': 'hotel', 'image_url': 'https://img.example/h.jpg'}),
        _item('n'),
        _item('t', {'image_url': 'https://img.example/t.jpg'}),
        _item('again', {'image_url': 'https://img.example/t.jpg'}),
      ]),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    final hero = tester.widget<ExploreHero>(find.byType(ExploreHero));
    expect(hero.photos.map((photo) => photo.path), ['/h.jpg', '/t.jpg']);
  });

  testWidgets('the photo runs behind the status bar, the words do not', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([for (var i = 0; i < 10; i++) _item('$i')]),
    ]);
    await pumpApp(tester, api);
    tester.view.padding = const FakeViewPadding(top: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 40);
    await tester.pumpAndSettle();
    final photo = find.descendant(
      of: find.byType(ExploreHero),
      matching: find.byType(ListingPhoto),
    );
    expect(tester.getRect(photo).top, 0);
    expect(tester.getRect(find.byType(BrandBar)).top, greaterThanOrEqualTo(40));

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -900));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.widgetWithText(ChoiceChip, 'All')).top,
      greaterThanOrEqualTo(40),
    );
  });

  testWidgets('scrolled words are hidden behind the status bar', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([for (var i = 0; i < 10; i++) _item('$i')]),
    ]);
    await pumpApp(tester, api);
    tester.view.padding = const FakeViewPadding(top: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 40);
    await tester.pumpAndSettle();
    final shade = find.descendant(
      of: find.byType(StatusBarShade),
      matching: find.byType(CustomPaint),
    );
    expect(shade, paintsNothing, reason: 'the photo shows whole at the top');

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -120));
    await tester.pumpAndSettle();

    // Its own top has scrolled away by as much as the strip has moved down.
    final top = tester.getRect(shade).top;
    expect(top, lessThan(-60));
    expect(
      shade,
      paints..rect(
        rect: Rect.fromLTWH(0, -top, 400, 40),
        color: AppPalette.dark.paper,
      ),
    );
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

    expect(lastQuery(), {'type': 'tour', 'sort': 'newest'});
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

  testWidgets('pulling down without a connection keeps the list', (
    tester,
  ) async {
    api.on('GET', 'listings', [
      listingsPage([_item('old')]),
      const FakeReply.connectionError(),
    ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.fling(find.text('Trip old'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Trip old'), findsOneWidget);
    expect(
      find.text("You're offline. Check your connection and try again."),
      findsOneWidget,
    );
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
