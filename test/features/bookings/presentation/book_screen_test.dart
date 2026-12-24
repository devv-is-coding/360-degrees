import 'dart:async';

import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/presentation/option_tile.dart';
import 'package:dgte_degrees/features/catalog/presentation/picked_stay.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

Map<String, Object?> _details(
  String name, [
  Map<String, Object?> changes = const {},
]) => {...fixture('catalog/$name.json')! as Map<String, Object?>, ...changes};

final Map<String, Object?> _coming = {
  'departs_on': '2027-03-01',
  'returns_on': '2027-03-12',
};

Map<String, Object?> _question(
  int id,
  String label,
  String type, {
  bool required = true,
  List<String> choices = const [],
}) => {
  'id': id,
  'label': label,
  'type': type,
  'required': required,
  'choices': choices,
};

void main() {
  late FakeApi api;
  late ProviderContainer container;

  setUp(() => api = FakeApi());

  Future<void> open(
    WidgetTester tester,
    Map<String, Object?> details, {
    List<FakeReply>? availability,
    List<String> features = const [
      'catalog',
      'inventory',
      'bookings',
      'stripe_payments',
    ],
    Size size = const Size(400, 3000),
    double textScale = 1,
    bool readOnly = false,
    Stay? stay,
  }) async {
    final slug = details['slug']! as String;
    api
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'bookings', [listingsPage([])])
      ..on('GET', 'bookings/BK-QZTR-104233', [bookingReply()])
      ..on('GET', 'bookings/BK-QZTR-104233/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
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
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      size: size,
      textScale: textScale,
      readOnly: readOnly,
    );
    await tester.pumpAndSettle();
    if (stay != null) {
      container.read(pickedStayProvider(slug).notifier).pick(stay);
    }
    container.read(appRouterProvider).go(AppRoute.bookPath(slug));
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  /// The counter's plus button for [what], at the [nth] option that has one.
  Finder more(String what, [int nth = 0]) =>
      find.byTooltip(RegExp('^One more: $what,')).at(nth);

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  List<Object?> sentLines([int index = 0]) =>
      (api.requestsTo('POST', 'bookings')[index].data!
              as Map<String, Object?>)['lines']!
          as List<Object?>;

  final stay = Stay(
    CalendarDate.parse('2027-01-10'),
    CalendarDate.parse('2027-01-12'),
  );

  testWidgets('books several options of a tour, and opens the booking', (
    tester,
  ) async {
    api.on('POST', 'bookings', [bookingReply({}, 201)]);
    await open(tester, _details('tour', _coming));

    await tap(tester, more('How many'));
    await tap(tester, more('How many'));
    await tap(tester, more('Kids'));
    await tap(tester, more('How many', 2));
    expect(find.text('₱1,997.00'), findsOneWidget);
    await tap(tester, find.text('Book now'));

    expect(sentLines(), [
      {'option_id': 1, 'quantity': 2, 'adults': 2, 'kids': 1},
      {'option_id': 3, 'quantity': 1, 'adults': 1, 'kids': 0},
    ]);
    expect(location(), '/bookings/BK-QZTR-104233');

    // Explore is back at the listing, not at the form that was sent.
    await tap(tester, find.text('Explore'));
    expect(location(), '/explore/japan-discovery');
  });

  testWidgets('a screen reader hears which option a counter is for', (
    tester,
  ) async {
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));

    final name = tester
        .widgetList<OptionTile>(find.byType(OptionTile))
        .first
        .option
        .name;
    expect(find.byTooltip('One more: How many, $name'), findsOneWidget);
    expect(find.byTooltip('One fewer: Adults, $name'), findsOneWidget);
    expect(find.bySemanticsLabel('How many, $name: 1'), findsOneWidget);
  });

  testWidgets('a double tap books once', (tester) async {
    final answer = Completer<void>();
    api
      ..on('POST', 'bookings', [bookingReply({}, 201)])
      ..hold('POST', 'bookings', answer.future);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));

    await tester.tap(find.text('Book now'));
    await tester.tap(find.text('Book now'), warnIfMissed: false);
    await tester.pump();
    await tester.tap(find.byType(FilledButton), warnIfMissed: false);
    await tester.pump();
    answer.complete();
    await tester.pumpAndSettle();

    expect(api.requestsTo('POST', 'bookings'), hasLength(1));
  });

  testWidgets('a retry sends the same key, a changed booking a new one', (
    tester,
  ) async {
    api.on('POST', 'bookings', [const FakeReply.connectionError()]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));

    await tap(tester, find.text('Book now'));
    expect(find.textContaining("you won't be booked twice"), findsOneWidget);
    await tap(tester, find.text('Book now'));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));

    final [first, again, changed] = [
      for (final request in api.requestsTo('POST', 'bookings'))
        request.headers['Idempotency-Key'],
    ];
    expect(again, first);
    expect(changed, isNot(first));
  });

  List<Object?> keys() => [
    for (final request in api.requestsTo('POST', 'bookings'))
      request.headers['Idempotency-Key'],
  ];

  testWidgets('leaving the form after a lost answer keeps the key', (
    tester,
  ) async {
    api.on('POST', 'bookings', [const FakeReply.connectionError()]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go(AppRoute.bookPath('japan-discovery'));
    await tester.pumpAndSettle();
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    expect(keys(), hasLength(2));
    expect(keys().toSet(), hasLength(1));
  });

  testWidgets('changing it and back again keeps the first key', (tester) async {
    api.on('POST', 'bookings', [const FakeReply.connectionError()]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    await tap(tester, find.byTooltip(RegExp('^One fewer: How many,')).first);
    await tap(tester, find.text('Book now'));
    final [first, changed, back] = keys();
    expect(changed, isNot(first));
    expect(back, first);
  });

  testWidgets('a refusal is a definite answer: the next try is a new one', (
    tester,
  ) async {
    api.on('POST', 'bookings', [
      refusalReply(422, 'booking_not_possible', 'Too many guests.'),
    ]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    await tap(tester, find.text('Book now'));
    expect(keys().toSet(), hasLength(2));
  });

  testWidgets('a broken answer may have booked it too', (tester) async {
    api.on('POST', 'bookings', [
      const FakeReply.json(500, {'message': 'Server Error'}),
    ]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    expect(find.textContaining("you won't be booked twice"), findsOneWidget);
    expect(find.textContaining('My bookings'), findsOneWidget);
    await tap(tester, find.text('Book now'));
    expect(keys().toSet(), hasLength(1));
  });

  testWidgets('nothing can be changed while it is sent', (tester) async {
    final answer = Completer<void>();
    api
      ..on('POST', 'bookings', [const FakeReply.connectionError()])
      ..hold('POST', 'bookings', answer.future);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tester.tap(find.text('Book now'));
    await tester.pump();
    await tester.tap(more('How many'), warnIfMissed: false);
    await tester.pump();
    expect(find.text('2'), findsNothing);
    answer.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('shows what is left when there is not enough, and counts again', (
    tester,
  ) async {
    FakeReply seats(int left) => FakeReply.json(200, {
      'data': [
        {
          'option_id': 1,
          'availability': 'capacity',
          'available': left,
          'nights': null,
        },
      ],
    });
    api.on('POST', 'bookings', [
      const FakeReply.json(409, {
        'error': {
          'code': 'option_unavailable',
          'message': 'Only 1 of Solo left; you asked for 2.',
          'requested': 2,
          'available': 1,
        },
      }),
    ]);
    await open(
      tester,
      _details('tour', _coming),
      availability: [seats(5), seats(1)],
    );
    expect(find.text('5 seats left'), findsOneWidget);
    await tap(tester, more('How many'));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));

    expect(find.text('Only 1 of Solo left; you asked for 2.'), findsOneWidget);
    expect(find.text('1 seat left'), findsOneWidget);
    expect(find.text('Only 1 left'), findsOneWidget);
    expect(location(), '/explore/japan-discovery/book');
  });

  testWidgets('no more can be chosen than are left', (tester) async {
    await open(
      tester,
      _details('tour', _coming),
      availability: [
        const FakeReply.json(200, {
          'data': [
            {
              'option_id': 1,
              'availability': 'capacity',
              'available': 0,
              'nights': null,
            },
          ],
        }),
      ],
    );
    final button = tester.widget<OutlinedButton>(
      find.descendant(
        of: find.byTooltip(RegExp('^One more: How many,')).first,
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(find.text('Sold out'), findsOneWidget);
    expect(button.onPressed, isNull);
  });

  testWidgets('shows why the listing cannot be booked like this', (
    tester,
  ) async {
    api.on('POST', 'bookings', [
      refusalReply(422, 'booking_not_possible', 'Too many guests.'),
    ]);
    await open(tester, _details('tour', _coming));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    expect(find.text('Too many guests.'), findsOneWidget);
  });

  testWidgets('nothing chosen sends nothing', (tester) async {
    await open(tester, _details('tour', _coming));
    await tap(tester, find.text('Book now'));
    expect(find.text('Choose at least one option'), findsOneWidget);
    expect(api.requestsTo('POST', 'bookings'), isEmpty);

    await tap(tester, more('How many'));
    expect(find.text('Choose at least one option'), findsNothing);
  });

  testWidgets('a stay needs its nights, kept from the listing', (tester) async {
    api.on('POST', 'bookings', [bookingReply({}, 201)]);
    await open(tester, _details('hotel'));
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    expect(find.text('Pick your nights first'), findsOneWidget);
    expect(api.requestsTo('POST', 'bookings'), isEmpty);

    container.read(pickedStayProvider('hotel-palwa').notifier).pick(stay);
    await tester.pumpAndSettle();
    expect(find.text('Pick your nights first'), findsNothing);
    expect(find.bySemanticsLabel('10–12 Jan 2027 · 2 nights'), findsOneWidget);
    expect(find.text('₱398.00'), findsOneWidget);
    await tap(tester, find.text('Book now'));
    expect(
      sentLines().single,
      allOf(
        containsPair('starts_on', '2027-01-10'),
        containsPair('ends_on', '2027-01-12'),
      ),
    );
  });

  group('questions', () {
    final questions = [
      _question(7, 'Passport number', 'short_text'),
      _question(8, 'Anything we should know?', 'long_text', required: false),
      _question(9, 'Weight in kilos', 'number'),
      _question(10, 'Can you swim?', 'yes_no'),
      _question(11, 'Date of birth', 'date'),
      _question(12, 'Shirt size', 'choice', choices: ['Small', 'Large']),
      _question(13, 'Something new', 'hologram', required: false),
    ];

    testWidgets('each kind is answered as the API takes it', (tester) async {
      api.on('POST', 'bookings', [bookingReply({}, 201)]);
      await open(
        tester,
        _details('tour', {..._coming, 'booking_questions': questions}),
      );
      expect(find.text('Passport number'), findsNothing);
      await tap(tester, more('How many'));
      await tap(tester, find.text('Book now'));
      expect(find.text('Answer this question'), findsNWidgets(5));
      expect(api.requestsTo('POST', 'bookings'), isEmpty);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'P123');
      await tester.enterText(fields.at(2), 'heavy');
      await tester.pumpAndSettle();
      expect(find.text('Give a number'), findsOneWidget);
      await tester.enterText(fields.at(2), '62.5');
      await tap(tester, find.text('Yes'));
      await tap(tester, find.text('Pick a date'));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tap(tester, find.byType(DropdownButtonFormField<String>));
      await tester.tap(find.text('Large').last);
      await tester.pumpAndSettle();
      expect(find.text('Answer this question'), findsNothing);
      await tap(tester, find.text('Book now'));

      expect((sentLines().single! as Map<String, Object?>)['answers'], {
        '7': 'P123',
        '9': '62.5',
        '10': 'yes',
        '11': '2026-12-18',
        '12': 'Large',
      });
    });

    testWidgets('a screen reader can answer no', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(
        tester,
        _details('tour', {
          ..._coming,
          'booking_questions': [_question(10, 'Can you swim?', 'yes_no')],
        }),
      );
      await tap(tester, more('How many'));
      // What the reader stops at, one by one: each answer apart from the other.
      expect(
        tester.semantics.simulatedAccessibilityTraversal().map(
          (node) => node.label,
        ),
        containsAllInOrder(['Can you swim?', 'Yes', 'No']),
      );
      tester.semantics.tap(find.semantics.byLabel('No'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'No'))
            .selected,
        isTrue,
      );
      semantics.dispose();
    });

    testWidgets('an optional answer can be taken back', (tester) async {
      api.on('POST', 'bookings', [bookingReply({}, 201)]);
      await open(
        tester,
        _details('tour', {
          ..._coming,
          'booking_questions': [
            _question(10, 'Can you swim?', 'yes_no', required: false),
            _question(11, 'Date of birth', 'date', required: false),
            _question(
              12,
              'Shirt size',
              'choice',
              required: false,
              choices: ['Small', 'Large'],
            ),
          ],
        }),
      );
      await tap(tester, more('How many'));
      await tap(tester, find.text('Yes'));
      await tap(tester, find.text('Yes'));
      await tap(tester, find.text('Pick a date'));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tap(tester, find.byTooltip('Clear the date'));
      expect(find.text('Pick a date'), findsOneWidget);
      final choice = find.byType(DropdownButtonFormField<String>);
      await tap(tester, choice);
      await tester.tap(find.text('Large').last);
      await tester.pumpAndSettle();
      await tap(tester, choice);
      await tester.tap(find.text('No answer').last);
      await tester.pumpAndSettle();
      await tap(tester, find.text('Book now'));
      final answers = (sentLines().single! as Map<String, Object?>)['answers'];
      expect(answers, anyOf(isNull, isEmpty));
    });

    testWidgets("an error shows at its option, also after it isn't the second "
        'any more', (tester) async {
      api.on('POST', 'bookings', [
        validationReply({
          'lines.1.answers.7': ['That passport has expired.'],
          'lines.1.option_id': ['This option cannot be booked.'],
        }),
      ]);
      await open(
        tester,
        _details('tour', {
          ..._coming,
          'booking_questions': [questions.first],
        }),
      );
      await tap(tester, more('How many'));
      await tap(tester, more('How many', 2));
      await tester.enterText(find.byType(TextFormField).at(0), 'P1');
      await tester.enterText(find.byType(TextFormField).at(1), 'P2');
      await tap(tester, find.text('Book now'));

      Finder atThird(String text) => find.descendant(
        of: find.byKey(const ValueKey(3)),
        matching: find.text(text),
      );
      expect(atThird('That passport has expired.'), findsOneWidget);
      expect(atThird('This option cannot be booked.'), findsOneWidget);

      await tap(tester, find.byTooltip(RegExp('^One fewer: How many,')).first);
      expect(atThird('That passport has expired.'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'P3');
      await tester.pumpAndSettle();
      expect(find.text('That passport has expired.'), findsNothing);
    });
  });

  testWidgets('a package asks for its day, and counts none left', (
    tester,
  ) async {
    api.on('POST', 'bookings', [
      validationReply({
        'lines.0.starts_on': ['That day has passed.'],
      }),
      bookingReply({}, 201),
    ]);
    final hotel = _details('hotel');
    hotel['options'] = [
      {
        ...(hotel['options']! as List<Object?>).first! as Map<String, Object?>,
        'id': 9,
        'name': 'New Year package',
        'availability': 'capacity',
        'min_nights': null,
        'max_nights': null,
      },
    ];
    await open(
      tester,
      hotel,
      // Counts every day together, so it says nothing of one day.
      availability: [
        const FakeReply.json(200, {
          'data': [
            {
              'option_id': 9,
              'name': 'New Year package',
              'availability': 'capacity',
              'available': 0,
              'nights': null,
            },
          ],
        }),
      ],
    );
    expect(find.textContaining('left'), findsNothing);
    expect(find.text('Pick your nights'), findsNothing);
    await tap(tester, find.text('Book now'));
    expect(find.text('Pick a day first'), findsOneWidget);
    expect(api.requestsTo('POST', 'bookings'), isEmpty);

    await tap(tester, find.text('Pick a day'));
    await tap(tester, find.text('31'));
    await tap(tester, find.text('OK'));
    expect(find.text('Pick a day first'), findsNothing);
    expect(find.text('31 Dec 2026'), findsOneWidget);
    await tap(tester, find.text('Book now'));
    expect(sentLines().single, containsPair('starts_on', '2026-12-31'));
    expect(sentLines().single, isNot(contains('ends_on')));
    expect(find.text('That day has passed.'), findsOneWidget);

    await tap(tester, find.text('31 Dec 2026'));
    await tap(tester, find.text('30'));
    await tap(tester, find.text('OK'));
    expect(find.text('That day has passed.'), findsNothing);
    await tap(tester, find.text('Book now'));
    expect(sentLines(1).single, containsPair('starts_on', '2026-12-30'));
  });

  testWidgets('a visa asks for no guests and starts with its only option', (
    tester,
  ) async {
    api.on('POST', 'bookings', [bookingReply({}, 201)]);
    final visa = _details('visa');
    visa['options'] = [(visa['options']! as List<Object?>).first];
    await open(tester, visa);
    expect(find.text('Adults'), findsNothing);
    await tap(tester, find.text('Book now'));
    expect(sentLines().single, {'option_id': 6, 'quantity': 1});
  });

  testWidgets('a tour that has left cannot be booked', (tester) async {
    await open(tester, _details('tour'));
    expect(find.text('This tour has already left.'), findsOneWidget);
    expect(find.text('Book now'), findsNothing);
  });

  testWidgets('says where it is paid when the agency takes no cards', (
    tester,
  ) async {
    await open(
      tester,
      _details('tour', _coming),
      features: const ['catalog', 'inventory', 'bookings'],
    );
    expect(find.textContaining('You pay at the agency.'), findsOneWidget);
  });

  testWidgets('a paused agency takes no bookings', (tester) async {
    await open(tester, _details('tour', _coming), readOnly: true);
    expect(find.text('The agency is paused.'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('a listing that does not load can be tried again', (
    tester,
  ) async {
    await open(tester, _details('tour', _coming));
    api.on('GET', 'listings/gone', [
      refusalReply(404, 'not_found', 'This listing is gone.'),
    ]);
    container.read(appRouterProvider).go(AppRoute.bookPath('gone'));
    await tester.pumpAndSettle();
    expect(find.text('This listing is gone.'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('fits a small phone with double-size text and long words', (
    tester,
  ) async {
    await tester.runAsync(loadAppFonts);
    api.on('POST', 'bookings', [
      refusalReply(
        422,
        'booking_not_possible',
        'Standard Double, 2 Queen Beds is booked by the night; give a stay of '
            'at least one night.',
      ),
    ]);
    await open(
      tester,
      _details('tour', {
        ..._coming,
        'booking_questions': [
          _question(
            7,
            'Passport number, exactly as printed on the photo page of it',
            'short_text',
            required: false,
          ),
          _question(
            12,
            'Pick a shirt size',
            'choice',
            required: false,
            choices: ['A very long answer that has to wrap somewhere'],
          ),
        ],
      }),
      size: const Size(320, 640),
      textScale: 2,
    );
    await tap(tester, more('How many'));
    await tap(tester, find.text('Book now'));
    expect(find.textContaining('at least one night'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the listing leads to the form, a guest through signing in', (
    tester,
  ) async {
    api
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'listings/hotel-palwa', [
        FakeReply.json(200, {'data': _details('hotel')}),
      ])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'auth/login', [signedInReply()]);
    container = await pumpApp(
      tester,
      api,
      features: const ['catalog', 'bookings'],
      size: const Size(400, 3000),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/explore/hotel-palwa');
    await tester.pumpAndSettle();

    await tap(tester, find.widgetWithText(FilledButton, 'Book'));
    expect(location(), '/sign-in');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'bea@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret',
    );
    await tap(tester, find.widgetWithText(FilledButton, 'Sign in'));
    expect(location(), '/explore/hotel-palwa/book');

    await tap(tester, find.byType(BackButton));
    expect(location(), '/explore/hotel-palwa');
  });

  testWidgets('no Book button without the feature', (tester) async {
    await open(tester, _details('tour', _coming), features: const ['catalog']);
    container.read(appRouterProvider).go('/explore/japan-discovery');
    await tester.pumpAndSettle();
    expect(find.text('Solo'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Book'), findsNothing);
  });

  testWidgets('no Book button once the tour left', (tester) async {
    await open(tester, _details('tour'));
    container.read(appRouterProvider).go('/explore/japan-discovery');
    await tester.pumpAndSettle();
    expect(find.text('This tour has already left.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Book'), findsNothing);
  });

  testWidgets('the nights picked do not outlive the customer', (tester) async {
    api.on('POST', 'auth/logout', [const FakeReply.json(204, null)]);
    await open(tester, _details('hotel'), stay: stay);
    expect(container.read(pickedStayProvider('hotel-palwa')), stay);
    unawaited(container.read(sessionControllerProvider.notifier).signOut());
    await tester.pumpAndSettle();
    expect(container.read(pickedStayProvider('hotel-palwa')), isNull);

    // Those a guest picked are still there after signing in.
    container.read(pickedStayProvider('hotel-palwa').notifier).pick(stay);
    unawaited(
      container.read(sessionControllerProvider.notifier).signedIn('t2'),
    );
    await tester.pumpAndSettle();
    expect(container.read(pickedStayProvider('hotel-palwa')), stay);
  });
}
