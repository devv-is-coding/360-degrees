import 'package:dgte_degrees/core/app_config/prefs_app_config_cache.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test('keeps the last config json', () async {
    final cache = PrefsAppConfigCache(SharedPreferencesAsync());

    expect(await cache.read(), isNull);
    await cache.write('{"a":1}');
    expect(await cache.read(), '{"a":1}');
    expect(
      await PrefsAppConfigCache(SharedPreferencesAsync()).read(),
      '{"a":1}',
    );
  });
}
