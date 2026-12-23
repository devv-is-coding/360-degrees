import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/account/data/transfer_progress.dart';
import 'package:dgte_degrees/features/account/data/transfer_proof.dart';
import 'package:dgte_degrees/features/account/data/transfer_request.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:dgte_degrees/features/account/data/transfer_store_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transfer_controller.g.dart';

/// The customer's request to move here from another agency (docs/API.md, *Moving to this
/// agency*); null when they have none. Read again with `ref.invalidate`.
@Riverpod(keepAlive: true)
class TransferController extends _$TransferController {
  static const String _path = 'auth/transfer-requests';

  @override
  Future<TransferProgress?> build() async {
    final key = await ref.watch(transferStoreProvider).read();
    if (key == null) return null;
    try {
      return TransferOpen(
        await ref
            .read(apiClientProvider)
            .get('$_path/${key.id}', headers: _headers(key), decode: _request),
      );
    } on ApiUnauthenticated {
      return const TransferEnded();
    } on ApiRefusal catch (failure) {
      if (failure.status == 404) return const TransferEnded();
      rethrow;
    }
  }

  /// Asks to move here. Asking again while a request is pending gives the same one back.
  Future<void> ask(TransferProof proof) async {
    final (key, request) = await ref
        .read(apiClientProvider)
        .post(
          _path,
          body: switch (proof) {
            EmailProof(:final email, :final password) => {
              'email': email,
              'password': password,
            },
            GoogleProof() => {'id_token': await _googleToken()},
          },
          decode: (data) {
            final json = data! as Map<String, Object?>;
            final request = _request(json['transfer']);
            return (
              TransferKey(id: request.id, token: json['token']! as String),
              request,
            );
          },
        );
    await ref.read(transferStoreProvider).write(key);
    state = AsyncData(TransferOpen(request));
    if (proof is GoogleProof) await _leaveFirebase();
  }

  /// Withdraws a pending request. One decided meanwhile shows its decision instead.
  Future<void> withdraw() async {
    final key = await ref.read(transferStoreProvider).read();
    if (key == null) return;
    try {
      final request = await ref
          .read(apiClientProvider)
          .deleteAndRead(
            '$_path/${key.id}',
            headers: _headers(key),
            decode: _request,
          );
      state = AsyncData(TransferOpen(request));
    } on ApiUnauthenticated {
      state = const AsyncData(TransferEnded());
    } on ApiRefusal catch (failure) {
      if (failure.code != 'transfer_already_decided') rethrow;
      ref.invalidateSelf();
    }
  }

  /// After a sign-in: forgets a request that was granted. One still waiting stays, since it may
  /// be for another account than the one signed in to.
  Future<void> closeIfGranted() async {
    try {
      if (await ref.read(transferStoreProvider).read() == null) return;
      ref.invalidateSelf();
      final progress = await future;
      if (progress != null && progress.isGranted) await close();
    } on Exception {
      // It is asked about again the next time.
    }
  }

  /// Forgets a request that is over.
  Future<void> close() async {
    await ref.read(transferStoreProvider).delete();
    state = const AsyncData(null);
  }

  /// Firebase was only needed to prove who is asking.
  Future<void> _leaveFirebase() async {
    try {
      await ref.read(firebaseSessionProvider).signOut();
    } on FirebaseSessionFailure {
      // The request is made, which is what matters to the customer.
    }
  }

  Future<String> _googleToken() async {
    final token = await ref.read(firebaseSessionProvider).idToken(fresh: true);
    if (token == null) {
      throw const FirebaseSessionFailure(FirebaseSessionProblem.unavailable);
    }
    return token;
  }

  static Map<String, String> _headers(TransferKey key) => {
    'Authorization': 'Bearer ${key.token}',
  };

  static TransferRequest _request(Object? data) =>
      TransferRequest.fromJson(data! as Map<String, Object?>);
}
