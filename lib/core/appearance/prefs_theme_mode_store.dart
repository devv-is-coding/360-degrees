import 'package:dgte_degrees/core/appearance/theme_mode_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The [ThemeModeStore] on a phone, in shared preferences.
class PrefsThemeModeStore implements ThemeModeStore {
  PrefsThemeModeStore(this._prefs);

  static const String _key = 'theme_mode';

  final SharedPreferencesAsync _prefs;

  @override
  Future<ThemeMode> read() async {
    try {
      final name = await _prefs.getString(_key);
      return ThemeMode.values.asNameMap()[name] ?? ThemeMode.system;
    } on Object {
      // The app must start whatever is kept there.
      return ThemeMode.system;
    }
  }

  @override
  Future<void> write(ThemeMode mode) => _prefs.setString(_key, mode.name);
}
