// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appConfigCache)
final appConfigCacheProvider = AppConfigCacheProvider._();

final class AppConfigCacheProvider
    extends $FunctionalProvider<AppConfigCache, AppConfigCache, AppConfigCache>
    with $Provider<AppConfigCache> {
  AppConfigCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigCacheHash();

  @$internal
  @override
  $ProviderElement<AppConfigCache> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppConfigCache create(Ref ref) {
    return appConfigCache(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConfigCache value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConfigCache>(value),
    );
  }
}

String _$appConfigCacheHash() => r'41a8b5c225a3421670c3977a8a5b477e00e318c8';

@ProviderFor(appConfigRepository)
final appConfigRepositoryProvider = AppConfigRepositoryProvider._();

final class AppConfigRepositoryProvider
    extends
        $FunctionalProvider<
          AppConfigRepository,
          AppConfigRepository,
          AppConfigRepository
        >
    with $Provider<AppConfigRepository> {
  AppConfigRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigRepositoryHash();

  @$internal
  @override
  $ProviderElement<AppConfigRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppConfigRepository create(Ref ref) {
    return appConfigRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConfigRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConfigRepository>(value),
    );
  }
}

String _$appConfigRepositoryHash() =>
    r'8ec192386dcf634c791385ed24c875c9e1efff2c';

/// The agency's config, read at launch and again when [AppConfigStaleSignal] says it may be out
/// of date. While it is only the one kept from an earlier launch, it is asked for again every
/// 30 seconds.

@ProviderFor(appConfig)
final appConfigProvider = AppConfigProvider._();

/// The agency's config, read at launch and again when [AppConfigStaleSignal] says it may be out
/// of date. While it is only the one kept from an earlier launch, it is asked for again every
/// 30 seconds.

final class AppConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppConfig>,
          AppConfig,
          FutureOr<AppConfig>
        >
    with $FutureModifier<AppConfig>, $FutureProvider<AppConfig> {
  /// The agency's config, read at launch and again when [AppConfigStaleSignal] says it may be out
  /// of date. While it is only the one kept from an earlier launch, it is asked for again every
  /// 30 seconds.
  AppConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigHash();

  @$internal
  @override
  $FutureProviderElement<AppConfig> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AppConfig> create(Ref ref) {
    return appConfig(ref);
  }
}

String _$appConfigHash() => r'03b134bb61a69529e13a05c184f0eb879692b367';

/// Whether the plan includes [feature]; false until the config has loaded.

@ProviderFor(hasFeature)
final hasFeatureProvider = HasFeatureFamily._();

/// Whether the plan includes [feature]; false until the config has loaded.

final class HasFeatureProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the plan includes [feature]; false until the config has loaded.
  HasFeatureProvider._({
    required HasFeatureFamily super.from,
    required Feature super.argument,
  }) : super(
         retry: null,
         name: r'hasFeatureProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$hasFeatureHash();

  @override
  String toString() {
    return r'hasFeatureProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as Feature;
    return hasFeature(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is HasFeatureProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$hasFeatureHash() => r'90b30a0f75615ce9cf7d7e3e6af04be67a99f3d7';

/// Whether the plan includes [feature]; false until the config has loaded.

final class HasFeatureFamily extends $Family
    with $FunctionalFamilyOverride<bool, Feature> {
  HasFeatureFamily._()
    : super(
        retry: null,
        name: r'hasFeatureProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether the plan includes [feature]; false until the config has loaded.

  HasFeatureProvider call(Feature feature) =>
      HasFeatureProvider._(argument: feature, from: this);

  @override
  String toString() => r'hasFeatureProvider';
}

/// Whether the agency is read-only (paused, suspended or closed): nothing can be changed.

@ProviderFor(agencyReadOnly)
final agencyReadOnlyProvider = AgencyReadOnlyProvider._();

/// Whether the agency is read-only (paused, suspended or closed): nothing can be changed.

final class AgencyReadOnlyProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the agency is read-only (paused, suspended or closed): nothing can be changed.
  AgencyReadOnlyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'agencyReadOnlyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$agencyReadOnlyHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return agencyReadOnly(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$agencyReadOnlyHash() => r'a2e70413876e71dbf57fcbd52e9f2ed8f0de123a';
