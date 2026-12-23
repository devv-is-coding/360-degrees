import 'dart:convert';

import 'package:dgte_degrees/core/auth/secure_token_store.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';

/// The [TransferStore] on a phone, beside the session token but under its own key.
class SecureTransferStore implements TransferStore {
  static const String _key = 'transfer_request';

  @override
  Future<TransferKey?> read() async {
    final text = await SecureTokenStore.storage.read(key: _key);
    if (text == null) return null;
    try {
      final json = jsonDecode(text) as Map<String, Object?>;
      return TransferKey(
        id: json['id']! as int,
        token: json['token']! as String,
      );
    } on Object {
      // Unreadable: the customer can ask again, and gets the same request back.
      return null;
    }
  }

  @override
  Future<void> write(TransferKey key) => SecureTokenStore.storage.write(
    key: _key,
    value: jsonEncode({'id': key.id, 'token': key.token}),
  );

  @override
  Future<void> delete() => SecureTokenStore.storage.delete(key: _key);
}
