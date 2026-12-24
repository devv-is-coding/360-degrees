// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Checks in on the booking [reference] at the stop whose code the camera sees.

@ProviderFor(ScanController)
final scanControllerProvider = ScanControllerFamily._();

/// Checks in on the booking [reference] at the stop whose code the camera sees.
final class ScanControllerProvider
    extends $NotifierProvider<ScanController, ScanState> {
  /// Checks in on the booking [reference] at the stop whose code the camera sees.
  ScanControllerProvider._({
    required ScanControllerFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'scanControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$scanControllerHash();

  @override
  String toString() {
    return r'scanControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  ScanController create() => ScanController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScanState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScanState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ScanControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$scanControllerHash() => r'edba6f105871e43d83a3afaa7a25b54c1a0cd219';

/// Checks in on the booking [reference] at the stop whose code the camera sees.

final class ScanControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ScanController,
          ScanState,
          ScanState,
          ScanState,
          (SignedIn, String)
        > {
  ScanControllerFamily._()
    : super(
        retry: null,
        name: r'scanControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Checks in on the booking [reference] at the stop whose code the camera sees.

  ScanControllerProvider call(SignedIn session, String reference) =>
      ScanControllerProvider._(argument: (session, reference), from: this);

  @override
  String toString() => r'scanControllerProvider';
}

/// Checks in on the booking [reference] at the stop whose code the camera sees.

abstract class _$ScanController extends $Notifier<ScanState> {
  late final _$args = ref.$arg as (SignedIn, String);
  SignedIn get session => _$args.$1;
  String get reference => _$args.$2;

  ScanState build(SignedIn session, String reference);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ScanState, ScanState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ScanState, ScanState>,
              ScanState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args.$1, _$args.$2));
  }
}
