import 'package:dgte_degrees/features/help/data/assistant_consent_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The [AssistantConsentStore] of the app, in the phone's plain settings.
class PrefsAssistantConsentStore implements AssistantConsentStore {
  PrefsAssistantConsentStore(this._prefs);

  /// The number goes up when the notice changes, so it is shown again.
  static const String _key = 'assistant_notice_1';

  final SharedPreferencesAsync _prefs;

  @override
  Future<bool> read() async => await _prefs.getBool(_key) ?? false;

  @override
  Future<void> write({required bool given}) =>
      given ? _prefs.setBool(_key, true) : _prefs.remove(_key);
}
