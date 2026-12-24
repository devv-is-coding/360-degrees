import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/account_replies.dart';
import '../support/booking_replies.dart';
import '../support/catalog_replies.dart';
import '../support/chat_replies.dart';
import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/notification_replies.dart';
import '../support/pump_app.dart';
import '../support/real_fonts.dart';
import '../support/wishlist_replies.dart';

const _booking = 'bookings/BK-QZTR-104233';

const _features = [
  'catalog',
  'inventory',
  'bookings',
  'reviews',
  'chat',
  'notifications',
  'qr_check_in',
  'stripe_payments',
  'itinerary_map',
];

/// Every screen a customer can open, as `path: signed in`.
const _screens = {
  '/explore': false,
  '/explore/apo-island-day-trip': false,
  '/explore/apo-island-day-trip/book': true,
  '/bookings': true,
  '/$_booking': true,
  '/$_booking/code': true,
  '/$_booking/scan': true,
  '/$_booking/review': true,
  '/help': true,
  '/help/chat': true,
  '/notifications': true,
  '/account': true,
  '/account/saved': true,
  '/account/profile': true,
  '/account/email': true,
  '/account/password': true,
  '/account/devices': true,
  '/sign-in': false,
  '/sign-in/new': false,
  '/sign-in/forgot': false,
};

/// Everything answers, with something in every list.
FakeApi _api() {
  final line =
      (booking()['lines']! as List<Object?>).single! as Map<String, Object?>;
  final trip = {
    'status': 'approved',
    ...money(99800),
    'lines': [
      {...line, 'starts_on': '2026-12-19', 'ends_on': '2026-12-20'},
      {
        ...line,
        'listing_name': 'Hotel Palwa',
        'type': 'hotel',
        'nights': 1,
        'starts_on': '2026-12-19',
        'ends_on': '2026-12-20',
      },
    ],
  };
  return FakeApi()
    ..on('GET', 'listings', [
      listingsPage([listingItem('a'), listingItem('b')]),
    ])
    ..on('GET', 'listings/apo-island-day-trip', [
      FakeReply.json(200, {'data': fixture('catalog/tour.json')}),
    ])
    ..on('GET', 'listings/apo-island-day-trip/availability', [
      const FakeReply.json(200, {'data': <Object?>[]}),
    ])
    ..on('GET', 'destinations', [
      FakeReply.json(200, {
        'data': [fixture('catalog/destination.json')],
      }),
    ])
    ..on('GET', 'wishlist', [
      wishlistReply(['a']),
    ])
    ..on('GET', 'me', [meReply()])
    ..on('GET', 'auth/sessions', [
      FakeReply.json(200, fixture('account/sessions.json')),
    ])
    ..on('GET', 'bookings', [
      listingsPage([booking(trip)]),
    ])
    ..on('GET', _booking, [bookingReply(trip)])
    ..on('GET', '$_booking/payments', [
      FakeReply.json(200, {
        'data': [payment()],
      }),
    ])
    ..on('GET', '$_booking/qr', [
      FakeReply.json(200, {'data': fixture('check_in/booking_code.json')}),
    ])
    ..on('GET', 'notifications', [
      notificationsPage([notification()], unread: 1),
    ])
    ..on('GET', 'chat-requests/current', [noChatReply])
    ..on('GET', 'assistant/context', [assistantContextReply()]);
}

/// Android's own rules, which its accessibility scanner checks too: what can be tapped is large
/// enough and has words for a screen reader. How text stands out is checked on the theme's own
/// colours (theme/app_theme_test.dart): Flutter's check reads them off a small picture, where
/// the soft edges of thin letters pass for the letters.
void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    for (final MapEntry(key: path, value: signedIn) in _screens.entries) {
      testWidgets('$path in ${mode.name} mode can be used by everyone', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        await tester.runAsync(loadAppFonts);
        final container = await pumpApp(
          tester,
          _api(),
          features: _features,
          token: signedIn ? 't1' : null,
          savedThemeMode: mode,
        );
        await tester.pumpAndSettle();
        final router = container.read(appRouterProvider)..go(path);
        await tester.pumpAndSettle();
        expect(router.routeInformationProvider.value.uri.path, path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

        router.go('/explore');
        await tester.pumpAndSettle();
        semantics.dispose();
      });
    }
  }
}
