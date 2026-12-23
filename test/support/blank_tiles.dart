import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';

/// Map tiles from memory, so tests never ask OpenStreetMap.
class BlankTiles extends TileProvider {
  /// The tiles the map asked for.
  final List<TileCoordinates> asked = [];

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    asked.add(coordinates);
    return MemoryImage(_pixel);
  }

  /// One see-through pixel.
  static final _pixel = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
  );
}
