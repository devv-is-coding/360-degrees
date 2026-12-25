import 'package:yaml/yaml.dart';

/// Reads one level of an agency's settings, noting every problem in [problems] instead of
/// stopping at the first. A value with a problem reads as an empty stand-in, which never leaves
/// the tool: settings with problems are refused as a whole.
class SettingsReader {
  SettingsReader(this._values, this._at, this.problems);

  final YamlMap _values;
  final String _at;
  final List<String> problems;
  final Set<String> _known = {};

  String _name(String key) => _at.isEmpty ? key : '$_at.$key';

  /// The settings under [key]. An [optional] one may be left out or empty.
  SettingsReader section(String key, {bool optional = false}) {
    _known.add(key);
    final value = _values[key];
    if (value is! YamlMap && !(optional && value == null)) {
      problems.add('${_name(key)} is missing');
    }
    return SettingsReader(
      value is YamlMap ? value : YamlMap(),
      _name(key),
      // Its settings are all missing too: one line says enough.
      value is YamlMap ? problems : [],
    );
  }

  /// The words of [key], which must match [pattern]; [shape] says what they should look like.
  String text(String key, {RegExp? pattern, String shape = 'some words'}) {
    _known.add(key);
    final value = _values[key];
    if (value == null) {
      problems.add('${_name(key)} is missing');
      return '';
    }
    if (value is! String || value.trim().isEmpty || value.contains('\n')) {
      problems.add('${_name(key)} must be $shape on one line, in quotes');
      return '';
    }
    if (pattern != null && !pattern.hasMatch(value)) {
      problems.add('${_name(key)} must be $shape, not "$value"');
    }
    return value;
  }

  /// As [text], but null when [key] is left empty.
  String? optionalText(String key, {RegExp? pattern, String shape = 'text'}) {
    _known.add(key);
    return _values[key] == null
        ? null
        : text(key, pattern: pattern, shape: shape);
  }

  int number(String key, {required int from, required int to}) {
    _known.add(key);
    final value = _values[key];
    if (value is int && value >= from && value <= to) return value;
    problems.add(
      value == null
          ? '${_name(key)} is missing'
          : '${_name(key)} must be a whole number from $from to $to, not "$value"',
    );
    return from;
  }

  String color(String key) => text(
    key,
    pattern: _color,
    shape: 'a colour such as "#A43263"',
  ).toUpperCase();

  /// Two colours, from the top left to the bottom right.
  List<String> colorPair(String key) {
    _known.add(key);
    final value = _values[key];
    if (value is YamlList &&
        value.length == 2 &&
        value.every((color) => color is String && _color.hasMatch(color))) {
      return [for (final color in value) (color as String).toUpperCase()];
    }
    problems.add(
      '${_name(key)} must be two colours, such as ["#E3A04B", "#CB644C"]',
    );
    return const ['', ''];
  }

  /// Every name and text here, whatever they are called.
  Map<String, String> texts() => {
    for (final key in _values.keys) '$key': text('$key'),
  };

  /// Takes [key] as a setting that was read elsewhere.
  void know(String key) => _known.add(key);

  /// Notes what nobody asked for: usually a mistyped name.
  void refuseOthers() {
    for (final key in _values.keys) {
      if (!_known.contains('$key')) {
        problems.add('${_name('$key')} is not a setting');
      }
    }
  }

  static final RegExp _color = RegExp(r'^#[0-9A-Fa-f]{6}$');
}
