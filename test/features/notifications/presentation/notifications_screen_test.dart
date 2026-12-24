import 'dart:async';

import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/lifecycle.dart';
import '../../../support/notification_replies.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

const _next =
    'https://dumaguete.devv-travels.world/api/v1/notifications?page=2';

void main() {
  late FakeApi api;
  late ProviderContainer container;

  final welcome = notification({
    'id': 1,
    'type': 'user_registered',
    'title': 'Welcome',
    'message': 'Your account is ready.',
    'booking_reference': null,
    'read': true,
  });

  setUp(
    () => api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()])
      ..on('GET', 'notifications', [
        notificationsPage([notification(), welcome], unread: 1),
      ])
      ..on('POST', 'notifications/88/read', [
        FakeReply.json(200, {
          'data': notification({'read': true}),
        }),
      ])
      ..on('POST', 'notifications/read-all', [const FakeReply.text(204, '')]),
  );

  Future<void> start(
    WidgetTester tester, {
    String? token = 't1',
    List<String> features = const ['catalog', 'bookings', 'notifications'],
    bool readOnly = false,
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      token: token,
      features: features,
      readOnly: readOnly,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
  }

  Finder inBar(String text) => find.descendant(
    of: find.byType(NavigationBar),
    matching: find.text(text),
  );

  Future<void> openTab(WidgetTester tester) async {
    await tester.tap(inBar('Alerts'));
    await tester.pumpAndSettle();
  }

  int reads() => api.requestsTo('GET', 'notifications').length;

  testWidgets('the tab carries how many are unread, in the whole feed', (
    tester,
  ) async {
    api.on('GET', 'notifications', [
      notificationsPage([notification()], unread: 15, next: _next),
    ]);
    await start(tester);
    expect(inBar('15'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('15 unread')), findsOneWidget);
  });

  testWidgets('a hundred and more is 99+, and none is no number', (
    tester,
  ) async {
    api.on('GET', 'notifications', [
      notificationsPage([notification()], unread: 100),
      notificationsPage([welcome], unread: 0),
    ]);
    await start(tester);
    expect(inBar('99+'), findsOneWidget);
    await openTab(tester);
    expect(inBar('99+'), findsNothing);
    expect(inBar('0'), findsNothing);
    expect(find.text("You're all caught up."), findsOneWidget);
    expect(find.text('Mark all as read'), findsNothing);
  });

  testWidgets('a guest has no number, and nothing is asked', (tester) async {
    await start(tester, token: null);
    expect(reads(), 0);
  });

  testWidgets('shows it is loading, then the news', (tester) async {
    final answer = Completer<void>();
    api.hold('GET', 'notifications', answer.future);
    await start(tester);
    await tester.tap(inBar('Alerts'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    answer.complete();
    await tester.pumpAndSettle();
    expect(find.text('Booking approved'), findsOneWidget);
    expect(
      find.text('Your booking BK-QZTR-104233 is confirmed.'),
      findsOneWidget,
    );
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('1 new since you last looked.'), findsOneWidget);
    // Only the unread one says so.
    expect(find.bySemanticsLabel(RegExp('New')), findsOneWidget);
  });

  testWidgets('opening news marks it read and opens its booking', (
    tester,
  ) async {
    api
      ..on('GET', 'bookings', [
        listingsPage([booking()]),
      ])
      ..on('GET', 'bookings/BK-QZTR-104233', [bookingReply()])
      ..on('GET', 'bookings/BK-QZTR-104233/payments', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Booking approved'));
    await tester.pumpAndSettle();
    expect(
      container.read(appRouterProvider).routeInformationProvider.value.uri.path,
      '/bookings/BK-QZTR-104233',
    );
    expect(api.requestsTo('POST', 'notifications/88/read'), hasLength(1));
    expect(inBar('1'), findsNothing);
  });

  testWidgets('news about no booking is only marked read, once', (
    tester,
  ) async {
    api.on('GET', 'notifications', [
      notificationsPage([
        notification({'booking_reference': null}),
      ], unread: 1),
    ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Booking approved'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Booking approved'));
    await tester.pumpAndSettle();
    expect(api.requestsTo('POST', 'notifications/88/read'), hasLength(1));
    expect(find.text("You're all caught up."), findsOneWidget);
  });

  testWidgets('a mark that fails comes back unread', (tester) async {
    api
      ..on('GET', 'notifications', [
        notificationsPage([
          notification({'booking_reference': null}),
        ], unread: 1),
      ])
      ..on('POST', 'notifications/88/read', [
        const FakeReply.connectionError(),
      ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Booking approved'));
    await tester.pumpAndSettle();
    expect(inBar('1'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('New')), findsOneWidget);
  });

  testWidgets('marks all read', (tester) async {
    api.on('GET', 'notifications', [
      notificationsPage([notification()], unread: 15),
      notificationsPage([notification()], unread: 15),
      notificationsPage([
        notification({'read': true}),
      ], unread: 0),
    ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Mark all as read'));
    await tester.pumpAndSettle();
    expect(api.requestsTo('POST', 'notifications/read-all'), hasLength(1));
    expect(inBar('15'), findsNothing);
    expect(find.text("You're all caught up."), findsOneWidget);
  });

  testWidgets('says why when marking all fails', (tester) async {
    api.on('POST', 'notifications/read-all', [
      const FakeReply.connectionError(),
    ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Mark all as read'));
    await tester.pumpAndSettle();
    expect(find.textContaining("You're offline"), findsOneWidget);
    expect(inBar('1'), findsOneWidget);
  });

  testWidgets('a read-only agency marks nothing read', (tester) async {
    await start(tester, readOnly: true, features: const ['notifications']);
    await openTab(tester);
    await tester.tap(find.text('Mark all as read'));
    await tester.tap(find.text('Welcome'));
    await tester.pumpAndSettle();
    expect(api.requests.where((request) => request.method == 'POST'), isEmpty);
  });

  testWidgets('loads the next page near the end', (tester) async {
    api.on('GET', 'notifications', [
      notificationsPage([notification()], unread: 2, next: _next),
      notificationsPage([notification()], unread: 2, next: _next),
      notificationsPage([
        notification({'id': 2, 'title': 'Payment received'}),
      ], unread: 2),
    ]);
    await start(tester);
    await openTab(tester);
    expect(find.text('Payment received'), findsOneWidget);
  });

  testWidgets('is read again when its tab opens, when the app comes back, '
      'and on a pull', (tester) async {
    await start(tester);
    expect(reads(), 1);
    await openTab(tester);
    expect(reads(), 2);
    comeBack(tester);
    await tester.pumpAndSettle();
    expect(reads(), 3);
    await tester.fling(find.text('Welcome'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(reads(), 4);
  });

  testWidgets('an empty feed says what will come', (tester) async {
    api.on('GET', 'notifications', [notificationsPage([], unread: 0)]);
    await start(tester);
    await openTab(tester);
    expect(find.text('No alerts yet'), findsOneWidget);
  });

  testWidgets('a failure can be tried again', (tester) async {
    api.on('GET', 'notifications', [
      const FakeReply.connectionError(),
      const FakeReply.connectionError(),
      notificationsPage([notification()], unread: 1),
    ]);
    await start(tester);
    await openTab(tester);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Booking approved'), findsOneWidget);
  });

  testWidgets('the next customer sees nothing of the last', (tester) async {
    await start(tester);
    await openTab(tester);
    api.on('GET', 'notifications', [
      notificationsPage([welcome], unread: 0),
    ]);
    unawaited(
      container.read(sessionControllerProvider.notifier).signedIn('t2'),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Booking approved'), findsNothing);
    await tester.pumpAndSettle();
    expect(find.text('Welcome'), findsOneWidget);
    expect(inBar('1'), findsNothing);
  });

  testWidgets('fits a small phone at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    await start(tester, size: const Size(320, 640), textScale: 2);
    await openTab(tester);
    expect(tester.takeException(), isNull);
  });
}
