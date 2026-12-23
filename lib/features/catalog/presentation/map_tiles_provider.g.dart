// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_tiles_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Makes what loads one map's tiles, and keeps them on the phone for as long as their server
/// allows. A map closes its own when it goes, so two maps never share one. A tile that cannot
/// load stays empty: the stops on it still show. Tests override it, so they never ask
/// OpenStreetMap.

@ProviderFor(mapTiles)
final mapTilesProvider = MapTilesProvider._();

/// Makes what loads one map's tiles, and keeps them on the phone for as long as their server
/// allows. A map closes its own when it goes, so two maps never share one. A tile that cannot
/// load stays empty: the stops on it still show. Tests override it, so they never ask
/// OpenStreetMap.

final class MapTilesProvider
    extends
        $FunctionalProvider<
          TileProvider Function(),
          TileProvider Function(),
          TileProvider Function()
        >
    with $Provider<TileProvider Function()> {
  /// Makes what loads one map's tiles, and keeps them on the phone for as long as their server
  /// allows. A map closes its own when it goes, so two maps never share one. A tile that cannot
  /// load stays empty: the stops on it still show. Tests override it, so they never ask
  /// OpenStreetMap.
  MapTilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapTilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapTilesHash();

  @$internal
  @override
  $ProviderElement<TileProvider Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TileProvider Function() create(Ref ref) {
    return mapTiles(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TileProvider Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TileProvider Function()>(value),
    );
  }
}

String _$mapTilesHash() => r'f92e0a0e29a9ccfa730dec7b7261978055ccbfbc';
