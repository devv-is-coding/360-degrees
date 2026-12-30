import 'dart:math';
import 'dart:typed_data';

/// A 3D model as a list of triangles, three corners each. Its middle is at zero and its longest
/// side is 1, whatever its file says, so any two models can be placed by the same measure.
final class MeshModel {
  MeshModel({
    required Float32List positions,
    required this.normals,
    required this.textureCoordinates,
    required this.colors,
  }) : assert(positions.length % 9 == 0, 'three corners of x, y and z each'),
       assert(normals.length == positions.length, 'one normal per corner'),
       assert(colors.length == positions.length, 'one colour per corner'),
       positions = _normalized(positions);

  /// x, y and z of each corner.
  final Float32List positions;

  /// The direction each corner faces, x, y and z.
  final Float32List normals;

  /// Where each corner is in the texture, across and down, 0 to 1.
  final Float32List textureCoordinates;

  /// Red, green and blue of each corner as shown on a screen (sRGB), 0 to 1.
  final Float32List colors;

  int get triangleCount => positions.length ~/ 9;

  static Float32List _normalized(Float32List positions) {
    final low = [for (var i = 0; i < 3; i++) double.infinity];
    final high = [for (var i = 0; i < 3; i++) double.negativeInfinity];
    for (var i = 0; i < positions.length; i++) {
      low[i % 3] = min(low[i % 3], positions[i]);
      high[i % 3] = max(high[i % 3], positions[i]);
    }
    final longest = [for (var i = 0; i < 3; i++) high[i] - low[i]].reduce(max);
    final normalized = Float32List(positions.length);
    for (var i = 0; i < positions.length; i++) {
      final middle = (low[i % 3] + high[i % 3]) / 2;
      normalized[i] = (positions[i] - middle) / longest;
    }
    return normalized;
  }
}
