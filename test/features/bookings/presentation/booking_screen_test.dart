import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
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
const _stripe = 'https://invoice.stripe.com/i/acct_1/test_1';

/// Four in the morning, UTC, on the tests' day.
final _now = DateTime.utc(2026, 12, 18, 4);

void main() {
  late FakeApi api;
  late ProviderContainer container;
  late List<Uri> opened;
  late DateTime now;

  setUp(() {
    opened = [];
    now = _now;
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'bookings', [
        listingsPage([booking()]),
      ])
      ..on('GET', '$_path/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
  });

  Future<void> open(
    WidgetTester tester,
    List<FakeReply> replies, {
    List<String> features = const ['catalog', 'bookings', 'stripe_payments'],
    Size size = const Size(400, 2400),
    double textScale = 1,
    bool readOnly = false,
    bool linksOpen = true,
  }) async {
    api.on('GET', _path, replies);
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      size: size,
      textScale: textScale,
      readOnly: readOnly,
      opened: opened,
      linksOpen: linksOpen,
      now: () => now,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/$_path');
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  Map<String, Object?> held(Duration left) => {
    'expires_at': _now.add(left).toIso8601String(),
  };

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

  testWidgets('shows what was booked and what is owed', (tester) async {
    api.on('GET', '$_path/payments', [
      FakeReply.json(200, {
        'data': [
          payment(),
          payment({
            'reference': 'P2',
            'method': 'stripe',
            'status': 'failed',
            'amount': php(59800),
            'paid_at': null,
          }),
        ],
      }),
    ]);
    await open(tester, [
      bookingReply({
        ...money(99800, paid: 40000),
        'lines': [
          {
            ...(booking()['lines']! as List<Object?>).single!
                as Map<String, Object?>,
            'starts_on': '2027-01-10',
            'ends_on': '2027-01-12',
            'nights': 2,
            'adults': 2,
            'kids': 1,
          },
        ],
      }),
    ]);

    expect(find.text('Apo Island Day Trip'), findsOneWidget);
    expect(find.text('Booking BK-QZTR-104233'), findsOneWidget);
    expect(find.text('Waiting for approval'), findsOneWidget);
    expect(find.text('Partly paid'), findsOneWidget);
    expect(find.text('2 × Solo'), findsOneWidget);
    expect(find.bySemanticsLabel('10–12 Jan 2027 · 2 nights'), findsOneWidget);
    expect(find.text('2 adults, 1 kid'), findsOneWidget);
    expect(find.text('₱998.00'), findsWidgets);
    expect(find.text('₱598.00'), findsWidgets);
    expect(find.text('Cash'), findsOneWidget);
    expect(
      find.text(formatMoment(DateTime.utc(2026, 12, 12, 2, 15), 'en')),
      findsOneWidget,
    );
    expect(find.text('Card, online'), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
    // Partly paid, it is not lost at the deadline any more.
    expect(find.textContaining('Held for you'), findsNothing);
  });

  testWidgets('a tour shows its dates, not a stay', (tester) async {
    await open(tester, [bookingReply()]);
    expect(find.text('10–13 Mar 2027'), findsOneWidget);
    expect(find.text('Arrive'), findsNothing);
    expect(find.textContaining('night'), findsNothing);
  });

  testWidgets("opens the trip's page, and back returns to the booking", (
    tester,
  ) async {
    api.on('GET', 'listings/apo-island', [
      FakeReply.json(200, {'data': fixture('catalog/tour.json')}),
    ]);
    await open(tester, [bookingReply()]);
    await tester.ensureVisible(find.text('See the trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See the trip'));
    await tester.pumpAndSettle();
    expect(location(), '/bookings/BK-QZTR-104233/trip/apo-island');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(location(), '/bookings/BK-QZTR-104233');
  });

  testWidgets('a trip no longer on sale has no page to open', (tester) async {
    final line =
        (booking()['lines']! as List<Object?>).single! as Map<String, Object?>;
    await open(tester, [
      bookingReply({
        'lines': [
          {...line, 'listing_slug': null, 'image_url': null},
        ],
      }),
    ]);
    expect(find.text('Apo Island Day Trip'), findsWidgets);
    expect(find.text('See the trip'), findsNothing);
  });

  testWidgets('an approved trip can be checked in to, whenever it is', (
    tester,
  ) async {
    await open(
      tester,
      [
        bookingReply({'status': 'approved', ...money(99800, paid: 99800)}),
      ],
      features: const ['catalog', 'bookings', 'qr_check_in'],
    );
    await tester.tap(find.text('Scan to check in'));
    await tester.pumpAndSettle();
    expect(location(), '/$_path/scan');
  });

  testWidgets('one waiting for approval cannot be checked in to', (
    tester,
  ) async {
    await open(
      tester,
      [bookingReply()],
      features: const ['catalog', 'bookings', 'qr_check_in'],
    );
    expect(find.text('Scan to check in'), findsNothing);
  });

  testWidgets('says why it was declined', (tester) async {
    await open(tester, [
      bookingReply({
        'status': 'rejected',
        'rejection_reason': 'The boat is under repair.',
      }),
    ]);
    expect(
      find.text('The agency declined this booking: The boat is under repair.'),
      findsOneWidget,
    );
    expect(find.text('Pay now'), findsNothing);
    expect(find.text('Cancel booking'), findsNothing);
  });

  testWidgets('one that is gone says so and can be tried again', (
    tester,
  ) async {
    await open(tester, [
      refusalReply(404, 'not_found', 'There is no such booking.'),
      bookingReply(),
    ]);
    expect(find.text('There is no such booking.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Apo Island Day Trip'), findsOneWidget);
  });

  testWidgets('payments that do not load leave the rest', (tester) async {
    api.on('GET', '$_path/payments', [
      const FakeReply.connectionError(),
      FakeReply.json(200, {
        'data': [payment()],
      }),
    ]);
    await open(tester, [bookingReply(money(99800, paid: 40000))]);
    expect(find.text('Apo Island Day Trip'), findsOneWidget);
    expect(find.text("We couldn't load the payments."), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Cash'), findsOneWidget);
  });

  group('the hold', () {
    testWidgets('counts down, then reads the booking again', (tester) async {
      await open(tester, [
        bookingReply(held(const Duration(hours: 1, minutes: 1))),
        bookingReply({
          ...held(const Duration(hours: 1, minutes: 1)),
          'status': 'expired',
        }),
      ]);
      expect(
        find.text(
          'Held for you until ${formatMoment(_now.add(const Duration(hours: 1, minutes: 1)), 'en')}',
        ),
        findsOneWidget,
      );
      expect(find.text('1 h 1 min left'), findsOneWidget);

      now = _now.add(const Duration(minutes: 2));
      await tester.pump(const Duration(minutes: 2));
      expect(find.text('59 min left'), findsOneWidget);

      now = _now.add(const Duration(hours: 1, seconds: 30));
      await tester.pump(const Duration(minutes: 1));
      expect(find.text('Less than a minute left'), findsOneWidget);

      now = _now.add(const Duration(hours: 1, minutes: 1, seconds: 1));
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();
      expect(find.text('Expired'), findsOneWidget);
      expect(find.text('Pay now'), findsNothing);
    });

    testWidgets('over but not released yet, it can still be paid', (
      tester,
    ) async {
      await open(tester, [bookingReply(held(const Duration(minutes: -1)))]);
      expect(find.textContaining('The hold is over'), findsOneWidget);
      expect(find.text('Pay now'), findsOneWidget);
    });

    testWidgets('over, it is read again each minute until released', (
      tester,
    ) async {
      final over = held(const Duration(minutes: -1));
      await open(tester, [
        bookingReply(over),
        bookingReply(over),
        bookingReply({...over, 'status': 'expired'}),
      ]);
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();
      expect(find.text('Pay now'), findsOneWidget);
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();
      expect(find.text('Expired'), findsOneWidget);
      final asked = api.requestsTo('GET', _path).length;
      await tester.pump(const Duration(minutes: 3));
      expect(api.requestsTo('GET', _path), hasLength(asked));
    });

    testWidgets('of days shows days', (tester) async {
      await open(tester, [
        bookingReply(held(const Duration(days: 2, hours: 3, minutes: 5))),
      ]);
      expect(find.text('2 d 3 h left'), findsOneWidget);
    });
  });

  group('paying', () {
    testWidgets("opens Stripe's page, and sees the payment arrive after "
        'coming back', (tester) async {
      api.on('POST', '$_path/payment-link', [paymentLinkReply(_stripe)]);
      await open(tester, [
        bookingReply(held(const Duration(hours: 5))),
        bookingReply(held(const Duration(hours: 5))),
        bookingReply(money(99800, paid: 99800)),
      ]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      expect(opened, [Uri.parse(_stripe)]);

      leaveAndReturn(tester);
      await tester.pump();
      await tester.pump();
      expect(find.text('Checking for your payment…'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      expect(find.text('Payment received. Thank you!'), findsOneWidget);
      expect(find.text('Paid'), findsWidgets);
      expect(find.text('Pay now'), findsNothing);
      await tester.pump(const Duration(minutes: 1));
    });

    testWidgets('says so when nothing arrives', (tester) async {
      api.on('POST', '$_path/payment-link', [paymentLinkReply(_stripe)]);
      await open(tester, [bookingReply()]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      leaveAndReturn(tester);
      await tester.pump();
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(find.text('Checking for your payment…'), findsNothing);
      expect(find.textContaining('No payment yet.'), findsOneWidget);
      expect(find.text('Pay now'), findsOneWidget);
    });

    testWidgets('leaving while it looks for the payment is safe', (
      tester,
    ) async {
      api.on('POST', '$_path/payment-link', [
        const FakeReply.json(200, {
          'data': {'url': 'https://checkout.stripe.com/c/pay/cs_test_1'},
        }),
      ]);
      await open(tester, [bookingReply()]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      leaveAndReturn(tester);
      await tester.pump();
      await tester.tap(find.byType(BackButton));
      await tester.pump(const Duration(seconds: 40));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('My bookings'), findsOneWidget);
    });

    testWidgets('a page that is not Stripe is never opened', (tester) async {
      api.on('POST', '$_path/payment-link', [
        paymentLinkReply('https://stripe.com.evil.ph/i/1'),
      ]);
      await open(tester, [bookingReply()]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      expect(opened, isEmpty);
      expect(find.text("We couldn't open the payment page."), findsOneWidget);
    });

    testWidgets('a phone without a browser says so', (tester) async {
      api.on('POST', '$_path/payment-link', [paymentLinkReply(_stripe)]);
      await open(tester, [bookingReply()], linksOpen: false);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      expect(find.text("We couldn't open the payment page."), findsOneWidget);
    });

    testWidgets('nothing left to pay reads the booking again', (tester) async {
      api.on('POST', '$_path/payment-link', [
        refusalReply(409, 'nothing_to_pay', 'It takes no card payment now.'),
      ]);
      await open(tester, [
        bookingReply(),
        bookingReply(money(99800, paid: 99800)),
      ]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      expect(find.text('Pay now'), findsNothing);
      expect(find.text('Paid'), findsWidgets);
    });

    testWidgets("shows the agency's words when cards are down", (tester) async {
      api.on('POST', '$_path/payment-link', [
        refusalReply(
          503,
          'payment_provider_unavailable',
          'Card payments cannot be started right now.',
        ),
      ]);
      await open(tester, [bookingReply()]);
      await tester.tap(find.text('Pay now'));
      await tester.pumpAndSettle();
      expect(
        find.text('Card payments cannot be started right now.'),
        findsOneWidget,
      );
    });

    testWidgets('is at the agency without the feature', (tester) async {
      await open(
        tester,
        [bookingReply()],
        features: const ['catalog', 'bookings'],
      );
      expect(find.textContaining('Pay at the agency.'), findsOneWidget);
      expect(find.text('Pay now'), findsNothing);
    });

    testWidgets('waits while the agency is paused', (tester) async {
      await open(tester, [bookingReply()], readOnly: true);
      final pay = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(pay.onPressed, isNull);
    });
  });

  testWidgets('coming back offline keeps the booking on screen', (
    tester,
  ) async {
    await open(tester, [bookingReply(), const FakeReply.connectionError()]);
    leaveAndReturn(tester);
    await tester.pumpAndSettle();
    expect(find.text('Apo Island Day Trip'), findsOneWidget);
  });

  group('cancelling', () {
    testWidgets('asks first, with a reason', (tester) async {
      api.on('POST', '$_path/cancel', [
        bookingReply({'status': 'cancelled'}),
      ]);
      await open(tester, [
        bookingReply(),
        bookingReply({'status': 'cancelled'}),
      ]);
      await tester.tap(find.text('Cancel booking'));
      await tester.pumpAndSettle();
      expect(find.text('Cancel this booking?'), findsOneWidget);
      expect(find.textContaining("doesn't return"), findsNothing);
      await tester.enterText(find.byType(TextFormField), ' Plans changed ');
      await tester.tap(find.widgetWithText(FilledButton, 'Cancel booking'));
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', '$_path/cancel').single.data, {
        'reason': 'Plans changed',
      });
      expect(find.text('Cancel this booking?'), findsNothing);
      expect(find.text('Cancelled'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Cancelled (1)'));
      await tester.tap(find.text('Cancelled (1)'));
      await tester.pumpAndSettle();
      expect(find.text('Cancelled'), findsOneWidget);
    });

    testWidgets('says the money is not returned', (tester) async {
      await open(tester, [
        bookingReply({'status': 'approved', ...money(99800, paid: 99800)}),
      ]);
      await tester.tap(find.text('Cancel booking'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining("Cancelling doesn't return the ₱998.00 you paid"),
        findsOneWidget,
      );
      await tester.tap(find.text('Keep it'));
      await tester.pumpAndSettle();
      expect(api.requestsTo('POST', '$_path/cancel'), isEmpty);
    });

    testWidgets('stays open to say why it failed', (tester) async {
      api.on('POST', '$_path/cancel', [
        validationReply({
          'approval': ['BK-QZTR-104233 is already closed.'],
        }),
      ]);
      await open(tester, [bookingReply()]);
      await tester.tap(find.text('Cancel booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Cancel booking'));
      await tester.pumpAndSettle();
      expect(find.text('BK-QZTR-104233 is already closed.'), findsOneWidget);
    });

    testWidgets('closing after a failure reads the booking again', (
      tester,
    ) async {
      api.on('POST', '$_path/cancel', [const FakeReply.connectionError()]);
      await open(tester, [
        bookingReply(),
        bookingReply({'status': 'cancelled'}),
      ]);
      await tester.tap(find.text('Cancel booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Cancel booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keep it'));
      await tester.pumpAndSettle();
      expect(find.text('Cancelled'), findsOneWidget);
    });

    testWidgets('shows it cancelled even when it cannot be read again', (
      tester,
    ) async {
      api.on('POST', '$_path/cancel', [
        bookingReply({'status': 'cancelled'}),
      ]);
      await open(tester, [bookingReply(), const FakeReply.connectionError()]);
      await tester.tap(find.text('Cancel booking'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Cancel booking'));
      await tester.pumpAndSettle();
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('Pay now'), findsNothing);
    });
  });

  group('a refund', () {
    final paid = {'status': 'approved', ...money(99800, paid: 99800)};

    testWidgets('asks for everything, or for part of it', (tester) async {
      api.on('POST', '$_path/refunds', [
        FakeReply.json(201, {'data': refund()}),
      ]);
      await open(tester, [
        bookingReply(paid),
        bookingReply({
          ...paid,
          'refunds': [
            refund({'amount': php(50050), 'type': 'partial'}),
          ],
        }),
      ]);
      await tester.tap(find.text('Ask for a refund'));
      await tester.pumpAndSettle();
      expect(find.text('Everything, ₱998.00'), findsOneWidget);
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      expect(find.text('Tell the agency why'), findsOneWidget);
      expect(api.requestsTo('POST', '$_path/refunds'), isEmpty);

      await tester.tap(find.text('Part of it'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), '1000');
      await tester.enterText(find.byType(TextFormField).at(1), 'We were ill.');
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      expect(find.text('Enter an amount up to ₱998.00'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), '500.50');
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', '$_path/refunds').single.data, {
        'reason': 'We were ill.',
        'amount': 50050,
      });
      expect(find.text('Waiting for the agency'), findsOneWidget);
      expect(find.text('₱500.50'), findsOneWidget);
      expect(find.text('Ask for a refund'), findsNothing);
    });

    testWidgets('leaves the amount out for all of it', (tester) async {
      api.on('POST', '$_path/refunds', [
        FakeReply.json(201, {'data': refund()}),
      ]);
      await open(tester, [bookingReply(paid)]);
      await tester.tap(find.text('Ask for a refund'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'We were ill.');
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      expect(api.requestsTo('POST', '$_path/refunds').single.data, {
        'reason': 'We were ill.',
      });
    });

    testWidgets('shows why it cannot be asked for', (tester) async {
      api.on('POST', '$_path/refunds', [
        validationReply({
          'refund': ['A refund is already waiting for a decision.'],
        }),
      ]);
      await open(tester, [bookingReply(paid)]);
      await tester.tap(find.text('Ask for a refund'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'We were ill.');
      await tester.tap(find.text('Send request'));
      await tester.pumpAndSettle();
      expect(
        find.text('A refund is already waiting for a decision.'),
        findsOneWidget,
      );
      // It may have got through: the booking is read again.
      expect(api.requestsTo('GET', _path), hasLength(2));
    });

    testWidgets('shows what the agency decided', (tester) async {
      await open(tester, [
        bookingReply({
          ...paid,
          'refunds': [
            refund({'status': 'rejected', 'decision_reason': 'Too late.'}),
            refund({'id': 13, 'status': 'failed'}),
          ],
        }),
      ]);
      expect(find.text('Declined'), findsOneWidget);
      expect(find.text('The agency: Too late.'), findsOneWidget);
      expect(find.text('Delayed'), findsOneWidget);
      expect(find.textContaining('still owes you'), findsOneWidget);
    });

    testWidgets('is not offered without the feature', (tester) async {
      await open(tester, [bookingReply(paid)], features: const ['catalog']);
      expect(find.text('Ask for a refund'), findsNothing);
      expect(find.text('Cancel booking'), findsOneWidget);
    });
  });

  testWidgets('fits a small phone with double-size text', (tester) async {
    await tester.runAsync(loadAppFonts);
    api.on('GET', '$_path/payments', [
      FakeReply.json(200, {
        'data': [payment()],
      }),
    ]);
    await open(
      tester,
      [
        bookingReply({
          ...held(const Duration(hours: 11, minutes: 42)),
          'refunds': [
            refund({'status': 'rejected', 'decision_reason': 'Too late.'}),
          ],
        }),
      ],
      size: const Size(320, 640),
      textScale: 2,
    );
    await tester.ensureVisible(find.text('Cancel booking'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel booking'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
