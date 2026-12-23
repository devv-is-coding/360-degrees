// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Every device the customer is signed in on; none for a guest.

@ProviderFor(devices)
final devicesProvider = DevicesProvider._();

/// Every device the customer is signed in on; none for a guest.

final class DevicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DeviceSession>>,
          List<DeviceSession>,
          FutureOr<List<DeviceSession>>
        >
    with
        $FutureModifier<List<DeviceSession>>,
        $FutureProvider<List<DeviceSession>> {
  /// Every device the customer is signed in on; none for a guest.
  DevicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'devicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$devicesHash();

  @$internal
  @override
  $FutureProviderElement<List<DeviceSession>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DeviceSession>> create(Ref ref) {
    return devices(ref);
  }
}

String _$devicesHash() => r'0581524fb58dbcba6d1075ac18df992016f62986';
