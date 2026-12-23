import 'package:dgte_degrees/core/auth/token_store.dart';

/// A [TokenStore] in memory, for tests.
class MemoryTokenStore implements TokenStore {
  MemoryTokenStore([this.token]);

  String? token;

  /// Makes [read] throw, like a Keychain or Keystore the app can no longer read.
  bool failReads = false;

  /// Makes [write] throw, like a phone whose secure storage is broken.
  bool failWrites = false;

  /// Makes [delete] throw, and leaves the token where it is.
  bool failDeletes = false;

  /// Called as the token is deleted.
  void Function()? onDelete;

  @override
  Future<String?> read() async {
    if (failReads) throw Exception('unreadable');
    return token;
  }

  @override
  Future<void> write(String token) async {
    if (failWrites) throw Exception('cannot write');
    this.token = token;
  }

  @override
  Future<void> delete() async {
    if (failDeletes) throw Exception('cannot delete');
    onDelete?.call();
    token = null;
  }
}
