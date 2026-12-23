import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

/// Reads a `#RRGGBB` colour (docs/API.md, *GET app-config*) as an opaque [Color].
class HexColorConverter implements JsonConverter<Color, String> {
  const HexColorConverter();

  static final RegExp _pattern = RegExp(r'^#([0-9a-fA-F]{6})$');

  /// Whether [json] is a `#RRGGBB` colour.
  bool canRead(String json) => _pattern.hasMatch(json);

  @override
  Color fromJson(String json) {
    final match = _pattern.firstMatch(json);
    if (match == null) throw FormatException('Not a #RRGGBB colour', json);
    return Color(0xFF000000 | int.parse(match.group(1)!, radix: 16));
  }

  @override
  String toJson(Color object) =>
      '#${(object.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
}
