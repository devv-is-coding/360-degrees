import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/features/check_in/presentation/qr_code_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/lifecycle.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

const _path = 'bookings/BK-QZTR-104233';

final _now = DateTime.utc(2026, 12, 18, 4);

FakeReply _code(String code, {DateTime? expiresAt}) => FakeReply.json(200, {
  'data': {
    'code': code,
    'expires_at': (expiresAt ?? _now.add(const Duration(minutes: 10)))
        .toIso8601String(),
  },
});

void main() {
  late FakeApi api;
  late ProviderContainer container;
  late List<bool> awake;

  final stay = {
    'status': 'approved',
    'lines': [
      {
        ...(booking()['lines']! as List<Object?>).single!
            as Map<String, Object?>,
        'listing_name': 'Hotel Palwa',
        'listing_slug': 'hotel-palwa',
        'type': 'hotel',
        'starts_on': '2026-12-18',
        'ends_on': '2026-12-20',
        'nights': 2,
      },
    ],
  };

  setUp(() {
    awake = [];
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'bookings', [
        listingsPage([booking(stay)]),
      ])
      ..on('GET', _path, [bookingReply(stay)])
      ..on('GET', '$_path/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('GET', '$_path/qr', [_code('first'), _code('second')]);
  });

  Future<void> open(
    WidgetTester tester, {
    DateTime Function()? now,
    List<String> features = const ['catalog', 'bookings', 'qr_check_in'],
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      now: now ?? () => _now,
      size: size,
      textScale: textScale,
      awake: awake,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/$_path/code');
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  String shown(WidgetTester tester) =>
      tester.widget<QrCodeView>(find.byType(QrCodeView)).code;

  int asked() => api.requestsTo('GET', '$_path/qr').length;

  /// Leaves, so no timer outlives the test.
  Future<void> leave(WidgetTester tester) async {
    container.read(appRouterProvider).go('/$_path');
    await tester.pumpAndSettle();
  }

  testWidgets('shows the code, and keeps the screen on until it is left', (
    tester,
  ) async {
    await open(tester);
    expect(shown(tester), 'first');
    expect(find.text('Hotel Palwa'), findsOneWidget);
    expect(find.textContaining('front desk'), findsOneWidget);
    expect(awake, [true]);

    await leave(tester);
    expect(awake, [true, false]);
  });

  testWidgets('opening it again asks for a fresh one', (tester) async {
    await open(tester);
    await leave(tester);
    container.read(appRouterProvider).go('/$_path/code');
    await tester.pumpAndSettle();
    expect(shown(tester), 'second');
    await leave(tester);
  });

  testWidgets('a new code comes before the old one runs out', (tester) async {
    await open(tester);
    await tester.pump(const Duration(minutes: 9));
    expect(asked(), 1);
    await tester.pump(const Duration(seconds: 45));
    await tester.pumpAndSettle();
    expect(asked(), 2);
    expect(shown(tester), 'second');
    await leave(tester);
  });

  testWidgets('coming back to the app asks for a fresh one', (tester) async {
    await open(tester);
    comeBack(tester);
    await tester.pumpAndSettle();
    expect(shown(tester), 'second');
    await leave(tester);
  });

  testWidgets('a phone clock ahead does not reload the code in a loop', (
    tester,
  ) async {
    await open(tester, now: () => _now.add(const Duration(hours: 3)));
    expect(shown(tester), 'first');
    await tester.pump(const Duration(seconds: 20));
    await tester.pumpAndSettle();
    expect(asked(), 1);
    await leave(tester);
  });

  testWidgets('a phone clock behind does not keep a dead code', (tester) async {
    await open(tester, now: () => _now.subtract(const Duration(hours: 3)));
    await tester.pump(const Duration(minutes: 10));
    await tester.pumpAndSettle();
    expect(shown(tester), 'second');
    await leave(tester);
  });

  testWidgets('a code that ran out without a connection is not shown', (
    tester,
  ) async {
    var isOffline = false;
    api.answer(
      'GET',
      '$_path/qr',
      (_) => isOffline
          ? const FakeReply.connectionError()
          : _code(asked() == 1 ? 'first' : 'later'),
    );
    await open(tester);
    isOffline = true;
    await tester.pump(const Duration(minutes: 9, seconds: 31));
    await tester.pumpAndSettle();
    // Still good for a moment.
    expect(shown(tester), 'first');
    await tester.pump(const Duration(seconds: 30));
    await tester.pumpAndSettle();
    expect(find.byType(QrCodeView), findsNothing);

    isOffline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(shown(tester), 'later');
    await leave(tester);
  });

  testWidgets('asks again by itself when the connection is back', (
    tester,
  ) async {
    var isOffline = false;
    api.answer(
      'GET',
      '$_path/qr',
      (_) => isOffline
          ? const FakeReply.connectionError()
          : _code(asked() == 1 ? 'first' : 'later'),
    );
    await open(tester);
    isOffline = true;
    comeBack(tester);
    await tester.pumpAndSettle();
    expect(shown(tester), 'first');

    isOffline = false;
    await tester.pump(const Duration(seconds: 20));
    await tester.pumpAndSettle();
    expect(shown(tester), 'later');
    await leave(tester);
  });

  testWidgets('a code that ran out while the phone slept is not shown', (
    tester,
  ) async {
    // Timers stand still while a phone sleeps; its clock does not.
    var now = _now;
    api.on('GET', '$_path/qr', [
      _code('first'),
      const FakeReply.connectionError(),
    ]);
    await open(tester, now: () => now);
    now = now.add(const Duration(minutes: 20));
    comeBack(tester);
    await tester.pumpAndSettle();
    expect(find.byType(QrCodeView), findsNothing);
    expect(find.text('Try again'), findsOneWidget);
    await leave(tester);
  });

  testWidgets('a trip with a tour too: a quick scan at the desk is noticed', (
    tester,
  ) async {
    final line = (stay['lines']! as List<Object?>).single;
    final both = {
      ...stay,
      'lines': [
        line,
        {...(line! as Map<String, Object?>), 'type': 'tour', 'nights': null},
      ],
    };
    api.on('GET', _path, [bookingReply(both)]);
    await open(tester);
    await leave(tester);
    // Its page has read the booking; the desk scans before this screen looks for itself.
    api.on('GET', _path, [
      bookingReply({...both, 'fulfilment_status': 'checked_in'}),
    ]);
    container.read(appRouterProvider).go('/$_path/code');
    await tester.pump();
    await tester.pump(const Duration(seconds: 11));
    await tester.pumpAndSettle();
    expect(find.text("You're checked in"), findsOneWidget);
    await leave(tester);
  });

  testWidgets('says so once the front desk has scanned it', (tester) async {
    api.on('GET', _path, [
      bookingReply(stay),
      bookingReply(stay),
      bookingReply({...stay, 'fulfilment_status': 'checked_in'}),
    ]);
    await open(tester);
    await tester.pump(const Duration(seconds: 11));
    await tester.pump(const Duration(seconds: 11));
    await tester.pumpAndSettle();
    expect(find.text("You're checked in"), findsOneWidget);
    expect(find.byType(QrCodeView), findsNothing);
    final reads = api.requestsTo('GET', _path).length;
    await tester.pump(const Duration(minutes: 1));
    expect(api.requestsTo('GET', _path), hasLength(reads));

    await tester.tap(find.text('Back to the booking'));
    await tester.pumpAndSettle();
    expect(location(), '/$_path');
  });

  testWidgets("shows the agency's words when there is no code", (tester) async {
    api.on('GET', '$_path/qr', [
      const FakeReply.json(409, {
        'error': {
          'code': 'qr_unavailable',
          'message': 'BK-QZTR-104233 cannot be checked in.',
        },
      }),
    ]);
    await open(tester);
    expect(find.text('BK-QZTR-104233 cannot be checked in.'), findsOneWidget);
    expect(find.byType(QrCodeView), findsNothing);
    await leave(tester);
  });

  testWidgets('is not there without the feature', (tester) async {
    await open(tester, features: const ['catalog', 'bookings']);
    expect(find.byType(QrCodeView), findsNothing);
    expect(asked(), 0);
  });

  for (final (size, scale) in [
    (const Size(320, 568), 2.0),
    (const Size(800, 360), 1.0),
  ]) {
    testWidgets('fits $size at $scale text size, the code whole', (
      tester,
    ) async {
      await tester.runAsync(loadAppFonts);
      await open(tester, size: size, textScale: scale);
      expect(tester.takeException(), isNull);
      final code = tester.getSize(find.byType(QrCodeView));
      expect(code.width, code.height);
      expect(code.width, greaterThanOrEqualTo(240));
      expect(code.width, lessThanOrEqualTo(size.shortestSide));
      await leave(tester);
    });
  }
}
