import 'dart:async';

import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/account_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_controller.g.dart';

/// The signed-in customer's account; null for a guest. It follows the session, so a sign-out
/// leaves nothing of the customer behind. Read again with `ref.invalidate`.
@Riverpod(keepAlive: true)
class AccountController extends _$AccountController {
  /// The token of the customer the account held here belongs to; null for none.
  String? _owner;

  /// Whether the account held here is that of the customer with [token]; null is a guest.
  bool belongsTo(String? token) => _owner == token;

  @override
  Future<Account?> build() async {
    final session = await ref.watch(sessionControllerProvider.future);
    switch (session) {
      case SignedIn(:final token):
        final account = await ref.read(accountRepositoryProvider).me();
        _owner = token;
        return account;
      case SignedOut():
        _owner = null;
        return null;
    }
  }

  String? get _token => tokenOf(ref.read(sessionControllerProvider));

  Future<void> save({
    required String firstName,
    required String middleName,
    required String lastName,
    required String contactNumber,
  }) async {
    final token = _token;
    final saved = await ref
        .read(accountRepositoryProvider)
        .save(
          firstName: firstName,
          middleName: middleName,
          lastName: lastName,
          contactNumber: contactNumber,
        );
    // Not for whoever is signed in by now, if that is someone else or nobody.
    if (!ref.mounted || token == null || _token != token) return;
    _owner = token;
    state = AsyncData(saved);
  }

  /// Changes the password, then signs in to Firebase again with the new one: Firebase ends its
  /// sessions when a password changes.
  Future<void> changePassword({
    required String current,
    required String password,
  }) async {
    final firebase = ref.read(firebaseSessionProvider);
    final session = ref.read(sessionControllerProvider.notifier);
    final token = _token;
    final email = token == _owner ? state.value?.email : null;
    await ref
        .read(accountRepositoryProvider)
        .changePassword(current: current, password: password);
    if (email == null || token == null) return;
    unawaited(
      session.alongside(
        token,
        () => firebase.signIn(email: email, password: password),
      ),
    );
  }

  /// Deletes the account. Every token stops working at once, so there is nothing left to log
  /// out of on the server.
  Future<void> deleteAccount() async {
    final session = ref.read(sessionControllerProvider.notifier);
    await ref.read(accountRepositoryProvider).delete();
    await session.signOut(remote: false);
  }
}
