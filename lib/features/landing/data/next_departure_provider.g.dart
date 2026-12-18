// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_departure_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The tour that leaves next, for the landing page's hero; null when none does.

@ProviderFor(nextDeparture)
final nextDepartureProvider = NextDepartureProvider._();

/// The tour that leaves next, for the landing page's hero; null when none does.

final class NextDepartureProvider
    extends
        $FunctionalProvider<
          AsyncValue<ListingSummary?>,
          ListingSummary?,
          FutureOr<ListingSummary?>
        >
    with $FutureModifier<ListingSummary?>, $FutureProvider<ListingSummary?> {
  /// The tour that leaves next, for the landing page's hero; null when none does.
  NextDepartureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nextDepartureProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nextDepartureHash();

  @$internal
  @override
  $FutureProviderElement<ListingSummary?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ListingSummary?> create(Ref ref) {
    return nextDeparture(ref);
  }
}

String _$nextDepartureHash() => r'8655bf4408bf8b8c4b53cf7fbc73b156fa75efa6';
