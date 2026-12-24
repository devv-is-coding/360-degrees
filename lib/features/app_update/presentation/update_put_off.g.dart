// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_put_off.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the customer said "Later" to a new version: not asked again until the next start.

@ProviderFor(UpdatePutOff)
final updatePutOffProvider = UpdatePutOffProvider._();

/// Whether the customer said "Later" to a new version: not asked again until the next start.
final class UpdatePutOffProvider extends $NotifierProvider<UpdatePutOff, bool> {
  /// Whether the customer said "Later" to a new version: not asked again until the next start.
  UpdatePutOffProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updatePutOffProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updatePutOffHash();

  @$internal
  @override
  UpdatePutOff create() => UpdatePutOff();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$updatePutOffHash() => r'89b686cecd1f9c7fe455f88350f2d56160ec264d';

/// Whether the customer said "Later" to a new version: not asked again until the next start.

abstract class _$UpdatePutOff extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
