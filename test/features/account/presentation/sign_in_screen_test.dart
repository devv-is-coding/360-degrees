import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:dgte_degrees/features/account/presentation/google_logo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/memory_transfer_store.dart';
import '../../../support/pump_app.dart';

void main() {
  late FakeApi api;
  late MemoryTokenStore tokens;
  late FakeFirebaseSession firebase;
  late MemoryTransferStore transfers;
  late ProviderContainer container;

  setUp(() {
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()]);
    tokens = MemoryTokenStore();
    firebase = FakeFirebaseSession();
    transfers = MemoryTransferStore();
  });

  Future<void> open(
    WidgetTester tester,
    String path, {
    bool google = false,
    bool readOnly = false,
    Size size = const Size(400, 1200),
    double textScale = 1,
  }) async {
    container = await pumpApp(
      tester,
      api,
      features: const ['catalog', 'bookings'],
      tokens: tokens,
      firebase: firebase,
      transfers: transfers,
      googleSignIn: google,
      readOnly: readOnly,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go(path);
    await tester.pumpAndSettle();
  }

  String location() => container
      .read(appRouterProvider)
      .routeInformationProvider
      .value
      .uri
      .toString();

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  Future<void> press(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.widgetWithText(FilledButton, label));
    await tester.tap(find.widgetWithText(FilledButton, label));
    await tester.pumpAndSettle();
  }

  Future<void> fillIn(WidgetTester tester) async {
    await tester.enterText(field('Email'), ' maria@example.com ');
    await tester.enterText(field('Password'), 'secret');
  }

  group('sign in', () {
    testWidgets('signs in and returns to where the customer was', (
      tester,
    ) async {
      api.on('POST', 'auth/login', [signedInReply()]);
      await open(tester, '/bookings');
      expect(location(), '/sign-in?from=%2Fbookings');

      await fillIn(tester);
      await press(tester, 'Sign in');

      expect(
        api.requestsTo('POST', 'auth/login').single.data,
        containsPair('email', 'maria@example.com'),
      );
      expect(tokens.token, '12|Jm3k');
      expect(location(), '/bookings');
    });

    testWidgets('empty fields are caught before asking', (tester) async {
      await open(tester, '/sign-in');

      await press(tester, 'Sign in');

      expect(find.text('Enter your email'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);
      expect(api.requestsTo('POST', 'auth/login'), isEmpty);

      await tester.enterText(field('Email'), 'maria@');
      await press(tester, 'Sign in');
      expect(find.text('Enter an email like name@example.com'), findsOneWidget);
    });

    testWidgets('a refusal shows the API words and keeps what was typed', (
      tester,
    ) async {
      api.on('POST', 'auth/login', [
        refusalReply(401, 'invalid_credentials', 'Wrong email or password.'),
      ]);
      await open(tester, '/sign-in');
      await fillIn(tester);

      await press(tester, 'Sign in');

      expect(find.text('Wrong email or password.'), findsOneWidget);
      expect(find.text(' maria@example.com '), findsOneWidget);
      expect(location(), '/sign-in');
    });

    testWidgets('a phone that cannot keep the sign-in says it failed', (
      tester,
    ) async {
      tokens.failWrites = true;
      api.on('POST', 'auth/login', [signedInReply()]);
      await open(tester, '/sign-in');
      await fillIn(tester);

      await press(tester, 'Sign in');

      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('a double tap signs in once', (tester) async {
      api.on('POST', 'auth/login', [signedInReply()]);
      await open(tester, '/sign-in');
      await fillIn(tester);

      final button = find.widgetWithText(FilledButton, 'Sign in');
      await tester.tap(button);
      await tester.tap(button, warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', 'auth/login'), hasLength(1));
    });

    testWidgets('the password shows only when asked', (tester) async {
      await open(tester, '/sign-in');
      bool hidden() => tester
          .widget<EditableText>(
            find.descendant(
              of: field('Password'),
              matching: find.byType(EditableText),
            ),
          )
          .obscureText;

      expect(hidden(), isTrue);
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(hidden(), isFalse);
    });

    testWidgets('closing returns to the first tab, as the back button does', (
      tester,
    ) async {
      await open(tester, '/sign-in');
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();
      expect(location(), '/explore');

      container.read(appRouterProvider).go('/sign-in');
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(location(), '/explore');
    });

    testWidgets('closing returns a guest to the account tab they came from', (
      tester,
    ) async {
      await open(tester, '/account');
      await press(tester, 'Sign in');
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();
      expect(location(), '/account');
    });

    testWidgets('Google shows only in a build that has it', (tester) async {
      await open(tester, '/sign-in');
      expect(find.text('Continue with Google'), findsNothing);
      container.read(appRouterProvider).go('/sign-in/new');
      await tester.pumpAndSettle();
      expect(find.text('Continue with Google'), findsNothing);
      expect(find.text('or'), findsNothing);
    });

    testWidgets('a new account by Google after another was refused stays in '
        'Firebase', (tester) async {
      api.on('POST', 'auth/firebase', [
        refusalReply(
          409,
          'account_belongs_to_another_agency',
          'Your account is with another agency.',
        ),
        signedInReply(),
      ]);
      await open(tester, '/sign-in', google: true);
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Create an account'));
      await tester.tap(find.text('Create an account'));
      await tester.pumpAndSettle();
      expect(firebase.calls.last, 'signOut');

      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();
      expect(location(), '/account');
      expect(firebase.calls.last, isNot('signOut'));
    });

    testWidgets('signs in with Google', (tester) async {
      api.on('POST', 'auth/firebase', [signedInReply()]);
      await open(tester, '/sign-in', google: true);

      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(tokens.token, '12|Jm3k');
      expect(location(), '/account');
    });

    testWidgets('Google failing says so in our own words', (tester) async {
      firebase.failure = const FirebaseSessionFailure(
        FirebaseSessionProblem.unavailable,
        'secret detail',
      );
      await open(tester, '/sign-in', google: true);

      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(
        find.text("That didn't work. Please try again shortly."),
        findsOneWidget,
      );
      expect(find.textContaining('secret detail'), findsNothing);
    });
  });

  group('sign up', () {
    Future<void> fillInAll(WidgetTester tester) async {
      await tester.enterText(field('First name'), 'Maria');
      await tester.enterText(field('Last name'), 'Santos');
      await tester.enterText(field('Email'), 'maria@example.com');
      await tester.enterText(field('Password'), 'Str0ng-password');
    }

    testWidgets('makes the account and signs in', (tester) async {
      api.on('POST', 'auth/register', [signedInReply(201)]);
      await open(tester, '/sign-in?from=%2Fbookings');
      await tester.ensureVisible(find.text('Create an account'));
      await tester.tap(find.text('Create an account'));
      await tester.pumpAndSettle();
      expect(location(), '/sign-in/new?from=%2Fbookings');

      await fillInAll(tester);
      await press(tester, 'Create account');

      expect(
        api.requestsTo('POST', 'auth/register').single.data,
        allOf(
          containsPair('first_name', 'Maria'),
          isNot(contains('middle_name')),
        ),
      );
      expect(location(), '/bookings');
    });

    testWidgets('a weak password is caught before asking', (tester) async {
      await open(tester, '/sign-in/new');
      await fillInAll(tester);

      for (final weak in [
        'Sh0rt-pass',
        'no-capitals-123',
        'NO-SMALL-123',
        'No-numbers-here',
        'NoSymbols1234',
      ]) {
        await tester.enterText(field('Password'), weak);
        await press(tester, 'Create account');
        expect(
          find.text(
            'Use at least 12 characters, with capital and small letters, a number and a symbol',
          ),
          findsOneWidget,
          reason: weak,
        );
      }
      expect(api.requestsTo('POST', 'auth/register'), isEmpty);
    });

    testWidgets('server errors show beside their field until it changes', (
      tester,
    ) async {
      api.on('POST', 'auth/register', [
        validationReply({
          'email': ['The email has already been taken.'],
          'device_name': ['The device name is too long.'],
        }),
        signedInReply(201),
      ]);
      await open(tester, '/sign-in/new');
      await fillInAll(tester);
      await press(tester, 'Create account');

      expect(find.text('The email has already been taken.'), findsOneWidget);
      // One that belongs to no field on the screen is not lost.
      expect(find.text('The device name is too long.'), findsOneWidget);

      await tester.enterText(field('Email'), 'other@example.com');
      await tester.pump();
      expect(find.text('The email has already been taken.'), findsNothing);

      await press(tester, 'Create account');
      expect(location(), '/account');
    });

    testWidgets('makes the account with Google, with nothing to fill in', (
      tester,
    ) async {
      api.on('POST', 'auth/firebase', [signedInReply()]);
      await open(tester, '/sign-in/new?from=%2Fbookings', google: true);
      final button = find.widgetWithText(
        OutlinedButton,
        'Continue with Google',
      );
      expect(
        find.descendant(of: button, matching: find.byType(GoogleLogo)),
        findsOneWidget,
      );

      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(tokens.token, '12|Jm3k');
      expect(location(), '/bookings');
    });

    testWidgets('closing Google\'s sheet leaves the form as it was', (
      tester,
    ) async {
      firebase.idTokens = [null];
      await open(tester, '/sign-in/new', google: true);
      await tester.enterText(field('First name'), 'Maria');
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(find.text('Maria'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsNothing);
      expect(tokens.token, isNull);
    });

    testWidgets('Google failing says so by its button', (tester) async {
      firebase.failure = const FirebaseSessionFailure(
        FirebaseSessionProblem.unavailable,
        'secret detail',
      );
      await open(tester, '/sign-in/new', google: true);
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      final why = find.text("That didn't work. Please try again shortly.");
      expect(why, findsOneWidget);
      expect(
        tester.getTopLeft(why).dy,
        lessThan(tester.getTopLeft(field('First name')).dy),
      );
    });

    testWidgets('a Google account of another agency can ask to move', (
      tester,
    ) async {
      api.on('POST', 'auth/firebase', [
        refusalReply(
          409,
          'account_belongs_to_another_agency',
          'Your account is with another agency.',
        ),
      ]);
      await open(tester, '/sign-in/new', google: true);
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      expect(find.text('Your account is with another agency.'), findsOneWidget);
      expect(find.text('Ask to move here'), findsOneWidget);
      expect(firebase.calls, isNot(contains('signOut')));

      container.read(appRouterProvider).go('/sign-in');
      await tester.pumpAndSettle();
      expect(firebase.calls.last, 'signOut');
    });

    testWidgets('a read-only agency takes no new accounts, and says why', (
      tester,
    ) async {
      await open(tester, '/sign-in/new', readOnly: true, google: true);
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, 'Continue with Google'),
            )
            .onPressed,
        isNull,
      );

      expect(find.text('The agency is paused.'), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Create account'),
            )
            .onPressed,
        isNull,
      );
    });
  });

  testWidgets('forgot password shows the API message', (tester) async {
    api.on('POST', 'auth/forgot-password', [
      const FakeReply.json(202, {
        'data': {'message': 'If an account has this email, a link is coming.'},
      }),
    ]);
    await open(tester, '/sign-in');
    await tester.enterText(field('Email'), 'maria@example.com');
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    // The email typed already comes along.
    expect(find.text('maria@example.com'), findsOneWidget);
    await press(tester, 'Send the link');

    expect(
      find.text('If an account has this email, a link is coming.'),
      findsOneWidget,
    );
    await press(tester, 'Back to sign in');
    expect(location(), '/sign-in');
  });

  group('moving agency', () {
    Map<String, Object?> transfer(Map<String, Object?> changes) => {
      ...((fixture('account/transfer.json')! as Map<String, Object?>)['data']!
              as Map<String, Object?>)['transfer']!
          as Map<String, Object?>,
      ...changes,
    };

    testWidgets('an account elsewhere can ask to move, and follow it', (
      tester,
    ) async {
      api
        ..on('POST', 'auth/login', [
          refusalReply(
            409,
            'account_belongs_to_another_agency',
            'Your account is with another agency.',
          ),
        ])
        ..on('POST', 'auth/transfer-requests', [
          FakeReply.json(201, fixture('account/transfer.json')),
        ]);
      await open(tester, '/sign-in');
      await fillIn(tester);
      await press(tester, 'Sign in');
      expect(find.text('Your account is with another agency.'), findsOneWidget);

      await tester.tap(find.text('Ask to move here'));
      await tester.pumpAndSettle();

      expect(api.requestsTo('POST', 'auth/transfer-requests').single.data, {
        'email': 'maria@example.com',
        'password': 'secret',
      });
      expect(location(), '/sign-in/move');
      expect(find.textContaining('Dumaguete Branch'), findsWidgets);
      expect(find.text('Withdraw request'), findsOneWidget);
    });

    testWidgets('asking to move can be tried again after it failed', (
      tester,
    ) async {
      api
        ..on('POST', 'auth/login', [
          refusalReply(
            409,
            'account_belongs_to_another_agency',
            'Your account is with another agency.',
          ),
        ])
        ..on('POST', 'auth/transfer-requests', [
          const FakeReply.connectionError(),
          FakeReply.json(201, fixture('account/transfer.json')),
        ]);
      await open(tester, '/sign-in');
      await fillIn(tester);
      await press(tester, 'Sign in');

      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text('Ask to move here'));
        await tester.pumpAndSettle();
      }

      expect(location(), '/sign-in/move');
    });

    testWidgets('leaving instead of asking leaves Google too', (tester) async {
      api.on('POST', 'auth/firebase', [
        refusalReply(
          409,
          'account_belongs_to_another_agency',
          'Your account is with another agency.',
        ),
      ]);
      await open(tester, '/sign-in', google: true);
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();
      expect(find.text('Ask to move here'), findsOneWidget);
      expect(firebase.calls, isNot(contains('signOut')));

      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();

      expect(firebase.calls.last, 'signOut');
    });

    testWidgets('withdrawing a request says the account stays', (tester) async {
      transfers.key = const TransferKey(id: 7, token: '31|Qx8');
      api
        ..on('GET', 'auth/transfer-requests/7', [
          FakeReply.json(200, {'data': transfer({})}),
        ])
        ..on('DELETE', 'auth/transfer-requests/7', [
          FakeReply.json(200, {
            'data': transfer({'status': 'cancelled'}),
          }),
        ]);
      await open(tester, '/sign-in/move');

      await tester.tap(find.text('Withdraw request'));
      await tester.pumpAndSettle();

      expect(find.text('Request withdrawn'), findsOneWidget);
      expect(
        tester.getSemantics(find.text('Request withdrawn')),
        isSemantics(isLiveRegion: true, isHeader: true),
      );
      expect(find.text('Withdraw request'), findsNothing);
    });

    testWidgets('a declined request gives the reason', (tester) async {
      transfers.key = const TransferKey(id: 7, token: '31|Qx8');
      api.on('GET', 'auth/transfer-requests/7', [
        FakeReply.json(200, {
          'data': transfer({
            'status': 'declined',
            'decline_reason': 'There is a balance to pay.',
          }),
        }),
      ]);
      await open(tester, '/sign-in');
      await tester.tap(find.text('Your request to move here'));
      await tester.pumpAndSettle();

      expect(find.textContaining('There is a balance to pay.'), findsOneWidget);
      await press(tester, 'Done');
      expect(transfers.key, isNull);
      expect(location(), '/sign-in');
    });

    testWidgets('once let go, it says to sign in', (tester) async {
      transfers.key = const TransferKey(id: 7, token: '31|Qx8');
      api.on('GET', 'auth/transfer-requests/7', [
        refusalReply(401, 'unauthenticated', 'Sign in again.'),
      ]);
      await open(tester, '/sign-in/move');

      expect(find.text('You can sign in now'), findsOneWidget);
      await press(tester, 'Sign in');
      expect(transfers.key, isNull);
      expect(location(), '/sign-in');
    });
  });

  testWidgets('every sign-in screen fits 320 px at 200% text', (tester) async {
    transfers.key = const TransferKey(id: 7, token: '31|Qx8');
    api.on('GET', 'auth/transfer-requests/7', [
      FakeReply.json(200, {'data': transferPending()}),
    ]);
    await open(
      tester,
      '/sign-in',
      google: true,
      size: const Size(320, 640),
      textScale: 2,
    );
    for (final path in [
      '/sign-in',
      '/sign-in/new',
      '/sign-in/forgot',
      '/sign-in/move',
    ]) {
      container.read(appRouterProvider).go(path);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: path);
      final button = find.byType(FilledButton).last;
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      expect(button.hitTestable(), findsOneWidget, reason: path);
    }
  });
}

Map<String, Object?> transferPending() =>
    ((fixture('account/transfer.json')! as Map<String, Object?>)['data']!
            as Map<String, Object?>)['transfer']!
        as Map<String, Object?>;
