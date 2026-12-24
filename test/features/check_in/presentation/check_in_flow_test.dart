import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/features/check_in/presentation/qr_code_view.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_stop_scanner.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

const _path = 'bookings/BK-QZTR-104233';

void main() {
  testWidgets('a tour with a stay: checks in at a stop, then at the hotel', (
    tester,
  ) async {
    final tour =
        (booking()['lines']! as List<Object?>).single! as Map<String, Object?>;
    Map<String, Object?> trip(String fulfilment) => {
      'status': 'approved',
      'fulfilment_status': fulfilment,
      ...money(99800, paid: 99800),
      'lines': [
        {...tour, 'starts_on': '2026-12-18', 'ends_on': '2026-12-20'},
        {
          ...tour,
          'listing_name': 'Hotel Palwa',
          'listing_slug': 'hotel-palwa',
          'type': 'hotel',
          'nights': 2,
          'starts_on': '2026-12-18',
          'ends_on': '2026-12-20',
        },
      ],
    };
    var fulfilment = 'not_started';
    final api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'destinations', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..answer(
        'GET',
        'bookings',
        (_) => listingsPage([booking(trip(fulfilment))]),
      )
      ..answer('GET', _path, (_) => bookingReply(trip(fulfilment)))
      ..on('GET', '$_path/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..answer('POST', 'check-ins', (_) {
        fulfilment = 'checked_in';
        return FakeReply.json(201, {'data': fixture('check_in/stop.json')});
      })
      ..on('GET', '$_path/qr', [
        FakeReply.json(200, {'data': fixture('check_in/booking_code.json')}),
      ]);
    final scanner = FakeStopScanner();
    final container = await pumpApp(
      tester,
      api,
      features: const ['catalog', 'bookings', 'qr_check_in'],
      token: 't1',
      size: const Size(400, 1600),
      scanner: scanner,
    );
    await tester.pumpAndSettle();
    final router = container.read(appRouterProvider)..go('/bookings');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Scan to check in'));
    await tester.pumpAndSettle();
    scanner.onCode!('scanned');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to the booking'));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/$_path');

    // The hotel is still to come, and the tour has more stops.
    expect(find.text('Scan to check in'), findsOneWidget);
    await tester.tap(find.text('Show my code'));
    await tester.pumpAndSettle();
    expect(find.byType(QrCodeView), findsOneWidget);
    await tester.pump(const Duration(seconds: 11));
    await tester.pumpAndSettle();
    // Checked in to the tour, not here.
    expect(find.byType(QrCodeView), findsOneWidget);
    expect(find.text("You're checked in"), findsNothing);

    router.go('/bookings');
    await tester.pumpAndSettle();
  });
}
