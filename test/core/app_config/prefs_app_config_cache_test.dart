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
    final cache = PrefsAppConfigCache(SharedPreferencesAsync(), 'a.example');

    expect(await cache.read(), isNull);
    await cache.write('{"a":1}');
    expect(await cache.read(), '{"a":1}');
    expect(
      await PrefsAppConfigCache(SharedPreferencesAsync(), 'a.example').read(),
      '{"a":1}',
    );
  });

  test('a config kept from another agency address is not used', () async {
    final prefs = SharedPreferencesAsync();
    await PrefsAppConfigCache(prefs, 'old.example').write('{"a":1}');

    final cache = PrefsAppConfigCache(prefs, 'new.example');
    expect(await cache.read(), isNull);
    await cache.write('{"a":2}');
    expect(await cache.read(), '{"a":2}');
  });

  test('a config kept before addresses were noted is not used', () async {
    final prefs = SharedPreferencesAsync();
    await prefs.setString('app_config_json', '{"a":1}');

    expect(await PrefsAppConfigCache(prefs, 'new.example').read(), isNull);
  });
}
