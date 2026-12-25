// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newest_tours_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The newest tours, as the app's Explore opens on them: their photos show in turn in the landing
/// page's hero, and they fill the picture of the app on a phone.

@ProviderFor(newestTours)
final newestToursProvider = NewestToursProvider._();

/// The newest tours, as the app's Explore opens on them: their photos show in turn in the landing
/// page's hero, and they fill the picture of the app on a phone.

final class NewestToursProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ListingSummary>>,
          List<ListingSummary>,
          FutureOr<List<ListingSummary>>
        >
    with
        $FutureModifier<List<ListingSummary>>,
        $FutureProvider<List<ListingSummary>> {
  /// The newest tours, as the app's Explore opens on them: their photos show in turn in the landing
  /// page's hero, and they fill the picture of the app on a phone.
  NewestToursProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'newestToursProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$newestToursHash();

  @$internal
  @override
  $FutureProviderElement<List<ListingSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ListingSummary>> create(Ref ref) {
    return newestTours(ref);
  }
}

String _$newestToursHash() => r'2f81b854522915954fe4640e80e57657599fd890';
