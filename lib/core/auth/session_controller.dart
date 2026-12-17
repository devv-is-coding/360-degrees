import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.g.dart';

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

  /// Signs out: when [remote], tells the API first (`POST auth/logout`), then always wipes the
  /// session here, even when the API cannot be reached. A remote sign-out waits for the session
  /// restore first, so a token still being read is logged out on the server too.
  Future<void> signOut({bool remote = true}) async {
    try {
      if (remote && await _restoredToken() != null) {
        await ref.read(apiClientProvider).postNoContent('auth/logout');
      }
    } on ApiFailure {
      // Nothing to do: the local wipe below is what protects this device.
    } finally {
      state = const AsyncData(SignedOut());
      await ref.read(tokenStoreProvider).delete();
    }
  }

  /// The API refused [token] (`401 unauthenticated`). Signs out only if it is still the
  /// current token, so a late answer for an old token cannot end a newer session.
  Future<void> tokenRejected(String token) async {
    if (_currentToken == token) await signOut(remote: false);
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

  String? get _currentToken => switch (state.value) {
    SignedIn(:final token) => token,
    SignedOut() || null => null,
  };
}
