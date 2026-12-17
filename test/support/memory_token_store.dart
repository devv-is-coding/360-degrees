import 'package:dgte_degrees/core/auth/token_store.dart';

/// A [TokenStore] in memory, for tests.
class MemoryTokenStore implements TokenStore {
  MemoryTokenStore([this.token]);

  String? token;

  /// Makes [read] throw, like a Keychain or Keystore the app can no longer read.
  bool failReads = false;

  @override
  Future<String?> read() async {
    if (failReads) throw Exception('unreadable');
    return token;
  }

  @override
  Future<void> write(String token) async => this.token = token;

  @override
  Future<void> delete() async => token = null;
}
