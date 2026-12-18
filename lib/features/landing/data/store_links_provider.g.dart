// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_links_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's store links. Neither store lists the app yet; set each link here once it does.

@ProviderFor(storeLinks)
final storeLinksProvider = StoreLinksProvider._();

/// The app's store links. Neither store lists the app yet; set each link here once it does.

final class StoreLinksProvider
    extends $FunctionalProvider<StoreLinks, StoreLinks, StoreLinks>
    with $Provider<StoreLinks> {
  /// The app's store links. Neither store lists the app yet; set each link here once it does.
  StoreLinksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storeLinksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storeLinksHash();

  @$internal
  @override
  $ProviderElement<StoreLinks> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StoreLinks create(Ref ref) {
    return storeLinks(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoreLinks value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoreLinks>(value),
    );
  }
}

String _$storeLinksHash() => r'740eacfb63a6b52eba582cc8d48da81690e76112';
