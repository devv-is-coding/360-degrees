import 'dart:async';

import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/account/data/auth_service.dart';
import 'package:dgte_degrees/features/account/data/auth_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_container.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';

FakeReply signedIn([int status = 200]) => FakeReply.json(status, {
  'data': {
    'token': '12|Jm3k',
    'user': (fixture('account/me.json')! as Map<String, Object?>)['data'],
  },
});

FakeReply refusal(int status, String code) => FakeReply.json(status, {
  'error': {'code': code, 'message': 'No: $code.'},
});

Matcher refused(String code) =>
    throwsA(isA<ApiRefusal>().having((f) => f.code, 'code', code));

void main() {
  late FakeApi api;
  late MemoryTokenStore tokens;
  late FakeFirebaseSession firebase;
  late AuthService auth;
  late ProviderContainer container;

  setUp(() {
    api = FakeApi();
    tokens = MemoryTokenStore();
    firebase = FakeFirebaseSession();
    container = accountContainer(api: api, tokens: tokens, firebase: firebase);
    auth = container.read(authServiceProvider);
  });

  Object? body(String path) => api.requestsTo('POST', path).last.data;

  group('email', () {
    test('signing in keeps the token and signs in to Firebase too', () async {
      api.on('POST', 'auth/login', [signedIn()]);

      await auth.signIn(email: 'maria@example.com', password: 'secret');
      await pumpEventQueue();

      expect(body('auth/login'), {
        'email': 'maria@example.com',
        'password': 'secret',
        'device_name': 'Pixel 8',
      });
      expect(tokens.token, '12|Jm3k');
      expect(firebase.calls, ['signIn maria@example.com secret']);
    });

    test('Firebase failing never fails a sign-in the API accepted', () async {
      api.on('POST', 'auth/login', [signedIn()]);
      firebase.failure = const FirebaseSessionFailure(
        FirebaseSessionProblem.offline,
      );

      await auth.signIn(email: 'maria@example.com', password: 'secret');
      await pumpEventQueue();

      expect(tokens.token, '12|Jm3k');
    });

    test('a sign-out before Firebase answers leaves Firebase too', () async {
      api
        ..on('POST', 'auth/login', [signedIn()])
        ..on('POST', 'auth/logout', [const FakeReply.text(204, '')]);
      final answer = Completer<void>();
      firebase.holdSignIn = answer.future;
      await auth.signIn(email: 'maria@example.com', password: 'secret');

      await container.read(sessionControllerProvider.notifier).signOut();
      firebase.calls.clear();
      answer.complete();
      await pumpEventQueue();

      expect(firebase.calls, ['signOut']);
    });

    test('a refused sign-in keeps nothing and leaves Firebase alone', () async {
      api.on('POST', 'auth/login', [refusal(401, 'invalid_credentials')]);

      await expectLater(
        auth.signIn(email: 'maria@example.com', password: 'wrong'),
        refused('invalid_credentials'),
      );

      expect(tokens.token, isNull);
      expect(firebase.calls, isEmpty);
    });

    test('signing up sends the details, empty ones left out', () async {
      api.on('POST', 'auth/register', [signedIn(201)]);

      await auth.register(
        firstName: 'Maria',
        middleName: '',
        lastName: 'Santos',
        contactNumber: '09171234567',
        email: 'maria@example.com',
        password: 'Str0ng-password',
      );

      expect(body('auth/register'), {
        'first_name': 'Maria',
        'last_name': 'Santos',
        'contact_number': '09171234567',
        'email': 'maria@example.com',
        'password': 'Str0ng-password',
        'password_confirmation': 'Str0ng-password',
        'device_name': 'Pixel 8',
      });
      expect(tokens.token, '12|Jm3k');
    });

    test('forgot password gives the message to show', () async {
      api.on('POST', 'auth/forgot-password', [
        const FakeReply.json(202, {
          'data': {'message': 'A link is on its way.'},
        }),
      ]);

      expect(
        await auth.forgotPassword('maria@example.com'),
        'A link is on its way.',
      );
    });
  });

  group('Google', () {
    test('closing the Google sheet does nothing', () async {
      firebase.idTokens = [null];

      expect(await auth.signInWithGoogle(), isFalse);

      expect(api.requests, isEmpty);
    });

    test('sends the Firebase ID token and keeps the API token', () async {
      api.on('POST', 'auth/firebase', [signedIn()]);

      expect(await auth.signInWithGoogle(), isTrue);

      expect(body('auth/firebase'), {
        'id_token': 'google-1',
        'device_name': 'Pixel 8',
      });
      expect(tokens.token, '12|Jm3k');
    });

    test('a refused ID token is renewed and tried once more', () async {
      firebase.idTokens = ['old', 'new'];
      api.on('POST', 'auth/firebase', [
        refusal(401, 'invalid_firebase_token'),
        signedIn(),
      ]);

      expect(await auth.signInWithGoogle(), isTrue);

      expect(body('auth/firebase'), containsPair('id_token', 'new'));
      expect(firebase.calls, ['google', 'idToken fresh=true']);
    });

    test('refused twice, it gives up and leaves Firebase signed out', () async {
      api.on('POST', 'auth/firebase', [refusal(401, 'invalid_firebase_token')]);

      await expectLater(
        auth.signInWithGoogle(),
        refused('invalid_firebase_token'),
      );

      expect(api.requestsTo('POST', 'auth/firebase'), hasLength(2));
      expect(firebase.calls.last, 'signOut');
      expect(tokens.token, isNull);
    });

    test(
      'another agency: Firebase stays signed in, to prove the move',
      () async {
        api.on('POST', 'auth/firebase', [
          refusal(409, 'account_belongs_to_another_agency'),
        ]);

        await expectLater(
          auth.signInWithGoogle(),
          refused('account_belongs_to_another_agency'),
        );

        expect(firebase.calls, ['google']);
      },
    );
  });
}
