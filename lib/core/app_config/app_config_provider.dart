import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/app_config_cache.dart';
import 'package:dgte_degrees/core/app_config/app_config_repository.dart';
import 'package:dgte_degrees/core/app_config/app_config_stale_signal.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/core/app_config/prefs_app_config_cache.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_config_provider.g.dart';

@Riverpod(keepAlive: true)
AppConfigCache appConfigCache(Ref ref) =>
    PrefsAppConfigCache(SharedPreferencesAsync());

@Riverpod(keepAlive: true)
AppConfigRepository appConfigRepository(Ref ref) => AppConfigRepository(
  api: ref.watch(apiClientProvider),
  cache: ref.watch(appConfigCacheProvider),
);

/// The agency's config, read once per launch and again when an API answer shows it is stale
/// (`403 feature_not_in_plan` or `403 agency_read_only`, through [AppConfigStaleSignal]).
@Riverpod(keepAlive: true)
Future<AppConfig> appConfig(Ref ref) {
  ref.watch(appConfigStaleSignalProvider);
  return ref.watch(appConfigRepositoryProvider).fetch();
}

/// Whether the plan includes [feature]; false until the config has loaded.
@riverpod
bool hasFeature(Ref ref, Feature feature) =>
    ref.watch(appConfigProvider).value?.hasFeature(feature) ?? false;

/// Whether the agency is read-only (paused, suspended or closed): nothing can be changed.
@riverpod
bool agencyReadOnly(Ref ref) =>
    ref.watch(appConfigProvider).value?.agency.readOnly ?? false;
