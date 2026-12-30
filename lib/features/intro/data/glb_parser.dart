import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dgte_degrees/features/intro/domain/mesh_model.dart';

/// Reads a `.glb` file (binary glTF 2.0): its triangles as one model, and its texture, if any,
/// still packed as a picture file.
///
/// It reads what the opening animation's two models use, not all of glTF: triangles with
/// normals and texture coordinates, one plain colour or texture each, everything placed in the
/// mesh itself. Anything else throws a [FormatException].
({MeshModel mesh, Uint8List? textureBytes}) parseGlb(ByteData file) =>
    _GlbParser(file).parse();

typedef _Json = Map<String, Object?>;

class _GlbParser {
  _GlbParser(this._file);

  static const int _magic = 0x46546C67; // "glTF"
  static const int _headerLength = 12;
  static const int _chunkHeaderLength = 8;
  static const int _triangles = 4;

  final ByteData _file;
  late final _Json _scene;
  late final int _binaryStart;

  ({MeshModel mesh, Uint8List? textureBytes}) parse() {
    const start = _headerLength + _chunkHeaderLength;
    if (_file.lengthInBytes < start || _uint32(0) != _magic) {
      throw const FormatException('Not a .glb file.');
    }
    final jsonLength = _uint32(_headerLength);
    _scene = jsonDecode(utf8.decode(_bytes(start, jsonLength))) as _Json;
    _binaryStart = start + jsonLength + _chunkHeaderLength;
    if (_list('nodes').any(_isMoved)) {
      throw const FormatException('Models with moved nodes are not read.');
    }

    final positions = <double>[];
    final normals = <double>[];
    final textureCoordinates = <double>[];
    final colors = <double>[];
    for (final mesh in _list('meshes')) {
      for (final part in _listIn(mesh, 'primitives')) {
        if ((part['mode'] ?? _triangles) != _triangles) {
          throw const FormatException('Only triangles are read.');
        }
        final attributes = part['attributes']! as _Json;
        final at = _numbers(attributes['POSITION']! as int);
        final facing = _numbers(attributes['NORMAL']! as int);
        final inTexture = _numbers(attributes['TEXCOORD_0']! as int);
        final color = _color(part['material']! as int);
        for (final corner in _numbers(part['indices']! as int)) {
          final i = corner.toInt();
          positions.addAll(at.getRange(i * 3, i * 3 + 3));
          normals.addAll(facing.getRange(i * 3, i * 3 + 3));
          textureCoordinates.addAll(inTexture.getRange(i * 2, i * 2 + 2));
          colors.addAll(color);
        }
      }
    }
    return (
      mesh: MeshModel(
        positions: Float32List.fromList(positions),
        normals: Float32List.fromList(normals),
        textureCoordinates: Float32List.fromList(textureCoordinates),
        colors: Float32List.fromList(colors),
      ),
      textureBytes: _texture(),
    );
  }

  static bool _isMoved(_Json node) => const [
    'matrix',
    'translation',
    'rotation',
    'scale',
  ].any(node.containsKey);

  /// The colour of [material] as a screen shows it: the file holds it in linear light.
  List<double> _color(int material) {
    final surface =
        _list('materials')[material]['pbrMetallicRoughness']! as _Json;
    final factor = surface['baseColorFactor'] as List<Object?>? ?? const [];
    return [
      for (var i = 0; i < 3; i++)
        _toScreen(i < factor.length ? (factor[i]! as num).toDouble() : 1),
    ];
  }

  static double _toScreen(double linear) => linear <= 0.0031308
      ? linear * 12.92
      : 1.055 * pow(linear, 1 / 2.4) - 0.055;

  Uint8List? _texture() {
    final images = _list('images');
    if (images.isEmpty) return null;
    final view = _list('bufferViews')[images.first['bufferView']! as int];
    return _bytes(
      _binaryStart + (view['byteOffset'] as int? ?? 0),
      view['byteLength']! as int,
    );
  }

  /// The numbers of an accessor, one after another.
  List<double> _numbers(int accessor) {
    final description = _list('accessors')[accessor];
    final view = _list('bufferViews')[description['bufferView']! as int];
    final perItem = switch (description['type']) {
      'SCALAR' => 1,
      'VEC2' => 2,
      'VEC3' => 3,
      final type => throw FormatException('Numbers of type $type.'),
    };
    final (size, read) = switch (description['componentType']) {
      5123 => (2, (int at) => _file.getUint16(at, Endian.little).toDouble()),
      5125 => (4, (int at) => _uint32(at).toDouble()),
      5126 => (4, (int at) => _file.getFloat32(at, Endian.little)),
      final type => throw FormatException('Numbers stored as $type.'),
    };
    final step = view['byteStride'] as int? ?? size * perItem;
    final start =
        _binaryStart +
        (view['byteOffset'] as int? ?? 0) +
        (description['byteOffset'] as int? ?? 0);
    return [
      for (var item = 0; item < (description['count']! as int); item++)
        for (var i = 0; i < perItem; i++) read(start + item * step + i * size),
    ];
  }

  int _uint32(int at) => _file.getUint32(at, Endian.little);

  Uint8List _bytes(int start, int length) =>
      Uint8List.sublistView(_file, start, start + length);

  List<_Json> _list(String name) => _listIn(_scene, name);

  static List<_Json> _listIn(_Json from, String name) =>
      (from[name] as List<Object?>? ?? const []).cast<_Json>();
}
