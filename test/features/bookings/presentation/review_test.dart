import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

const _path = 'bookings/BK-QZTR-104233';

void main() {
  late FakeApi api;
  late ProviderContainer container;

  Map<String, Object?> line([Map<String, Object?> changes = const {}]) => {
    ...(booking()['lines']! as List<Object?>).single! as Map<String, Object?>,
    'starts_on': '2026-12-01',
    'ends_on': '2026-12-03',
    ...changes,
  };

  final past = {
    'status': 'approved',
    'fulfilment_status': 'completed',
    ...money(99800, paid: 99800),
    'lines': [line()],
  };

  void answer(Map<String, Object?> changes) => api
    ..on('GET', 'bookings', [
      listingsPage([booking(changes)]),
    ])
    ..on('GET', _path, [bookingReply(changes)]);

  setUp(() {
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'wishlist', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('GET', '$_path/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('POST', '$_path/review', [
        const FakeReply.json(201, {
          'data': {
            'id': 9,
            'listing': {'slug': 'apo-island', 'name': 'Apo Island Day Trip'},
          },
        }),
      ]);
    answer(past);
  });

  Future<void> open(
    WidgetTester tester,
    String path, {
    List<String> features = const ['catalog', 'bookings', 'reviews'],
    bool readOnly = false,
    Size size = const Size(400, 1800),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      readOnly: readOnly,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go(path);
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  List<Object?> sent() => [
    for (final request in api.requestsTo('POST', '$_path/review')) request.data,
  ];

  final leave = find.text('Leave a review');
  final post = find.widgetWithText(FilledButton, 'Post review');

  testWidgets('a past booking leads to the form, which sends stars and words', (
    tester,
  ) async {
    api.on('GET', _path, [
      bookingReply(past),
      bookingReply({...past, 'reviewed': true}),
    ]);
    await open(tester, '/bookings');
    await tester.tap(find.textContaining('Past'));
    await tester.pumpAndSettle();
    await tester.tap(leave);
    await tester.pumpAndSettle();
    expect(find.text('Apo Island Day Trip'), findsOneWidget);

    await tester.tap(find.byTooltip('4 stars'));
    await tester.pumpAndSettle();
    expect(find.text('Very good'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title (optional)'),
      ' Lovely day ',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Your review (optional)'),
      'Turtles everywhere.',
    );
    await tester.tap(post);
    await tester.pumpAndSettle();

    expect(sent(), [
      {'rating': 4, 'title': 'Lovely day', 'content': 'Turtles everywhere.'},
    ]);
    expect(location(), '/$_path');
    expect(find.textContaining('Thank you'), findsOneWidget);
    // Once only: neither here nor in the list again.
    expect(leave, findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(leave, findsNothing);
  });

  testWidgets('one reviewed on another phone is not asked about', (
    tester,
  ) async {
    answer({...past, 'reviewed': true});
    await open(tester, '/$_path');
    expect(find.text('Apo Island Day Trip'), findsWidgets);
    expect(leave, findsNothing);
  });

  testWidgets('a booking of several listings asks which one', (tester) async {
    answer({
      ...past,
      'lines': [
        line(),
        line({
          'listing_name': 'Hotel Palwa',
          'listing_slug': 'hotel-palwa',
          'type': 'hotel',
        }),
      ],
    });
    await open(tester, '/$_path/review');
    await tester.tap(find.byTooltip('5 stars'));
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(find.text('Choose which one to review.'), findsOneWidget);
    expect(sent(), isEmpty);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Hotel Palwa'));
    await tester.pumpAndSettle();
    expect(find.text('Choose which one to review.'), findsNothing);
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(sent(), [
      {'rating': 5, 'listing': 'hotel-palwa'},
    ]);
  });

  testWidgets('stars come first, words may stay empty', (tester) async {
    await open(tester, '/$_path/review');
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(find.text('Tap a star to rate it.'), findsOneWidget);
    expect(sent(), isEmpty);

    await tester.tap(find.byTooltip('5 stars'));
    await tester.pumpAndSettle();
    expect(find.text('Tap a star to rate it.'), findsNothing);
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(sent(), [
      {'rating': 5},
    ]);
  });

  testWidgets("a refusal shows the API's words, and keeps what was typed", (
    tester,
  ) async {
    api.on('POST', '$_path/review', [
      validationReply({
        'booking': ['You have already reviewed this booking.'],
      }),
    ]);
    await open(tester, '/$_path/review');
    await tester.tap(find.byTooltip('1 star'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title (optional)'),
      'Again',
    );
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(
      find.text('You have already reviewed this booking.'),
      findsOneWidget,
    );
    expect(find.text('Again'), findsOneWidget);
    expect(find.text('Poor'), findsOneWidget);
  });

  testWidgets("the trip's page is read again for the new review", (
    tester,
  ) async {
    api.on('GET', 'listings/apo-island', [
      FakeReply.json(200, {'data': fixture('catalog/tour.json')}),
    ]);
    await open(tester, '/$_path/review');
    container.listen(listingProvider('apo-island'), (_, _) {});
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('5 stars'));
    await tester.tap(post);
    await tester.pumpAndSettle();
    expect(api.requestsTo('GET', 'listings/apo-island'), hasLength(2));
  });

  testWidgets('what is not paid in full cannot be reviewed', (tester) async {
    answer({...past, ...money(99800, paid: 30000)});
    await open(tester, '/$_path');
    expect(leave, findsNothing);
    container.read(appRouterProvider).go('/$_path/review');
    await tester.pumpAndSettle();
    expect(find.textContaining("can't be reviewed"), findsOneWidget);
    expect(post, findsNothing);
  });

  testWidgets('a stay still to come is not asked about', (tester) async {
    answer({
      ...past,
      'fulfilment_status': 'not_started',
      'lines': [
        line({'starts_on': '2027-01-05', 'ends_on': '2027-01-07'}),
      ],
    });
    await open(tester, '/$_path');
    expect(find.text('Apo Island Day Trip'), findsWidgets);
    expect(leave, findsNothing);
  });

  testWidgets('no reviews without them in the plan', (tester) async {
    await open(tester, '/$_path', features: const ['catalog', 'bookings']);
    expect(leave, findsNothing);
    container.read(appRouterProvider).go('/$_path/review');
    await tester.pumpAndSettle();
    expect(post, findsNothing);
  });

  testWidgets('a read-only agency takes none', (tester) async {
    await open(tester, '/$_path', readOnly: true);
    await tester.tap(leave);
    await tester.pumpAndSettle();
    expect(location(), '/$_path');
  });

  testWidgets('fits a small phone at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    await open(
      tester,
      '/$_path/review',
      size: const Size(320, 640),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.byTooltip('5 stars').hitTestable(), findsOneWidget);
  });
}
