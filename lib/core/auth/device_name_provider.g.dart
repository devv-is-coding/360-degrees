// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_name_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What this phone is called in the customer's list of devices: its make and model, such as
/// "Google Pixel 8". Never the name its owner gave it, which often holds their own.

@ProviderFor(deviceName)
final deviceNameProvider = DeviceNameProvider._();

/// What this phone is called in the customer's list of devices: its make and model, such as
/// "Google Pixel 8". Never the name its owner gave it, which often holds their own.

final class DeviceNameProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// What this phone is called in the customer's list of devices: its make and model, such as
  /// "Google Pixel 8". Never the name its owner gave it, which often holds their own.
  DeviceNameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceNameProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceNameHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return deviceName(ref);
  }
}

String _$deviceNameHash() => r'e0fb57490637b3dd718302d95f56336c6b9673ae';
