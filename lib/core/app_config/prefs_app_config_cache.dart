import 'package:dgte_degrees/core/app_config/app_config_cache.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The [AppConfigCache] on a phone, in shared preferences.
class PrefsAppConfigCache implements AppConfigCache {
  PrefsAppConfigCache(this._prefs);

  static const String _key = 'app_config_json';

  final SharedPreferencesAsync _prefs;

  @override
  Future<String?> read() => _prefs.getString(_key);

  @override
  Future<void> write(String json) => _prefs.setString(_key, json);
}
