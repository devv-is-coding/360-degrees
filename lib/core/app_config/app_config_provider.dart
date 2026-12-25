import 'dart:async';

import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/app_config_cache.dart';
import 'package:dgte_degrees/core/app_config/app_config_repository.dart';
import 'package:dgte_degrees/core/app_config/app_config_stale_signal.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/app_config/prefs_app_config_cache.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_config_provider.g.dart';

@Riverpod(keepAlive: true)
AppConfigCache appConfigCache(Ref ref) => PrefsAppConfigCache(
  SharedPreferencesAsync(),
  ref.watch(appEnvironmentProvider).agencyDomain,
);

@Riverpod(keepAlive: true)
AppConfigRepository appConfigRepository(Ref ref) => AppConfigRepository(
  api: ref.watch(apiClientProvider),
  cache: ref.watch(appConfigCacheProvider),
);

/// How long to wait before asking for the config again while there is no connection.
const Duration _offlineRetry = Duration(seconds: 30);

/// The agency's config, read at launch and again when [AppConfigStaleSignal] says it may be out
/// of date. While it is only the one kept from an earlier launch, it is asked for again every
/// 30 seconds.
@Riverpod(keepAlive: true)
Future<AppConfig> appConfig(Ref ref) async {
  ref.watch(appConfigStaleSignalProvider);
  var disposed = false;
  Timer? retry;
  ref.onDispose(() {
    disposed = true;
    retry?.cancel();
  });
  final repository = ref.watch(appConfigRepositoryProvider);
  try {
    return await repository.fetch();
  } finally {
    // Also after a try that failed: the kept config is still the one in use.
    if (repository.usesCachedCopy && !disposed) {
      retry = Timer(_offlineRetry, ref.invalidateSelf);
    }
  }
}

/// Whether the plan includes [feature]; false until the config has loaded.
@riverpod
bool hasFeature(Ref ref, Feature feature) =>
    ref.watch(appConfigProvider).value?.hasFeature(feature) ?? false;

/// Whether the agency is read-only (paused, suspended or closed): nothing can be changed.
@riverpod
bool agencyReadOnly(Ref ref) =>
    ref.watch(appConfigProvider).value?.agency.readOnly ?? false;
