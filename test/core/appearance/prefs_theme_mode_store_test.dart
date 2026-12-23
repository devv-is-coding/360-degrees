import 'package:dgte_degrees/core/appearance/prefs_theme_mode_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  PrefsThemeModeStore store() => PrefsThemeModeStore(SharedPreferencesAsync());

  test('follows the phone until something is chosen', () async {
    expect(await store().read(), ThemeMode.system);
  });

  test('keeps the choice for the next launch', () async {
    for (final mode in ThemeMode.values) {
      await store().write(mode);
      expect(await store().read(), mode);
    }
  });

  test('a value it does not know follows the phone', () async {
    await SharedPreferencesAsync().setString('theme_mode', 'sepia');
    expect(await store().read(), ThemeMode.system);
  });

  test('a value of another type follows the phone', () async {
    await SharedPreferencesAsync().setInt('theme_mode', 3);
    expect(await store().read(), ThemeMode.system);
  });
}
