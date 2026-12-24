// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stop_scanner_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's camera. A provider because tests have none.

@ProviderFor(stopScanner)
final stopScannerProvider = StopScannerProvider._();

/// The phone's camera. A provider because tests have none.

final class StopScannerProvider
    extends $FunctionalProvider<StopScanner, StopScanner, StopScanner>
    with $Provider<StopScanner> {
  /// The phone's camera. A provider because tests have none.
  StopScannerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stopScannerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stopScannerHash();

  @$internal
  @override
  $ProviderElement<StopScanner> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StopScanner create(Ref ref) {
    return stopScanner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StopScanner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StopScanner>(value),
    );
  }
}

String _$stopScannerHash() => r'0dcdc2dd9fce22262e703f4bcb385ec8730885de';
