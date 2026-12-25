import 'package:dgte_degrees/core/app_config/app_config_cache.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The [AppConfigCache] on a phone, in shared preferences. The config is kept with the agency
/// address it came from, and one from another address is not used.
class PrefsAppConfigCache implements AppConfigCache {
  PrefsAppConfigCache(this._prefs, this._agencyDomain);

  static const String _key = 'app_config_json';

  final SharedPreferencesAsync _prefs;
  final String _agencyDomain;

  @override
  Future<String?> read() async {
    final kept = await _prefs.getString(_key);
    final from = '$_agencyDomain\n';
    return kept != null && kept.startsWith(from)
        ? kept.substring(from.length)
        : null;
  }

  @override
  Future<void> write(String json) =>
      _prefs.setString(_key, '$_agencyDomain\n$json');
}
