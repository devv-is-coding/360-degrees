import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

void main() {
  late FakeApi api;
  late ProviderContainer container;

  setUp(() => api = FakeApi()..on('GET', 'listings', [listingsPage([])]));

  Future<void> open(
    WidgetTester tester, {
    List<String> features = const ['catalog', 'bookings'],
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/bookings');
    await tester.pump();
    await tester.pump();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  Map<String, Object?> line([Map<String, Object?> changes = const {}]) => {
    ...(booking()['lines']! as List<Object?>).single! as Map<String, Object?>,
    ...changes,
  };

  testWidgets(
    'a booking shows a picture of its tour or hotel, never of a visa',
    (tester) async {
      final visa = line({
        'type': 'visa',
        'image_url': 'https://img.example.com/visa.jpg',
      });
      api.on('GET', 'bookings', [
        listingsPage([
          booking({
            'reference': 'BK-1',
            'lines': [
              visa,
              line({'image_url': 'https://img.example.com/tour.jpg'}),
            ],
          }),
          booking({
            'reference': 'BK-2',
            'lines': [
              line({'image_url': null}),
              visa,
            ],
          }),
        ]),
      ]);
      await open(tester, size: const Size(400, 1600));
      await tester.pumpAndSettle();

      final photos = tester.widgetList<ListingPhoto>(find.byType(ListingPhoto));
      expect(photos.map((photo) => (photo.type, '${photo.url}')), [
        (ListingType.tour, 'https://img.example.com/tour.jpg'),
        (ListingType.tour, 'null'),
      ]);
    },
  );

  testWidgets('shows it is loading, then the bookings', (tester) async {
    final answer = Completer<void>();
    api
      ..on('GET', 'bookings', [
        listingsPage([
          booking(),
          booking({
            'reference': 'BK-2',
            'status': 'approved',
            ...money(64000, paid: 64000),
            'lines': [
              line({
                'listing_name': 'Hotel Palwa',
                'type': 'hotel',
                'starts_on': '2027-01-05',
                'ends_on': '2027-01-07',
                'nights': 2,
              }),
              line({'listing_name': 'Hotel Palwa'}),
              line({'listing_name': 'Japan e-Visa', 'type': 'visa'}),
            ],
          }),
        ]),
      ])
      ..hold('GET', 'bookings', answer.future);
    await open(tester);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    answer.complete();
    await tester.pumpAndSettle();

    expect(find.text('Apo Island Day Trip'), findsOneWidget);
    expect(find.text('Waiting for approval'), findsOneWidget);
    expect(find.text('Not paid'), findsOneWidget);
    expect(find.text('₱998.00'), findsOneWidget);
    // A tour has dates, and no nights.
    expect(find.text('10–13 Mar 2027'), findsOneWidget);
    expect(find.text('In 82 days'), findsOneWidget);
    expect(find.text('Hotel Palwa and 1 more'), findsOneWidget);
    expect(find.text('5–7 Jan 2027 · 2 nights'), findsOneWidget);
    expect(find.text('In 18 days'), findsOneWidget);
    // Only the one with something left to pay leads there.
    expect(find.text('View and pay'), findsOneWidget);
    expect(find.text('View details'), findsOneWidget);
    expect(find.text('Approved'), findsOneWidget);
    expect(find.text('Paid'), findsOneWidget);
  });

  testWidgets('a closed booking says only that', (tester) async {
    api.on('GET', 'bookings', [
      listingsPage([
        booking({'status': 'expired'}),
        booking({
          'reference': 'BK-2',
          'status': 'approved',
          'fulfilment_status': 'completed',
          ...money(64000, paid: 64000, refunded: 32000),
        }),
        booking({'reference': 'BK-3', 'status': 'mystery'}),
      ]),
    ]);
    await open(tester);
    await tester.pumpAndSettle();
    // One with a status the app does not know stays in sight.
    expect(find.text('Upcoming (1)'), findsOneWidget);
    expect(find.text('Not paid'), findsNothing);

    await tester.ensureVisible(find.text('Cancelled (1)'));
    await tester.tap(find.text('Cancelled (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Expired'), findsOneWidget);
    expect(find.text('Not paid'), findsNothing);
    expect(find.text('View and pay'), findsNothing);

    await tester.ensureVisible(find.text('Past (1)'));
    await tester.tap(find.text('Past (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Approved'), findsNothing);
    expect(find.text('Partly refunded'), findsOneWidget);
    expect(find.text('Not paid'), findsNothing);
  });

  testWidgets('a card opens its booking, and back returns', (tester) async {
    api
      ..on('GET', 'bookings', [
        listingsPage([booking()]),
      ])
      ..on('GET', 'bookings/BK-QZTR-104233', [bookingReply()])
      ..on('GET', 'bookings/BK-QZTR-104233/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apo Island Day Trip'));
    await tester.pumpAndSettle();
    expect(location(), '/bookings/BK-QZTR-104233');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(location(), '/bookings');
  });

  testWidgets('without any, leads to Explore', (tester) async {
    api.on('GET', 'bookings', [listingsPage([])]);
    await open(tester);
    await tester.pumpAndSettle();
    expect(find.text('No bookings yet'), findsOneWidget);
    await tester.tap(find.text('Find a trip'));
    await tester.pumpAndSettle();
    expect(location(), '/explore');
  });

  testWidgets('a failure can be tried again', (tester) async {
    api.on('GET', 'bookings', [
      const FakeReply.connectionError(),
      listingsPage([booking()]),
    ]);
    await open(tester);
    await tester.pumpAndSettle();
    expect(find.textContaining("You're offline"), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Apo Island Day Trip'), findsOneWidget);
  });

  testWidgets('loads more on the way down', (tester) async {
    Map<String, Object?> numbered(int i) => booking({
      'reference': 'BK-$i',
      'lines': [
        line({'listing_name': 'Trip $i'}),
      ],
    });
    api.answer(
      'GET',
      'bookings',
      (request) => request.uri.queryParameters['page'] == '2'
          ? listingsPage([numbered(20), numbered(21)])
          : listingsPage(
              [for (var i = 1; i <= 20; i++) numbered(i)],
              next:
                  'https://dumaguete.devv-travels.world/api/v1/bookings?page=2',
            ),
    );
    await open(tester);
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.text('Trip 21'),
      find.byType(CustomScrollView),
      const Offset(0, -400),
    );
    expect(find.text('Trip 20'), findsOneWidget);
  });

  testWidgets('a group further down the list is looked for', (tester) async {
    api.answer(
      'GET',
      'bookings',
      (request) => request.uri.queryParameters['page'] == '2'
          ? listingsPage([
              booking({'reference': 'BK-2', 'status': 'cancelled'}),
            ])
          : listingsPage(
              [booking()],
              next:
                  'https://dumaguete.devv-travels.world/api/v1/bookings?page=2',
            ),
    );
    await open(tester, size: const Size(400, 700));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Cancelled'));
    await tester.tap(find.textContaining('Cancelled'));
    await tester.pumpAndSettle();
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('Cancelled (1)'), findsOneWidget);

    await tester.ensureVisible(find.text('Past (0)'));
    await tester.tap(find.text('Past (0)'));
    await tester.pumpAndSettle();
    expect(find.text('No past bookings'), findsOneWidget);
  });

  group('checking in', () {
    Future<void> openWith(
      WidgetTester tester,
      Map<String, Object?> line, {
      List<String> features = const ['catalog', 'bookings', 'qr_check_in'],
    }) async {
      api.on('GET', 'bookings', [
        listingsPage([
          booking({
            'status': 'approved',
            ...money(99800, paid: 99800),
            'lines': [line],
          }),
        ]),
      ]);
      await open(tester, features: features, size: const Size(400, 1400));
      await tester.pumpAndSettle();
    }

    testWidgets('a trip tomorrow leads to scanning its stops', (tester) async {
      await openWith(
        tester,
        line({'starts_on': '2026-12-19', 'ends_on': '2026-12-20'}),
      );
      expect(find.text('Show my code'), findsNothing);
      await tester.tap(find.text('Scan to check in'));
      await tester.pumpAndSettle();
      expect(location(), '/bookings/BK-QZTR-104233/scan');
    });

    testWidgets('a stay today leads to its code', (tester) async {
      await openWith(
        tester,
        line({
          'type': 'hotel',
          'nights': 1,
          'starts_on': '2026-12-18',
          'ends_on': '2026-12-19',
        }),
      );
      expect(find.text('Scan to check in'), findsNothing);
      expect(find.text('Show my code'), findsOneWidget);
    });

    testWidgets('one far off, or without the feature, does not', (
      tester,
    ) async {
      await openWith(tester, line());
      expect(find.text('Scan to check in'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await openWith(
        tester,
        line({'starts_on': '2026-12-18'}),
        features: const ['catalog', 'bookings'],
      );
      expect(find.text('Scan to check in'), findsNothing);
    });
  });

  testWidgets('leads to the agency by phone and email', (tester) async {
    final opened = <Uri>[];
    api.on('GET', 'bookings', [
      listingsPage([booking()]),
    ]);
    container = await pumpApp(
      tester,
      api,
      features: ['catalog', 'bookings'],
      token: 't1',
      opened: opened,
      size: const Size(400, 1400),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/bookings');
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Call '));
    await tester.tap(find.text('Send an email'));
    expect(opened.map((link) => link.scheme), ['tel', 'mailto']);
  });

  testWidgets('leads to Messenger and the office too', (tester) async {
    final opened = <Uri>[];
    api.on('GET', 'bookings', [
      listingsPage([booking()]),
    ]);
    container = await pumpApp(
      tester,
      api,
      features: ['catalog', 'bookings'],
      token: 't1',
      opened: opened,
      size: const Size(400, 1400),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/bookings');
    await tester.pumpAndSettle();
    expect(find.text('12 Rizal Boulevard, Dumaguete'), findsOneWidget);
    expect(find.text('Mon to Sat, 8 AM to 6 PM'), findsOneWidget);
    await tester.tap(find.text('Message us'));
    expect(opened, [Uri.parse('https://m.me/dumaguete-tours')]);
  });

  testWidgets('coming back to the app reads them again', (tester) async {
    api.on('GET', 'bookings', [
      listingsPage([booking()]),
      listingsPage([
        booking({'status': 'approved'}),
      ]),
    ]);
    await open(tester);
    await tester.pumpAndSettle();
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
    await tester.pumpAndSettle();
    expect(find.text('Approved'), findsOneWidget);
  });

  testWidgets('the next customer sees nothing of the last one', (tester) async {
    api
      ..on('GET', 'bookings', [
        listingsPage([booking()]),
      ])
      ..on('GET', 'bookings/BK-QZTR-104233', [bookingReply()])
      ..on('GET', 'bookings/BK-QZTR-104233/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'auth/logout', [const FakeReply.json(204, null)]);
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apo Island Day Trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    final session = container.read(sessionControllerProvider.notifier);
    unawaited(session.signOut());
    await tester.pumpAndSettle();

    final answer = Completer<void>();
    final asked = api.requestsTo('GET', 'bookings/BK-QZTR-104233').length;
    api
      ..on('GET', 'bookings', [listingsPage([])])
      ..hold('GET', 'bookings', answer.future);
    unawaited(session.signedIn('t2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bookings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(location(), '/bookings');
    expect(find.text('Apo Island Day Trip'), findsNothing);
    answer.complete();
    await tester.pumpAndSettle();
    expect(find.text('No bookings yet'), findsOneWidget);
    expect(api.requestsTo('GET', 'bookings/BK-QZTR-104233'), hasLength(asked));
  });

  testWidgets('without the feature they are under Account', (tester) async {
    api
      ..on('GET', 'bookings', [
        listingsPage([booking()]),
      ])
      ..on('GET', 'me', [meReply()]);
    await open(tester, features: const ['catalog']);
    container.read(appRouterProvider).go('/account');
    await tester.pumpAndSettle();
    expect(find.text('Bookings'), findsNothing);
    await tester.tap(find.text('My bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Apo Island Day Trip'), findsOneWidget);
  });

  testWidgets('fits a small phone with double-size text', (tester) async {
    await tester.runAsync(loadAppFonts);
    api.on('GET', 'bookings', [
      listingsPage([
        booking({
          'lines': [
            line({
              'listing_name':
                  'Japan Discovery: Tokyo, Hokkaido & Okinawa with a guide',
            }),
          ],
        }),
      ]),
    ]);
    await open(tester, size: const Size(320, 640), textScale: 2);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
