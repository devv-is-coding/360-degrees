import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/account/data/auth_service_provider.dart';
import 'package:dgte_degrees/features/account/data/transfer_controller.dart';
import 'package:dgte_degrees/features/account/data/transfer_progress.dart';
import 'package:dgte_degrees/features/account/data/transfer_proof.dart';
import 'package:dgte_degrees/features/account/data/transfer_status.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_container.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/memory_transfer_store.dart';

Map<String, Object?> transfer([Map<String, Object?> changes = const {}]) => {
  ...((fixture('account/transfer.json')! as Map<String, Object?>)['data']!
          as Map<String, Object?>)['transfer']!
      as Map<String, Object?>,
  ...changes,
};

void main() {
  const key = TransferKey(id: 7, token: '31|Qx8');
  late FakeApi api;
  late MemoryTransferStore store;
  late MemoryTokenStore tokens;
  late FakeFirebaseSession firebase;
  late ProviderContainer container;

  void start([TransferKey? stored]) {
    api = FakeApi();
    store = MemoryTransferStore(stored);
    tokens = MemoryTokenStore();
    firebase = FakeFirebaseSession();
    container = accountContainer(
      api: api,
      tokens: tokens,
      firebase: firebase,
      transfers: store,
    );
  }

  Future<TransferProgress?> progress() =>
      container.read(transferControllerProvider.future);
  TransferController controller() =>
      container.read(transferControllerProvider.notifier);

  test('nothing asked: nothing to follow, nothing sent', () async {
    start();

    expect(await progress(), isNull);
    expect(api.requests, isEmpty);
  });

  test('asking keeps its own token, apart from the session', () async {
    start();
    await progress();
    api.on('POST', 'auth/transfer-requests', [
      FakeReply.json(201, fixture('account/transfer.json')),
    ]);

    await controller().ask(
      const EmailProof(email: 'maria@example.com', password: 'secret'),
    );

    expect(api.requestsTo('POST', 'auth/transfer-requests').single.data, {
      'email': 'maria@example.com',
      'password': 'secret',
    });
    expect(store.key, key);
    expect(tokens.token, isNull);
    final open = (await progress())! as TransferOpen;
    expect(open.request.status, TransferStatus.pending);
    expect(open.request.fromAgency, 'Dumaguete Branch');
    expect(open.request.toAgency, 'Tanjay Branch');
  });

  test('a Google customer proves it with an ID token', () async {
    start();
    await progress();
    api.on('POST', 'auth/transfer-requests', [
      FakeReply.json(201, fixture('account/transfer.json')),
    ]);

    await controller().ask(const GoogleProof());

    expect(api.requestsTo('POST', 'auth/transfer-requests').single.data, {
      'id_token': 'google-1',
    });
    // Firebase was only needed for the proof.
    expect(firebase.calls.last, 'signOut');
  });

  test('a stored request is read with its own token', () async {
    start(key);
    api.on('GET', 'auth/transfer-requests/7', [
      FakeReply.json(200, {
        'data': transfer({
          'status': 'declined',
          'decided_at': '2026-12-13T03:15:00+00:00',
          'decline_reason': 'There is a balance to pay.',
        }),
      }),
    ]);

    final open = (await progress())! as TransferOpen;

    expect(
      api
          .requestsTo('GET', 'auth/transfer-requests/7')
          .single
          .headers['Authorization'],
      'Bearer 31|Qx8',
    );
    expect(open.request.status, TransferStatus.declined);
    expect(open.request.declineReason, 'There is a balance to pay.');
  });

  test('a token that stopped working means it was decided', () async {
    start(key);
    api.on('GET', 'auth/transfer-requests/7', [
      const FakeReply.json(401, {
        'error': {'code': 'unauthenticated', 'message': 'Sign in.'},
      }),
    ]);

    expect(await progress(), isA<TransferEnded>());
  });

  test('offline keeps the request to try again', () async {
    start(key);
    api.on('GET', 'auth/transfer-requests/7', [
      const FakeReply.connectionError(),
    ]);

    await expectLater(progress(), throwsA(isA<ApiNetworkFailure>()));
    expect(store.key, key);
  });

  test('withdrawing shows it cancelled; closing forgets it', () async {
    start(key);
    api
      ..on('GET', 'auth/transfer-requests/7', [
        FakeReply.json(200, {'data': transfer()}),
      ])
      ..on('DELETE', 'auth/transfer-requests/7', [
        FakeReply.json(200, {
          'data': transfer({'status': 'cancelled'}),
        }),
      ]);
    await progress();

    await controller().withdraw();

    expect(
      ((await progress())! as TransferOpen).request.status,
      TransferStatus.cancelled,
    );

    await controller().close();

    expect(store.key, isNull);
    expect(await progress(), isNull);
  });

  test('withdrawing one that was just granted says so', () async {
    start(key);
    api
      ..on('GET', 'auth/transfer-requests/7', [
        FakeReply.json(200, {'data': transfer()}),
      ])
      ..on('DELETE', 'auth/transfer-requests/7', [
        const FakeReply.json(401, {
          'error': {'code': 'unauthenticated', 'message': 'Sign in first.'},
        }),
      ]);
    await progress();

    await controller().withdraw();

    expect(await progress(), isA<TransferEnded>());
  });

  test('withdrawing one that was just declined shows the decision', () async {
    start(key);
    api
      ..on('GET', 'auth/transfer-requests/7', [
        FakeReply.json(200, {'data': transfer()}),
        FakeReply.json(200, {
          'data': transfer({'status': 'declined'}),
        }),
      ])
      ..on('DELETE', 'auth/transfer-requests/7', [
        const FakeReply.json(409, {
          'error': {
            'code': 'transfer_already_decided',
            'message': 'Already decided.',
          },
        }),
      ]);
    await progress();

    await controller().withdraw();

    expect(
      ((await progress())! as TransferOpen).request.status,
      TransferStatus.declined,
    );
  });

  group('signing in', () {
    Future<void> signIn() async {
      api.on('POST', 'auth/login', [
        const FakeReply.json(200, {
          'data': {'token': '12|Jm3k'},
        }),
      ]);
      await container
          .read(authServiceProvider)
          .signIn(email: 'maria@example.com', password: 'secret');
      await pumpEventQueue();
    }

    test('forgets a request that was granted', () async {
      start(key);
      api.on('GET', 'auth/transfer-requests/7', [
        const FakeReply.json(401, {
          'error': {'code': 'unauthenticated', 'message': 'Sign in.'},
        }),
      ]);

      await signIn();

      expect(store.key, isNull);
      expect(await progress(), isNull);
      expect(tokens.token, '12|Jm3k');
    });

    test('keeps one still waiting: it may be for another account', () async {
      start(key);
      api.on('GET', 'auth/transfer-requests/7', [
        FakeReply.json(200, {'data': transfer()}),
      ]);

      await signIn();

      expect(store.key, key);
    });
  });

  test('an unknown status parses to unknown', () async {
    start(key);
    api.on('GET', 'auth/transfer-requests/7', [
      FakeReply.json(200, {
        'data': transfer({'status': 'frozen'}),
      }),
    ]);

    expect(
      ((await progress())! as TransferOpen).request.status,
      TransferStatus.unknown,
    );
  });
}
