import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_stop_scanner.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

const _path = 'bookings/BK-QZTR-104233';

void main() {
  late FakeApi api;
  late ProviderContainer container;
  late FakeStopScanner scanner;

  final trip = {'status': 'approved'};

  setUp(() {
    scanner = FakeStopScanner();
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'bookings', [
        listingsPage([booking(trip)]),
      ])
      ..on('GET', _path, [bookingReply(trip)])
      ..on('GET', '$_path/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ])
      ..on('POST', 'check-ins', [
        FakeReply.json(201, {'data': fixture('check_in/stop.json')}),
      ]);
  });

  Future<void> open(
    WidgetTester tester, {
    List<String> features = const ['catalog', 'bookings', 'qr_check_in'],
    Size size = const Size(400, 900),
    double textScale = 1,
    bool readOnly = false,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: features,
      token: 't1',
      size: size,
      textScale: textScale,
      readOnly: readOnly,
      scanner: scanner,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/$_path/scan');
    await tester.pumpAndSettle();
  }

  String location() =>
      container.read(appRouterProvider).routeInformationProvider.value.uri.path;

  List<Object?> sent() => [
    for (final request in api.requestsTo('POST', 'check-ins')) request.data,
  ];

  testWidgets('one scan sends one check-in, and says where', (tester) async {
    final answer = Completer<void>();
    api.hold('POST', 'check-ins', answer.future);
    await open(tester);
    expect(find.textContaining("guide's phone"), findsOneWidget);

    // The camera sees the same code many times a second.
    final see = scanner.onCode!;
    see('scanned');
    see('scanned');
    await tester.pump();
    see('scanned');
    await tester.pump();
    expect(find.text('Checking you in…'), findsOneWidget);
    expect(scanner.isOn, isFalse);
    answer.complete();
    await tester.pumpAndSettle();

    expect(sent(), [
      {'booking': 'BK-QZTR-104233', 'code': 'scanned'},
    ]);
    expect(find.text("You're checked in"), findsOneWidget);
    expect(find.textContaining('Apo Island'), findsOneWidget);

    // It is checked in now: read again.
    expect(api.requestsTo('GET', _path), hasLength(2));

    await tester.tap(find.text('Back to the booking'));
    await tester.pumpAndSettle();
    expect(location(), '/$_path');
  });

  testWidgets('a code that is refused says why, and scans again', (
    tester,
  ) async {
    api.on('POST', 'check-ins', [
      validationReply({
        'qr': ['This QR code has expired. Scan a fresh one.'],
      }),
      FakeReply.json(201, {'data': fixture('check_in/stop.json')}),
    ]);
    await open(tester);
    scanner.onCode!('old');
    await tester.pumpAndSettle();
    expect(
      find.text('This QR code has expired. Scan a fresh one.'),
      findsOneWidget,
    );
    expect(scanner.isOn, isFalse);

    await tester.tap(find.text('Scan again'));
    await tester.pumpAndSettle();
    expect(scanner.isOn, isTrue);
    scanner.onCode!('new');
    await tester.pumpAndSettle();
    expect(find.text("You're checked in"), findsOneWidget);
    expect((sent().last! as Map)['code'], 'new');
  });

  testWidgets('a booking that cannot be checked in says why', (tester) async {
    api.on('POST', 'check-ins', [
      validationReply({
        'booking': ['BK-QZTR-104233 is completed, so it cannot be checked in.'],
      }),
    ]);
    await open(tester);
    scanner.onCode!('scanned');
    await tester.pumpAndSettle();
    expect(find.textContaining('is completed'), findsOneWidget);
    expect(find.text('Scan again'), findsNothing);
    await tester.tap(find.text('Back to the booking'));
    await tester.pumpAndSettle();
    expect(location(), '/$_path');
  });

  testWidgets('offline keeps the code for another try', (tester) async {
    api.on('POST', 'check-ins', [
      const FakeReply.connectionError(),
      FakeReply.json(201, {'data': fixture('check_in/stop.json')}),
    ]);
    await open(tester);
    scanner.onCode!('scanned');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(sent(), hasLength(2));
    expect(sent().last, sent().first);
    expect(find.text("You're checked in"), findsOneWidget);
  });

  testWidgets('a lost answer does not say they are not checked in', (
    tester,
  ) async {
    // The first try got through, only its answer did not.
    api.on('POST', 'check-ins', [
      const FakeReply.connectionError(),
      validationReply({
        'qr': ['You already checked in at Apo Island.'],
      }),
    ]);
    await open(tester);
    final reads = api.requestsTo('GET', _path).length;
    scanner.onCode!('scanned');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('You already checked in at Apo Island.'), findsOneWidget);
    expect(find.text("You're not checked in"), findsNothing);
    // What the app knows of the booking is out of date.
    expect(api.requestsTo('GET', _path).length, greaterThan(reads));
  });

  testWidgets('leaving while it is sent still brings the booking up to date', (
    tester,
  ) async {
    final answer = Completer<void>();
    api.hold('POST', 'check-ins', answer.future);
    await open(tester);
    scanner.onCode!('scanned');
    await tester.pump();
    container.read(appRouterProvider).go('/$_path');
    await tester.pumpAndSettle();
    final reads = api.requestsTo('GET', _path).length;
    answer.complete();
    await tester.pumpAndSettle();
    expect(api.requestsTo('GET', _path), hasLength(reads + 1));
  });

  testWidgets('a session that ended leads to signing in', (tester) async {
    api.on('POST', 'check-ins', [
      const FakeReply.json(401, {
        'error': {'code': 'unauthenticated', 'message': 'Sign in.'},
      }),
    ]);
    await open(tester);
    scanner.onCode!('scanned');
    await tester.pumpAndSettle();
    expect(location(), '/sign-in');
    expect(scanner.isOn, isFalse);
  });

  testWidgets('a paused agency checks nobody in', (tester) async {
    await open(tester, readOnly: true);
    expect(scanner.isOn, isFalse);
    expect(find.text('The agency is paused.'), findsOneWidget);
  });

  testWidgets('is not there without the feature', (tester) async {
    await open(tester, features: const ['catalog', 'bookings']);
    expect(scanner.isOn, isFalse);
  });

  testWidgets('fits a small phone at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    api.on('POST', 'check-ins', [
      validationReply({
        'qr': ['A long answer of the agency about this code. ' * 4],
      }),
      FakeReply.json(201, {'data': fixture('check_in/stop.json')}),
    ]);
    await open(tester, size: const Size(320, 568), textScale: 2);
    expect(tester.takeException(), isNull);
    scanner.onCode!('a');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Scan again'));
    await tester.tap(find.text('Scan again'));
    await tester.pumpAndSettle();
    scanner.onCode!('b');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
