import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/catalog/data/map_stop.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_map.dart';
import 'package:dgte_degrees/features/catalog/presentation/map_tiles_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/blank_tiles.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

void main() {
  late List<Uri> opened;

  late List<BlankTiles> maps;

  setUp(() {
    opened = [];
    maps = [];
  });

  /// Opens a tour with these [route] points, and its stops from the fixture.
  Future<void> open(
    WidgetTester tester,
    List<Map<String, Object?>>? route, {
    Size size = const Size(400, 3000),
  }) async {
    final tour = fixture('catalog/tour.json')! as Map<String, Object?>;
    final slug = tour['slug']! as String;
    final api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'listings/$slug', [
        FakeReply.json(200, {
          'data': {
            ...tour,
            'departs_on': '2027-03-01',
            'returns_on': '2027-03-12',
            'itinerary': {
              ...tour['itinerary']! as Map<String, Object?>,
              'route': route,
            },
          },
        }),
      ])
      ..on('GET', 'listings/$slug/availability', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    final container = await pumpApp(
      tester,
      api,
      size: size,
      opened: opened,
      maps: maps,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/explore/$slug');
    await tester.pumpAndSettle();
  }

  Map<String, Object?> point(int sequence, double latitude, double longitude) =>
      {'sequence': sequence, 'latitude': latitude, 'longitude': longitude};

  Finder onMap(String label) =>
      find.descendant(of: find.byType(ListingMap), matching: find.text(label));

  testWidgets('a tour shows its stops, numbered, above the list', (
    tester,
  ) async {
    await open(tester, [
      point(1, 35.6762, 139.6503),
      point(2, 43.0618, 141.3545),
      point(3, 26.2124, 127.6809),
    ]);

    for (final number in ['1', '2', '3']) {
      expect(onMap(number), findsOneWidget);
    }
    // North is up: stop 2 is the northernmost, stop 3 the southernmost.
    expect(
      tester.getCenter(onMap('2')).dy,
      lessThan(tester.getCenter(onMap('3')).dy),
    );
    expect(
      tester.getRect(find.byType(ListingMap)).bottom,
      lessThan(tester.getRect(find.textContaining('Tokyo').last).top),
    );
  });

  testWidgets('a plan without the map still lists the stops', (tester) async {
    await open(tester, null);

    expect(find.byType(ListingMap), findsNothing);
    expect(find.textContaining('Tokyo'), findsWidgets);
  });

  testWidgets('stops at the same place share a marker', (tester) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 9.1988, 123.5952),
      point(3, 9.3068, 123.3054),
    ]);

    expect(onMap('1, 3'), findsOneWidget);
    expect(onMap('2'), findsOneWidget);
  });

  testWidgets('a point that is no stop, or not on the globe, is left out', (
    tester,
  ) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 123.3054, 9.3068),
      point(9, 9.1988, 123.5952),
    ]);
    expect(onMap('1'), findsOneWidget);
    expect(onMap('2'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await open(tester, [point(9, 9.1988, 123.5952)]);
    expect(find.byType(ListingMap), findsNothing);
  });

  testWidgets('credits OpenStreetMap, with a link that covers no stop', (
    tester,
  ) async {
    await open(tester, [point(1, 9.3068, 123.3054)]);

    final credit = tester.getRect(
      find.ancestor(
        of: find.text('© OpenStreetMap contributors'),
        matching: find.byType(TextButton),
      ),
    );
    expect(
      credit.top,
      greaterThanOrEqualTo(tester.getRect(find.byType(FlutterMap)).bottom),
    );
    expect(credit.height, greaterThanOrEqualTo(48));

    await tester.tap(find.text('© OpenStreetMap contributors'));

    expect(opened, [Uri.parse('https://www.openstreetmap.org/copyright')]);
  });

  testWidgets('the map opens on the tour, never loading another place', (
    tester,
  ) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 9.1988, 123.5952),
    ]);

    final asked = maps.single.asked;
    expect(asked, isNotEmpty);
    expect(asked.map((tile) => tile.z).toSet(), hasLength(1));
  });

  testWidgets('stops a short walk apart do not cover each other', (
    tester,
  ) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 9.3098, 123.3084),
    ]);

    expect(
      (tester.getCenter(onMap('1')) - tester.getCenter(onMap('2'))).distance,
      greaterThan(48),
    );
  });

  testWidgets('each map has its own tiles, so closing one spares the other', (
    tester,
  ) async {
    const place = LatLng(9.3068, 123.3054);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          mapTilesProvider.overrideWithValue(() {
            final tiles = BlankTiles();
            maps.add(tiles);
            return tiles;
          }),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: buildAppTheme(builtInBranding, Brightness.light),
          home: ListView(
            children: const [
              ListingMap(
                stops: [
                  MapStop(place: place, numbers: [1]),
                ],
              ),
              ListingMap(
                stops: [
                  MapStop(place: place, numbers: [1]),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    expect(maps, hasLength(2));
  });

  testWidgets('two fingers move the map, not the page', (tester) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 9.1988, 123.5952),
    ], size: const Size(400, 800));
    final map = find.byType(FlutterMap);
    await tester.scrollUntilVisible(
      map,
      300,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final page = tester.getTopLeft(map).dy;
    final marker = tester.getCenter(onMap('1')).dy;

    final center = tester.getCenter(map);
    final fingers = [
      await tester.startGesture(center - const Offset(50, 0), pointer: 7),
      await tester.startGesture(center + const Offset(50, 0), pointer: 8),
    ];
    // Fingers land before they move.
    await tester.pump(const Duration(milliseconds: 16));
    for (var i = 0; i < 10; i++) {
      for (final finger in fingers) {
        await finger.moveBy(const Offset(0, 10));
      }
      await tester.pump(const Duration(milliseconds: 16));
    }
    for (final finger in fingers) {
      await finger.up();
    }
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(map).dy, page);
    expect(tester.getCenter(onMap('1')).dy, greaterThan(marker + 40));

    // The page scrolls again afterwards.
    await tester.drag(map, const Offset(0, 120));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(map).dy, greaterThan(page + 80));
  });

  testWidgets('one finger over the map scrolls the page, not the map', (
    tester,
  ) async {
    await open(tester, [
      point(1, 9.3068, 123.3054),
      point(2, 9.1988, 123.5952),
    ], size: const Size(400, 800));
    await tester.scrollUntilVisible(
      find.byType(FlutterMap),
      300,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final before = tester.getTopLeft(find.byType(FlutterMap)).dy;

    await tester.drag(find.byType(FlutterMap), const Offset(0, 120));
    await tester.pumpAndSettle();

    expect(
      tester.getTopLeft(find.byType(FlutterMap)).dy,
      greaterThan(before + 80),
    );
  });
}
