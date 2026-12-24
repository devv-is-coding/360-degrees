// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destinations_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The places the agency's tours stop at, most visited first.

@ProviderFor(destinations)
final destinationsProvider = DestinationsProvider._();

/// The places the agency's tours stop at, most visited first.

final class DestinationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Destination>>,
          List<Destination>,
          FutureOr<List<Destination>>
        >
    with
        $FutureModifier<List<Destination>>,
        $FutureProvider<List<Destination>> {
  /// The places the agency's tours stop at, most visited first.
  DestinationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'destinationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$destinationsHash();

  @$internal
  @override
  $FutureProviderElement<List<Destination>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Destination>> create(Ref ref) {
    return destinations(ref);
  }
}

String _$destinationsHash() => r'bbe05d1f4141563a8bfad20abdbdaacb71f711f2';
