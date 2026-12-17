import 'package:dgte_degrees/core/auth/secure_token_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  test('secure store writes, reads and deletes the token', () async {
    final store = SecureTokenStore();

    expect(await store.read(), isNull);
    await store.write('12|abc');
    expect(await store.read(), '12|abc');
    await store.delete();
    expect(await store.read(), isNull);
  });

  test('keychain item stays on this device, readable after first unlock', () {
    final options = SecureTokenStore.storage.iOptions;

    expect(
      options.accessibility,
      KeychainAccessibility.first_unlock_this_device,
    );
    expect(options.synchronizable, isFalse);
  });
}
