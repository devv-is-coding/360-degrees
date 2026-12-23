import 'package:flutter_map/flutter_map.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'map_tiles_provider.g.dart';

/// Makes what loads one map's tiles, and keeps them on the phone for as long as their server
/// allows. A map closes its own when it goes, so two maps never share one. A tile that cannot
/// load stays empty: the stops on it still show. Tests override it, so they never ask
/// OpenStreetMap.
@Riverpod(keepAlive: true)
TileProvider Function() mapTiles(Ref ref) =>
    () => NetworkTileProvider(silenceExceptions: true);
