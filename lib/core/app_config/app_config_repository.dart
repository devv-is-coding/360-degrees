import 'dart:convert';

import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/app_config_cache.dart';
import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';

/// Reads `GET app-config`, keeping the last one that loaded.
class AppConfigRepository {
  AppConfigRepository({required this._api, required this._cache});

  final ApiClient _api;
  final AppConfigCache _cache;

  /// Whether the last config [fetch] gave is only the one kept from an earlier launch.
  bool get usesCachedCopy => _usesCachedCopy;
  bool _usesCachedCopy = false;

  /// The agency's config. Without a connection ([ApiNetworkFailure]) it falls back to the
  /// last one that loaded; any other failure, such as `503 unavailable` while the agency is
  /// set up, is passed on, since a cached config would hide it.
  Future<AppConfig> fetch() async {
    try {
      final (config, json) = await _api.get(
        'app-config',
        decode: (data) {
          final json = data! as Map<String, Object?>;
          return (AppConfig.fromJson(json), json);
        },
      );
      await _keep(json);
      _usesCachedCopy = false;
      return config;
    } on ApiNetworkFailure catch (failure, stackTrace) {
      final cached = await _cached();
      if (cached == null) Error.throwWithStackTrace(failure, stackTrace);
      _usesCachedCopy = true;
      return cached;
    }
  }

  Future<void> _keep(Map<String, Object?> json) async {
    try {
      await _cache.write(jsonEncode(json));
    } on Exception {
      // Best effort: the app works without a cache.
    }
  }

  Future<AppConfig?> _cached() async {
    try {
      final text = await _cache.read();
      if (text == null) return null;
      return AppConfig.fromJson(jsonDecode(text) as Map<String, Object?>);
    } on Object {
      // An unreadable cache is no cache.
      return null;
    }
  }
}
