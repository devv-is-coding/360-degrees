import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

Map<String, Object?> _details(
  String name, [
  Map<String, Object?> changes = const {},
]) => {...fixture('catalog/$name.json')! as Map<String, Object?>, ...changes};

/// A tour that has not left yet on the tests' day.
Map<String, Object?> _tour() =>
    _details('tour', {'departs_on': '2027-03-01', 'returns_on': '2027-03-12'});

void main() {
  late FakeApi api;
  late List<Uri> opened;

  setUp(() {
    api = FakeApi();
    opened = [];
  });

  /// Opens the listing page of [details], on a screen tall enough to show all of it.
  Future<void> open(
    WidgetTester tester,
    Map<String, Object?> details, {
    List<String> features = const ['catalog', 'inventory'],
    List<FakeReply>? availability,
    Size size = const Size(400, 3000),
    double textScale = 1,
  }) async {
    final slug = details['slug']! as String;
    api
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'listings/$slug', [
        FakeReply.json(200, {'data': details}),
      ])
      ..on(
        'GET',
        'listings/$slug/availability',
        availability ??
            [
              const FakeReply.json(200, {'data': <Object?>[]}),
            ],
      );
    final container = await pumpApp(
      tester,
      api,
      features: features,
      size: size,
      textScale: textScale,
      opened: opened,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/explore/$slug');
    await tester.pumpAndSettle();
  }

  testWidgets('a card opens its listing, and back returns to the list', (
    tester,
  ) async {
    api
      ..on('GET', 'listings', [
        listingsPage([_details('hotel')]),
      ])
      ..on('GET', 'listings/hotel-palwa', [
        FakeReply.json(200, {'data': _details('hotel')}),
      ]);
    await pumpApp(tester, api);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hotel Palwa Dumaguete'));
    await tester.pumpAndSettle();
    expect(api.requestsTo('GET', 'listings/hotel-palwa'), hasLength(1));
    expect(find.byType(BackButton), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Filters'), findsOneWidget);
  });

  testWidgets('a hotel shows its facts, rooms, amenities and reviews', (
    tester,
  ) async {
    await open(tester, _details('hotel'));

    expect(find.text('Check in from 2:00 PM'), findsOneWidget);
    expect(find.text('Check out by 12:00 PM'), findsOneWidget);
    expect(find.text('Up to 2 adults'), findsOneWidget);
    expect(find.text('Breakfast included'), findsOneWidget);
    expect(find.text('Room 101'), findsOneWidget);
    expect(find.text('₱199.00 a night'), findsOneWidget);
    expect(find.text('Martina Larry Kassulke'), findsOneWidget);
    expect(
      find.text('Hokkaido in December was extraordinary.'),
      findsOneWidget,
    );
  });

  testWidgets('a tour shows its facts, what it includes and its stops', (
    tester,
  ) async {
    await open(tester, _tour());

    expect(find.text('1–12 Mar 2027'), findsOneWidget);
    expect(find.text('Meet at NAIA Terminal 3, Manila'), findsOneWidget);
    expect(find.text('20 kg of baggage'), findsOneWidget);
    expect(find.text('Up to 4 adults and 2 kids'), findsOneWidget);
    expect(find.text('Daily breakfast'), findsOneWidget);
    expect(find.text('Hokkaido, JP'), findsOneWidget);
    expect(find.text('5–8 Dec 2026'), findsOneWidget);
    expect(find.text('₱499.00'), findsOneWidget);
  });

  testWidgets('a visa shows its times and papers, and asks for no dates', (
    tester,
  ) async {
    await open(tester, _details('visa'));

    expect(find.text('Ready in 5–10 days'), findsOneWidget);
    expect(find.text('Valid for 90 days'), findsOneWidget);
    expect(find.text('Proof of funds'), findsOneWidget);
    expect(find.text('Check dates'), findsNothing);
    expect(api.requestsTo('GET', 'listings/japan-evisa/availability'), isEmpty);
  });

  testWidgets('a listing with nothing optional still shows', (tester) async {
    for (final name in ['tour', 'hotel', 'visa']) {
      await open(
        tester,
        _details(name, {
          'summary': null,
          'description': null,
          'from_price': null,
          'image_url': null,
          'departs_on': null,
          'returns_on': null,
          'profile': null,
          'options': <Object?>[],
          'media': <Object?>[],
          'reviews': <Object?>[],
          'itinerary': null,
        }),
      );

      expect(tester.takeException(), isNull, reason: name);
      expect(find.text(_details(name)['name']! as String), findsWidgets);
    }
  });

  testWidgets('a listing that is gone shows the API message', (tester) async {
    api
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'listings/gone', [
        const FakeReply.json(404, {
          'error': {'code': 'not_found', 'message': 'Not found.'},
        }),
      ]);
    final container = await pumpApp(tester, api);
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/explore/gone');
    await tester.pumpAndSettle();

    expect(find.text('Not found.'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('videos and documents open outside; unknown media is left out', (
    tester,
  ) async {
    Map<String, Object?> media(String type, String? description) => {
      'url': 'https://files.example.com/$type',
      'type': type,
      'description': description,
      'featured': false,
    };
    await open(
      tester,
      _details('visa', {
        'media': [
          media('video', 'How it works'),
          media('document', null),
          media('hologram', 'Strange'),
        ],
      }),
    );

    expect(find.text('Strange'), findsNothing);
    expect(find.text('Document'), findsOneWidget);
    await tester.tap(find.text('How it works'));
    await tester.pumpAndSettle();

    expect(opened, [Uri.parse('https://files.example.com/video')]);
  });

  group('availability', () {
    FakeReply stock(List<Map<String, Object?>> options) =>
        FakeReply.json(200, {'data': options});
    Map<String, Object?> seats(int option, int left) => {
      'option_id': option,
      'availability': 'capacity',
      'available': left,
      'nights': null,
    };
    Map<String, Object?> rooms(int option, List<int> left) => {
      'option_id': option,
      'availability': 'nightly',
      'available': null,
      'nights': [
        for (final (i, n) in left.indexed)
          {'date': '2026-12-${20 + i}', 'available': n},
      ],
    };
    const tourPath = 'listings/japan-discovery/availability';
    const hotelPath = 'listings/hotel-palwa/availability';

    Future<void> pickNights(WidgetTester tester) async {
      await tester.tap(find.text('Check dates'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('20').first);
      await tester.tap(find.text('22').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
    }

    testWidgets('a tour shows the seats left on each option', (tester) async {
      await open(
        tester,
        _tour(),
        availability: [
          stock([seats(1, 12), seats(2, 1), seats(3, 0)]),
        ],
      );

      expect(find.text('12 seats left'), findsOneWidget);
      expect(find.text('1 seat left'), findsOneWidget);
      expect(find.text('Sold out'), findsOneWidget);
      expect(api.requestsTo('GET', tourPath).single.uri.queryParameters, {
        'from': '2026-12-18',
        'to': '2026-12-19',
      });
    });

    testWidgets('a tour that has left says so and asks for nothing', (
      tester,
    ) async {
      await open(tester, _details('tour'));

      expect(find.text('This tour has already left.'), findsOneWidget);
      expect(api.requestsTo('GET', tourPath), isEmpty);
    });

    testWidgets('a failure keeps the page and offers a retry', (tester) async {
      await open(
        tester,
        _tour(),
        availability: [
          const FakeReply.json(500, {'message': 'Server Error'}),
          stock([seats(1, 12)]),
        ],
      );

      expect(find.text('Solo'), findsOneWidget);
      expect(find.text("We couldn't check what's available."), findsOneWidget);
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(find.text('12 seats left'), findsOneWidget);
    });

    testWidgets('a hotel shows the rooms free on every chosen night', (
      tester,
    ) async {
      await open(
        tester,
        _details('hotel'),
        // Flutter's date picker header needs this much with the tests' square font.
        size: const Size(600, 3000),
        availability: [
          stock([
            rooms(4, [5, 2]),
            rooms(5, [3, 0]),
          ]),
        ],
      );
      expect(api.requestsTo('GET', hotelPath), isEmpty);

      await pickNights(tester);

      expect(api.requestsTo('GET', hotelPath).single.uri.queryParameters, {
        'from': '2026-12-20',
        'to': '2026-12-22',
      });
      expect(find.text('20–22 Dec 2026 · 2 nights'), findsOneWidget);
      expect(find.text('2 rooms left'), findsOneWidget);
      expect(find.text('Full on these dates'), findsOneWidget);
    });

    testWidgets(
      'a stay shorter than the room allows says how long it must be',
      (tester) async {
        final hotel = _details('hotel');
        final [room, ...] = hotel['options']! as List<Object?>;
        await open(
          tester,
          {
            ...hotel,
            'options': [
              {...room! as Map<String, Object?>, 'min_nights': 3},
            ],
          },
          // Flutter's date picker header needs this much with the tests' square font.
          size: const Size(600, 3000),
          availability: [
            stock([
              rooms(4, [5, 5]),
            ]),
          ],
        );

        await pickNights(tester);

        expect(find.text('Stays of 3–30 nights only'), findsOneWidget);
        expect(find.text('5 rooms left'), findsNothing);
      },
    );

    testWidgets('without inventory in the plan it is never asked for', (
      tester,
    ) async {
      await open(tester, _tour(), features: ['catalog']);
      expect(api.requestsTo('GET', tourPath), isEmpty);
      expect(find.text('Solo'), findsOneWidget);

      await open(tester, _details('hotel'), features: ['catalog']);
      expect(find.text('Check dates'), findsNothing);
      expect(find.text('Room 101'), findsOneWidget);
    });
  });

  testWidgets('every type fits a small screen at double text size', (
    tester,
  ) async {
    for (final name in ['tour', 'hotel', 'visa']) {
      await open(
        tester,
        _details(name, {'name': 'Long name ' * 15}),
        size: const Size(320, 640),
        textScale: 2,
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -6000));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: name);
    }
  });
}
