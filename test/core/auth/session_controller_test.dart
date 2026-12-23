import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';
import '../../support/fake_firebase_session.dart';
import '../../support/memory_token_store.dart';
import '../../support/test_container.dart';

void main() {
  late MemoryTokenStore store;
  late FakeApi api;
  late FakeFirebaseSession firebase;
  late ProviderContainer container;

  ProviderContainer start(String? storedToken) {
    store = MemoryTokenStore(storedToken);
    api = FakeApi();
    firebase = FakeFirebaseSession();
    container = testContainer(
      overrides: [
        appEnvironmentProvider.overrideWithValue(
          AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.devv-travels.world',
            isRelease: true,
          ),
        ),
        tokenStoreProvider.overrideWithValue(store),
        firebaseSessionProvider.overrideWithValue(firebase),
      ],
    );
    container.read(dioProvider).httpClientAdapter = api;
    return container;
  }

  Future<SessionState> session() =>
      container.read(sessionControllerProvider.future);

  SessionController controller() =>
      container.read(sessionControllerProvider.notifier);

  test('restores a stored token', () async {
    start('t1');

    expect(await session(), const SignedIn('t1'));
  });

  test('an unreadable token store restores signed out and clears it', () async {
    start('t1');
    store.failReads = true;

    expect(await session(), const SignedOut());
    expect(store.token, isNull);
  });

  test('starts signed out without a token', () async {
    start(null);

    expect(await session(), const SignedOut());
  });

  test('signedIn keeps the token', () async {
    start(null);
    await session();

    await controller().signedIn('t2');

    expect(store.token, 't2');
    expect(await session(), const SignedIn('t2'));
  });

  test('signOut logs out on the server, then wipes', () async {
    start('t1');
    await session();
    api.on('POST', 'auth/logout', [const FakeReply.text(204, '')]);

    await controller().signOut();

    final logout = api.requestsTo('POST', 'auth/logout').single;
    expect(logout.headers['Authorization'], 'Bearer t1');
    expect(store.token, isNull);
    expect(await session(), const SignedOut());
  });

  test(
    'signOut while the session is still restoring logs out on the server',
    () async {
      start('t1');
      api.on('POST', 'auth/logout', [const FakeReply.text(204, '')]);

      await controller().signOut();

      final logout = api.requestsTo('POST', 'auth/logout').single;
      expect(logout.headers['Authorization'], 'Bearer t1');
      expect(store.token, isNull);
      expect(await session(), const SignedOut());
    },
  );

  test('remote logout failure still wipes locally', () async {
    start('t1');
    await session();
    api.on('POST', 'auth/logout', [const FakeReply.connectionError()]);

    await controller().signOut();

    expect(store.token, isNull);
    expect(await session(), const SignedOut());
  });

  test('signOut deletes the token before it says signed out', () async {
    start('t1');
    await session();
    SessionState? whenDeleted;
    store.onDelete = () =>
        whenDeleted = container.read(sessionControllerProvider).value;

    await controller().signOut(remote: false);

    expect(whenDeleted, const SignedIn('t1'));
    expect(await session(), const SignedOut());
  });

  test('a token that cannot be deleted still signs out', () async {
    start('t1');
    await session();
    store.failDeletes = true;

    await controller().signOut(remote: false);

    expect(await session(), const SignedOut());
  });

  test('signOut leaves Firebase too, and survives it failing', () async {
    start('t1');
    await session();
    firebase.failure = const FirebaseSessionFailure(
      FirebaseSessionProblem.offline,
    );

    await controller().signOut(remote: false);

    expect(firebase.calls, ['signOut']);
    expect(store.token, isNull);
    expect(await session(), const SignedOut());
  });

  test('signOut is done here before the server answers', () async {
    start('t1');
    await session();
    SessionState? whenAsked;
    String? storedWhenAsked = 'not asked';
    api.answer('POST', 'auth/logout', (request) {
      whenAsked = container.read(sessionControllerProvider).value;
      storedWhenAsked = store.token;
      return const FakeReply.text(204, '');
    });

    await controller().signOut();

    expect(whenAsked, const SignedOut());
    expect(storedWhenAsked, isNull);
  });

  test('a local sign-out sends nothing', () async {
    start('t1');
    await session();

    await controller().signOut(remote: false);

    expect(api.requests, isEmpty);
    expect(store.token, isNull);
  });

  test('unauthenticated response clears token and session', () async {
    start('t1');
    await session();
    api.on('GET', 'me', [
      const FakeReply.json(401, {
        'error': {'code': 'unauthenticated', 'message': 'Sign in again.'},
      }),
    ]);

    await expectLater(
      container.read(apiClientProvider).get('me', decode: (d) => d),
      throwsA(isA<ApiUnauthenticated>()),
    );

    expect(store.token, isNull);
    expect(await session(), const SignedOut());
    expect(api.requestsTo('POST', 'auth/logout'), isEmpty);
  });

  test('a 401 for an old token keeps the new session', () async {
    start('t1');
    await session();
    await controller().signedIn('t2');

    await controller().tokenRejected('t1');

    expect(store.token, 't2');
    expect(await session(), const SignedIn('t2'));
  });
}
