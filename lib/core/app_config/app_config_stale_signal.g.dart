// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config_stale_signal.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Raised when the app config may be out of date: the customer came back to the app, or an API
/// answer shows it: the plan no longer
/// includes a feature (`403 feature_not_in_plan`), or the agency became read-only
/// (`403 agency_read_only`). [appConfigProvider] watches it and reads `app-config` again, so
/// the missing feature's screens disappear and the read-only notice shows.
///
/// The network layer raises it instead of invalidating the config directly: the config is
/// itself read through the network layer, and Riverpod refuses that cycle.

@ProviderFor(AppConfigStaleSignal)
final appConfigStaleSignalProvider = AppConfigStaleSignalProvider._();

/// Raised when the app config may be out of date: the customer came back to the app, or an API
/// answer shows it: the plan no longer
/// includes a feature (`403 feature_not_in_plan`), or the agency became read-only
/// (`403 agency_read_only`). [appConfigProvider] watches it and reads `app-config` again, so
/// the missing feature's screens disappear and the read-only notice shows.
///
/// The network layer raises it instead of invalidating the config directly: the config is
/// itself read through the network layer, and Riverpod refuses that cycle.
final class AppConfigStaleSignalProvider
    extends $NotifierProvider<AppConfigStaleSignal, int> {
  /// Raised when the app config may be out of date: the customer came back to the app, or an API
  /// answer shows it: the plan no longer
  /// includes a feature (`403 feature_not_in_plan`), or the agency became read-only
  /// (`403 agency_read_only`). [appConfigProvider] watches it and reads `app-config` again, so
  /// the missing feature's screens disappear and the read-only notice shows.
  ///
  /// The network layer raises it instead of invalidating the config directly: the config is
  /// itself read through the network layer, and Riverpod refuses that cycle.
  AppConfigStaleSignalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigStaleSignalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigStaleSignalHash();

  @$internal
  @override
  AppConfigStaleSignal create() => AppConfigStaleSignal();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$appConfigStaleSignalHash() =>
    r'0f287e07ebe2e04a2cdc28b1047c2569bf6b0de1';

/// Raised when the app config may be out of date: the customer came back to the app, or an API
/// answer shows it: the plan no longer
/// includes a feature (`403 feature_not_in_plan`), or the agency became read-only
/// (`403 agency_read_only`). [appConfigProvider] watches it and reads `app-config` again, so
/// the missing feature's screens disappear and the read-only notice shows.
///
/// The network layer raises it instead of invalidating the config directly: the config is
/// itself read through the network layer, and Riverpod refuses that cycle.

abstract class _$AppConfigStaleSignal extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
