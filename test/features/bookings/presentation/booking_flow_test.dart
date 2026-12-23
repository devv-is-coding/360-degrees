import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

void main() {
  testWidgets('a guest finds a tour, signs in, books it, pays, and sees it '
      'paid in their bookings', (tester) async {
    final tour = {
      ...fixture('catalog/tour.json')! as Map<String, Object?>,
      'departs_on': '2027-03-01',
      'returns_on': '2027-03-12',
    };
    final unpaid = {...booking(), 'expires_at': '2026-12-18T16:00:00+00:00'};
    final paid = {...unpaid, ...money(99800, paid: 99800)};
    var arrived = false;
    var booked = false;
    final opened = <Uri>[];
    final api = FakeApi()
      ..on('GET', 'listings', [
        listingsPage([tour]),
      ])
      ..on('GET', 'listings/japan-discovery', [
        FakeReply.json(200, {'data': tour}),
      ])
      ..on('GET', 'listings/japan-discovery/availability', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('POST', 'auth/login', [signedInReply()])
      ..on('GET', 'me', [meReply()])
      ..answer('POST', 'bookings', (_) {
        booked = true;
        return bookingReply(unpaid, 201);
      })
      ..answer(
        'GET',
        'bookings',
        (_) => listingsPage([if (booked) arrived ? paid : unpaid]),
      )
      ..answer(
        'GET',
        'bookings/BK-QZTR-104233',
        (_) => bookingReply(arrived ? paid : unpaid),
      )
      ..answer(
        'GET',
        'bookings/BK-QZTR-104233/payments',
        (_) => FakeReply.json(200, {
          'data': [
            if (arrived) payment({'method': 'stripe', 'amount': php(99800)}),
          ],
        }),
      )
      ..on('POST', 'bookings/BK-QZTR-104233/payment-link', [
        paymentLinkReply('https://invoice.stripe.com/i/acct_1/test_1'),
      ]);
    final container = await pumpApp(
      tester,
      api,
      features: const ['catalog', 'inventory', 'bookings', 'stripe_payments'],
      size: const Size(400, 3000),
      opened: opened,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(tour['name']! as String));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Book'));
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

    await tester.tap(find.byTooltip(RegExp('^One more: How many,')).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(RegExp('^One more: How many,')).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Book now'));
    await tester.pumpAndSettle();
    expect(find.text('12 h 0 min left'), findsOneWidget);

    await tester.tap(find.text('Pay now'));
    await tester.pumpAndSettle();
    expect(opened.single.host, 'invoice.stripe.com');
    arrived = true;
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
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Pay now'), findsNothing);
    expect(find.text('Card, online'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(
      container.read(appRouterProvider).routeInformationProvider.value.uri.path,
      '/bookings',
    );
    expect(find.text('Paid'), findsOneWidget);
    expect(api.requestsTo('POST', 'bookings'), hasLength(1));
  });
}
