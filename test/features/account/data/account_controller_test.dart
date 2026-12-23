import 'dart:async';

import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/data/account_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_container.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';

void main() {
  late FakeApi api;
  late MemoryTokenStore tokens;
  late FakeFirebaseSession firebase;
  late ProviderContainer container;

  void start(String? token) {
    api = FakeApi()
      ..on('GET', 'me', [FakeReply.json(200, fixture('account/me.json'))])
      ..on('POST', 'auth/logout', [const FakeReply.text(204, '')]);
    tokens = MemoryTokenStore(token);
    firebase = FakeFirebaseSession();
    container = accountContainer(api: api, tokens: tokens, firebase: firebase);
  }

  Future<Account?> account() =>
      container.read(accountControllerProvider.future);

  test('a guest has no account, and nothing is asked', () async {
    start(null);

    expect(await account(), isNull);
    expect(api.requests, isEmpty);
  });

  test('reads the example in API.md', () async {
    start('t1');

    final maria = (await account())!;

    expect(maria.username, 'maria.santos');
    expect(maria.email, 'maria@example.com');
    expect(maria.emailVerified, isTrue);
    expect(maria.firstName, 'Maria');
    expect(maria.middleName, isNull);
    expect(maria.fullName, 'Maria Santos');
    expect(maria.contactNumber, '09171234567');
  });

  test('signing out leaves nothing of the customer', () async {
    start('t1');
    container.listen(accountControllerProvider, (_, _) {});
    expect(await account(), isNotNull);

    await container.read(sessionControllerProvider.notifier).signOut();

    expect(await account(), isNull);
    expect(tokens.token, isNull);
    expect(firebase.calls, ['signOut']);
  });

  test('saving sends the details and shows the answer', () async {
    start('t1');
    await account();
    api.on('PATCH', 'me', [
      FakeReply.json(200, {
        'data': {
          ...(fixture('account/me.json')! as Map<String, Object?>)['data']!
              as Map<String, Object?>,
          'first_name': 'Marie',
          'full_name': 'Marie Santos',
        },
      }),
    ]);

    await container
        .read(accountControllerProvider.notifier)
        .save(
          firstName: 'Marie',
          middleName: '',
          lastName: 'Santos',
          contactNumber: '',
        );

    expect(api.requestsTo('PATCH', 'me').single.data, {
      'first_name': 'Marie',
      'middle_name': null,
      'last_name': 'Santos',
      'contact_number': null,
    });
    expect((await account())!.fullName, 'Marie Santos');
  });

  test('a save that answers after a sign-out brings nothing back', () async {
    start('t1');
    container.listen(accountControllerProvider, (_, _) {});
    await account();
    final answer = Completer<void>();
    api
      ..on('PATCH', 'me', [FakeReply.json(200, fixture('account/me.json'))])
      ..hold('PATCH', 'me', answer.future);
    final saving = container
        .read(accountControllerProvider.notifier)
        .save(
          firstName: 'Maria',
          middleName: '',
          lastName: 'Santos',
          contactNumber: '',
        );
    await pumpEventQueue();

    await container.read(sessionControllerProvider.notifier).signOut();
    expect(await account(), isNull);
    answer.complete();
    await saving;

    expect(await account(), isNull);
  });

  test('a sign-out while Firebase takes the new password leaves it', () async {
    start('t1');
    await account();
    api.on('PUT', 'me/password', [const FakeReply.text(204, '')]);
    final answer = Completer<void>();
    firebase.holdSignIn = answer.future;
    await container
        .read(accountControllerProvider.notifier)
        .changePassword(current: 'old', password: 'N3w-password!');

    await container.read(sessionControllerProvider.notifier).signOut();
    firebase.calls.clear();
    answer.complete();
    await pumpEventQueue();

    expect(firebase.calls, ['signOut']);
  });

  test('a new password signs in to Firebase again with it', () async {
    start('t1');
    await account();
    api.on('PUT', 'me/password', [const FakeReply.text(204, '')]);

    await container
        .read(accountControllerProvider.notifier)
        .changePassword(current: 'old', password: 'N3w-password!');
    await pumpEventQueue();

    expect(api.requestsTo('PUT', 'me/password').single.data, {
      'current_password': 'old',
      'password': 'N3w-password!',
      'password_confirmation': 'N3w-password!',
    });
    expect(firebase.calls, ['signIn maria@example.com N3w-password!']);
  });

  test('deleting the account signs out here, without calling logout', () async {
    start('t1');
    await account();
    api.on('DELETE', 'me', [const FakeReply.text(204, '')]);

    await container.read(accountControllerProvider.notifier).deleteAccount();

    expect(tokens.token, isNull);
    expect(await account(), isNull);
    expect(api.requestsTo('POST', 'auth/logout'), isEmpty);
  });

  test('a delete that fails keeps the customer signed in', () async {
    start('t1');
    await account();
    api.on('DELETE', 'me', [const FakeReply.connectionError()]);

    await expectLater(
      container.read(accountControllerProvider.notifier).deleteAccount(),
      throwsA(isA<ApiNetworkFailure>()),
    );

    expect(tokens.token, 't1');
  });

  test('devices, signing out the others, and the verification email', () async {
    start('t1');
    api
      ..on('GET', 'auth/sessions', [
        FakeReply.json(200, fixture('account/sessions.json')),
      ])
      ..on('POST', 'auth/logout-all', [
        const FakeReply.json(200, {
          'data': {'signed_out': 2},
        }),
      ])
      ..on('POST', 'me/email/verification-notification', [
        const FakeReply.json(202, {
          'data': {'message': 'Sent.'},
        }),
      ]);
    final repository = container.read(accountRepositoryProvider);

    final devices = (await repository.devices()).items;
    expect(devices.map((d) => d.device), ['Pixel 8', 'iPad']);
    expect(devices.first.current, isTrue);
    expect(devices.first.lastUsedAt, DateTime.utc(2026, 12, 12, 3, 15));
    expect(devices.last.lastUsedAt, isNull);
    expect(await repository.signOutOthers(), 2);
    expect(await repository.resendVerification(), 'Sent.');
  });
}
