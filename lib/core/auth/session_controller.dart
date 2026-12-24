import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.g.dart';

/// The token of a [session]; null when signed out, or not known yet.
String? tokenOf(AsyncValue<SessionState> session) => switch (session.value) {
  SignedIn(:final token) => token,
  SignedOut() || null => null,
};

/// The customer's session on this device: restored from the [TokenStore] at launch, set by a
/// sign-in, and wiped by a sign-out or by the API refusing the token (`401 unauthenticated`).
///
/// Providers that hold one customer's data watch this provider, so a sign-out rebuilds them
/// empty and nothing of the previous customer stays on screen.
@Riverpod(keepAlive: true)
class SessionController extends _$SessionController {
  @override
  Future<SessionState> build() async {
    final store = ref.watch(tokenStoreProvider);
    final String? token;
    try {
      token = await store.read();
    } on Exception {
      // A token that cannot be read is no use (an iOS Keychain error, a lost Keystore key):
      // forget it and start signed out, instead of failing every launch the same way.
      try {
        await store.delete();
      } on Exception {
        // Nothing more to do: the next sign-in overwrites it.
      }
      return const SignedOut();
    }
    return token == null ? const SignedOut() : SignedIn(token);
  }

  /// Keeps the token a sign-in returned.
  Future<void> signedIn(String token) async {
    await ref.read(tokenStoreProvider).write(token);
    state = AsyncData(SignedIn(token));
  }

  /// Signs out here at once, even when nothing can be reached, then, when [remote], tells the
  /// API (`POST auth/logout`) so the token stops working there too. A remote sign-out waits for
  /// the session restore first, so a token still being read is logged out as well.
  Future<void> signOut({bool remote = true}) async {
    final token = remote ? await _restoredToken() : null;
    // The token goes first: an app closed half-way must not open signed in again.
    await _forgetToken();
    state = const AsyncData(SignedOut());
    await _leaveFirebase();
    if (token == null) return;
    try {
      await ref
          .read(apiClientProvider)
          .postNoContent(
            'auth/logout',
            headers: {'Authorization': 'Bearer $token'},
          );
    } on ApiFailure {
      // Nothing to do: the wipe above is what protects this device.
    }
  }

  Future<void> _forgetToken() async {
    try {
      await ref.read(tokenStoreProvider).delete();
    } on Exception {
      // A store that cannot delete must not keep the customer signed in on the screen.
    }
  }

  /// Done once no sign-in to Firebase is on its way, whether it worked or not.
  Future<void> firebaseSettled() => _enteringFirebase;
  Future<void> _enteringFirebase = Future.value();

  /// Runs [signIn], a sign-in to Firebase for the customer with [token]. It can finish after
  /// they signed out, so it is undone then: nobody stays in Firebase alone. Failing leaves the
  /// app usable: only what needs Firebase waits until the next sign-in.
  Future<void> alongside(String token, Future<void> Function() signIn) =>
      _enteringFirebase = _enterFirebase(token, signIn);

  Future<void> _enterFirebase(
    String token,
    Future<void> Function() signIn,
  ) async {
    try {
      await signIn();
    } on FirebaseSessionFailure {
      return;
    }
    if (ref.mounted && !isCurrent(token)) await _leaveFirebase();
  }

  Future<void> _leaveFirebase() async {
    try {
      await ref.read(firebaseSessionProvider).signOut();
    } on FirebaseSessionFailure {
      // The API session, the one that opens the customer's data, is gone already.
    }
  }

  /// The API refused [token] (`401 unauthenticated`). Signs out only if it is still the
  /// current token, so a late answer for an old token cannot end a newer session.
  Future<void> tokenRejected(String token) async {
    if (isCurrent(token)) await signOut(remote: false);
  }

  /// The current token once the restore has finished; null when signed out or when the token
  /// store could not be read.
  Future<String?> _restoredToken() async {
    try {
      return switch (await future) {
        SignedIn(:final token) => token,
        SignedOut() => null,
      };
    } on Exception {
      return null;
    }
  }

  /// Whether [token] is the one signed in with now: false once the customer signed out, or
  /// someone else signed in.
  bool isCurrent(String token) => tokenOf(state) == token;
}
