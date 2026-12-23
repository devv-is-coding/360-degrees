import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/pump_app.dart';

void main() {
  late FakeApi api;
  late MemoryTokenStore tokens;
  late FakeFirebaseSession firebase;
  late ProviderContainer container;

  setUp(() {
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'auth/logout', [const FakeReply.text(204, '')])
      ..on('GET', 'auth/sessions', [
        FakeReply.json(200, fixture('account/sessions.json')),
      ]);
    tokens = MemoryTokenStore('t1');
    firebase = FakeFirebaseSession();
  });

  Future<void> open(
    WidgetTester tester,
    String path, {
    bool readOnly = false,
    Size size = const Size(400, 1200),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      tokens: tokens,
      firebase: firebase,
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

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  Future<void> press(WidgetTester tester, String label) async {
    final button = find.widgetWithText(FilledButton, label);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('a guest is invited to sign in', (tester) async {
    tokens.token = null;
    await open(tester, '/account');

    expect(api.requestsTo('GET', 'me'), isEmpty);
    await press(tester, 'Sign in');
    expect(location(), '/sign-in');
  });

  testWidgets('shows who is signed in', (tester) async {
    await open(tester, '/account');

    expect(find.text('Maria Santos'), findsOneWidget);
    expect(find.text('maria@example.com'), findsOneWidget);
    expect(find.text('Confirm your email'), findsNothing);
  });

  testWidgets('a failure offers a retry, and signing out still works', (
    tester,
  ) async {
    api.on('GET', 'me', [const FakeReply.connectionError(), meReply()]);
    await open(tester, '/account');
    expect(find.text('Sign out'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Maria Santos'), findsOneWidget);
  });

  testWidgets('an unconfirmed email can be sent again, and clears by itself', (
    tester,
  ) async {
    api
      ..on('GET', 'me', [
        meReply({'email_verified': false}),
        meReply(),
      ])
      ..on('POST', 'me/email/verification-notification', [
        const FakeReply.json(202, {
          'data': {'message': 'A new link is on its way.'},
        }),
      ]);
    await open(tester, '/account');
    expect(find.text('Confirm your email'), findsOneWidget);

    await tester.tap(find.text('Send it again'));
    await tester.pumpAndSettle();
    expect(find.text('A new link is on its way.'), findsOneWidget);

    // Back from the mail app.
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
    expect(find.text('Confirm your email'), findsNothing);
  });

  testWidgets('signing out leaves the guest screen', (tester) async {
    await open(tester, '/account');

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    expect(tokens.token, isNull);
    expect(find.text('Maria Santos'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Sign in'), findsOneWidget);
  });

  testWidgets('a session ended elsewhere asks to sign in again', (
    tester,
  ) async {
    await open(tester, '/account/devices');
    api.on('POST', 'auth/logout-all', [
      refusalReply(401, 'unauthenticated', 'Sign in again.'),
    ]);

    await tester.tap(find.text('Sign out other devices'));
    await tester.pumpAndSettle();

    expect(tokens.token, isNull);
    expect(location(), '/sign-in');
  });

  testWidgets('the next customer never sees the one before', (tester) async {
    api
      ..on('GET', 'me', [meReply(), const FakeReply.connectionError()])
      ..on('POST', 'auth/logout-all', [
        refusalReply(401, 'unauthenticated', 'Sign in again.'),
      ])
      ..on('POST', 'auth/login', [signedInReply()]);
    await open(tester, '/account');
    await tester.tap(find.text('Devices'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out other devices'));
    await tester.pumpAndSettle();
    expect(location(), '/sign-in');

    await tester.enterText(field('Email'), 'jose@example.com');
    await tester.enterText(field('Password'), 'secret');
    await press(tester, 'Sign in');
    for (final path in ['/account', '/account/profile', '/account/email']) {
      container.read(appRouterProvider).go(path);
      await tester.pumpAndSettle();

      expect(find.textContaining('Maria'), findsNothing, reason: path);
      expect(find.textContaining('maria@'), findsNothing, reason: path);
      expect(find.text('Try again'), findsOneWidget, reason: path);
    }
  });

  for (final path in ['/account/email', '/account/password']) {
    testWidgets('$path: a Google customer can ask for a password', (
      tester,
    ) async {
      api.on('POST', 'auth/forgot-password', [
        const FakeReply.json(202, {
          'data': {'message': 'A link is on its way.'},
        }),
      ]);
      await open(tester, path);

      await tester.tap(find.text('No password yet? Get a link to set one'));
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', 'auth/forgot-password').single.data, {
        'email': 'maria@example.com',
      });
      expect(find.text('A link is on its way.'), findsOneWidget);
    });
  }

  testWidgets('Next on the current password goes to the new one', (
    tester,
  ) async {
    await open(tester, '/account/password');
    await tester.showKeyboard(field('Current password'));

    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();

    final focused = FocusManager.instance.primaryFocus!.context!;
    expect(
      find.descendant(
        of: field('New password'),
        matching: find.byElementPredicate((element) => element == focused),
      ),
      findsOneWidget,
    );
  });

  testWidgets('a paused agency takes no new email', (tester) async {
    await open(tester, '/account/email', readOnly: true);

    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Send the link'),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('saves the details', (tester) async {
    api.on('PATCH', 'me', [
      meReply({'first_name': 'Marie', 'full_name': 'Marie Santos'}),
    ]);
    await open(tester, '/account');
    await tester.tap(find.text('Personal details'));
    await tester.pumpAndSettle();
    expect(find.text('09171234567'), findsOneWidget);

    await tester.enterText(field('First name'), 'Marie');
    await press(tester, 'Save');

    expect(
      api.requestsTo('PATCH', 'me').single.data,
      containsPair('first_name', 'Marie'),
    );
    expect(location(), '/account');
    expect(find.text('Marie Santos'), findsOneWidget);
  });

  testWidgets('what is typed survives a refresh that fails', (tester) async {
    api.on('GET', 'me', [meReply(), const FakeReply.connectionError()]);
    await open(tester, '/account/profile');
    await tester.enterText(field('First name'), 'Marie');

    container.invalidate(accountControllerProvider);
    await tester.pumpAndSettle();

    expect(find.text('Marie'), findsOneWidget);
  });

  testWidgets('a wrong current password shows beside its field', (
    tester,
  ) async {
    api.on('PUT', 'me/password', [
      validationReply({
        'current_password': ['The password is incorrect.'],
      }),
      const FakeReply.text(204, ''),
    ]);
    await open(tester, '/account/password');
    await tester.enterText(field('Current password'), 'nope');
    await tester.enterText(field('New password'), 'Str0ng-password');
    await press(tester, 'Change password');
    expect(find.text('The password is incorrect.'), findsOneWidget);

    await tester.enterText(field('Current password'), 'right');
    await press(tester, 'Change password');

    expect(location(), '/account');
    expect(find.text('Password changed'), findsOneWidget);
  });

  testWidgets('a new email goes through Firebase', (tester) async {
    firebase.failure = const FirebaseSessionFailure(
      FirebaseSessionProblem.wrongPassword,
    );
    await open(tester, '/account/email');
    await tester.enterText(field('New email'), 'new@example.com');
    await tester.enterText(field('Password'), 'nope');
    await press(tester, 'Send the link');
    expect(find.text("That password isn't right."), findsOneWidget);

    firebase.failure = null;
    await press(tester, 'Send the link');

    expect(
      firebase.calls.last,
      'changeEmail maria@example.com new@example.com',
    );
    expect(find.textContaining('new@example.com'), findsWidgets);
    expect(find.text('Check your inbox'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Check your inbox')),
      isSemantics(isLiveRegion: true, isHeader: true),
    );
  });

  testWidgets('devices show, and the others can be signed out', (tester) async {
    api.on('POST', 'auth/logout-all', [
      const FakeReply.json(200, {
        'data': {'signed_out': 1},
      }),
    ]);
    await open(tester, '/account/devices');
    expect(find.text('Pixel 8'), findsOneWidget);
    expect(find.text('This device'), findsOneWidget);
    expect(find.text('iPad'), findsOneWidget);
    expect(find.textContaining('  '), findsNothing);

    await tester.tap(find.text('Sign out other devices'));
    await tester.pumpAndSettle();

    expect(find.text('Signed out 1 device'), findsOneWidget);
    expect(api.requestsTo('GET', 'auth/sessions'), hasLength(2));
  });

  testWidgets('devices on later pages show too', (tester) async {
    final page = fixture('account/sessions.json')! as Map<String, Object?>;
    final items = (page['data']! as List<Object?>).cast<Map<String, Object?>>();
    api.on('GET', 'auth/sessions', [
      FakeReply.json(200, {
        ...page,
        'links': {
          ...page['links']! as Map<String, Object?>,
          'next': 'https://dumaguete.devv-travels.world/api/v1/auth/sessions?page=2',
        },
      }),
      FakeReply.json(200, {
        ...page,
        'data': [
          {...items.last, 'id': 99, 'device': 'Old phone'},
        ],
      }),
    ]);
    await open(tester, '/account/devices');

    expect(find.text('Pixel 8'), findsOneWidget);
    expect(find.text('Old phone'), findsOneWidget);
  });

  testWidgets('deleting asks first, and only then deletes', (tester) async {
    api.on('DELETE', 'me', [const FakeReply.text(204, '')]);
    await open(tester, '/account');
    Future<void> ask() async {
      await tester.tap(find.text('Delete account'));
      await tester.pumpAndSettle();
    }

    await ask();
    await tester.tap(find.text('Keep account'));
    await tester.pumpAndSettle();
    expect(api.requestsTo('DELETE', 'me'), isEmpty);

    await ask();
    await press(tester, 'Delete for good');

    expect(api.requestsTo('DELETE', 'me'), hasLength(1));
    expect(tokens.token, isNull);
    expect(find.widgetWithText(FilledButton, 'Sign in'), findsOneWidget);
  });

  testWidgets('a delete that fails says why and keeps the account', (
    tester,
  ) async {
    api.on('DELETE', 'me', [const FakeReply.connectionError()]);
    await open(tester, '/account');
    await tester.tap(find.text('Delete account'));
    await tester.pumpAndSettle();
    await press(tester, 'Delete for good');

    expect(
      find.text("You're offline. Check your connection and try again."),
      findsOneWidget,
    );
    expect(tokens.token, 't1');
  });

  testWidgets('a read-only agency lets the customer look but not change', (
    tester,
  ) async {
    await open(tester, '/account/profile', readOnly: true);

    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Save'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('every account screen fits 320 px at 200% text', (tester) async {
    api.on('GET', 'me', [
      meReply({
        'email_verified': false,
        'email': 'maria.cristina.delos.santos.villanueva@example-company.com',
        'full_name': 'Maria Cristina Delos Santos Villanueva y Fernandez',
      }),
    ]);
    await open(tester, '/account', size: const Size(320, 640), textScale: 2);
    for (final path in [
      '/account',
      '/account/profile',
      '/account/email',
      '/account/password',
      '/account/devices',
    ]) {
      container.read(appRouterProvider).go(path);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: path);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: path);
    }
  });
}
