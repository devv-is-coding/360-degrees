import 'package:dgte_degrees/core/auth/token_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The [TokenStore] on a phone: the Android Keystore and the iOS Keychain.
///
/// On iOS the item is readable after the first unlock since boot and never leaves this device
/// (no iCloud Keychain, no backup restore onto another phone). On Android the token is
/// encrypted with a key kept in this device's Keystore, which never leaves it. The app opts out
/// of cloud backups (`android:allowBackup="false"` in AndroidManifest.xml); on Android 12+ that
/// does not stop a device-to-device transfer, but a copied token cannot be decrypted on the new
/// phone, so the session there restores signed out (`SessionController`).
class SecureTokenStore implements TokenStore {
  static const FlutterSecureStorage storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
  );

  static const String _key = 'session_token';

  @override
  Future<String?> read() => storage.read(key: _key);

  @override
  Future<void> write(String token) => storage.write(key: _key, value: token);

  @override
  Future<void> delete() => storage.delete(key: _key);
}
