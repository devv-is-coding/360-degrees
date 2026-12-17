/// Keeps the last `app-config` that loaded, so the app can open offline with the agency's
/// look and plan. Not sensitive: it is what any visitor gets.
abstract interface class AppConfigCache {
  Future<String?> read();

  Future<void> write(String json);
}
