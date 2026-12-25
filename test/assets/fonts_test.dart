import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

/// A character missing from the fonts is drawn by the phone, and as an empty box where the phone
/// has none for it either, as happened to the peso sign on a TECNO CM5.
void main() {
  final messages = jsonDecode(
    File('lib/l10n/app_en.arb').readAsStringSync(),
  ) as Map<String, Object?>;
  final written = {
    for (final MapEntry(:key, :value) in messages.entries)
      if (!key.startsWith('@') && value is String) ...value.runes,
    ...'₱ñÑ·–—…’×°'.runes,
  }..removeWhere((rune) => rune < 0x20);

  // Every agency's, not only those of the one in use: nobody else would notice.
  for (final folder in Directory(
    'agencies',
  ).listSync().whereType<Directory>()) {
    final agency = folder.uri.pathSegments.lastWhere((part) => part.isNotEmpty);
    // Its own words are among its other settings.
    final all = {
      ...written,
      ...File('${folder.path}/agency.yaml')
          .readAsStringSync()
          .runes
          .where((rune) => rune >= 0x20),
    };
    for (final font in [
      for (final weight in [400, 500, 600, 700]) 'text-$weight',
      'accent-600',
    ]) {
      test('$agency: $font has every character the app writes', () {
        final inFont = _characters(
          File('${folder.path}/fonts/$font.ttf').readAsBytesSync(),
        );

        expect({
          for (final rune in all)
            if (!inFont.contains(rune)) String.fromCharCode(rune),
        }, isEmpty);
      });
    }
  }
}

/// The characters a TrueType font can draw, from its `cmap` table (format 4).
Set<int> _characters(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  var cmap = 0;
  for (var i = 0; i < data.getUint16(4); i++) {
    final entry = 12 + 16 * i;
    if (String.fromCharCodes(bytes, entry, entry + 4) == 'cmap') {
      cmap = data.getUint32(entry + 8);
    }
  }
  final characters = <int>{};
  for (var i = 0; i < data.getUint16(cmap + 2); i++) {
    final table = cmap + data.getUint32(cmap + 8 + 8 * i);
    if (data.getUint16(table) != 4) continue;
    final size = data.getUint16(table + 6);
    for (var at = 0; at < size; at += 2) {
      final end = data.getUint16(table + 14 + at);
      final start = data.getUint16(table + 16 + size + at);
      for (var rune = start; rune <= end && rune != 0xFFFF; rune++) {
        characters.add(rune);
      }
    }
  }
  return characters;
}
