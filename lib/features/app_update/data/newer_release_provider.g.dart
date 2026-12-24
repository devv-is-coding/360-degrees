// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newer_release_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether this build looks for a newer one: only the Android app that customers install.

@ProviderFor(looksForReleases)
final looksForReleasesProvider = LooksForReleasesProvider._();

/// Whether this build looks for a newer one: only the Android app that customers install.

final class LooksForReleasesProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether this build looks for a newer one: only the Android app that customers install.
  LooksForReleasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'looksForReleasesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$looksForReleasesHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return looksForReleases(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$looksForReleasesHash() => r'9cd5f2cd1061d3284e40a859580f79e406417952';

@ProviderFor(appReleaseSource)
final appReleaseSourceProvider = AppReleaseSourceProvider._();

final class AppReleaseSourceProvider
    extends
        $FunctionalProvider<
          AppReleaseSource,
          AppReleaseSource,
          AppReleaseSource
        >
    with $Provider<AppReleaseSource> {
  AppReleaseSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appReleaseSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appReleaseSourceHash();

  @$internal
  @override
  $ProviderElement<AppReleaseSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppReleaseSource create(Ref ref) {
    return appReleaseSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppReleaseSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppReleaseSource>(value),
    );
  }
}

String _$appReleaseSourceHash() => r'9e40d9a3fb4cbaedc650a264a8f2c022dc843fe8';

/// The number of the version installed, such as `1.0.0`.

@ProviderFor(installedVersion)
final installedVersionProvider = InstalledVersionProvider._();

/// The number of the version installed, such as `1.0.0`.

final class InstalledVersionProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// The number of the version installed, such as `1.0.0`.
  InstalledVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'installedVersionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$installedVersionHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return installedVersion(ref);
  }
}

String _$installedVersionHash() => r'321b96bb8794bd81dcb876a524646a155be77d51';

/// The version to offer the customer, asked for once each time the app starts; null when theirs
/// is the latest.

@ProviderFor(newerRelease)
final newerReleaseProvider = NewerReleaseProvider._();

/// The version to offer the customer, asked for once each time the app starts; null when theirs
/// is the latest.

final class NewerReleaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppRelease?>,
          AppRelease?,
          FutureOr<AppRelease?>
        >
    with $FutureModifier<AppRelease?>, $FutureProvider<AppRelease?> {
  /// The version to offer the customer, asked for once each time the app starts; null when theirs
  /// is the latest.
  NewerReleaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'newerReleaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$newerReleaseHash();

  @$internal
  @override
  $FutureProviderElement<AppRelease?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AppRelease?> create(Ref ref) {
    return newerRelease(ref);
  }
}

String _$newerReleaseHash() => r'2c4f7c3a16a0fbe53782ce809aba007d2da23783';
