import 'package:dgte_degrees/core/app_config/app_config_cache.dart';

/// An [AppConfigCache] in memory, for tests.
class MemoryAppConfigCache implements AppConfigCache {
  String? json;

  @override
  Future<String?> read() async => json;

  @override
  Future<void> write(String json) async => this.json = json;
}
