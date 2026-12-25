import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart';

import 'agency_problem.dart';
import 'agency_settings.dart';

/// Makes the app's and the page's icons and the logo of the opening screens from the agency's
/// `logo_source.png`.
class AgencyIcons {
  AgencyIcons(this._agency);

  final AgencySettings _agency;

  String get _source => 'agencies/${_agency.id}/logo_source.png';

  static const String _iosIcons =
      'ios/Runner/Assets.xcassets/AppIcon.appiconset';

  /// Raised when this file makes the pictures in another way, so that they are made again.
  static const int _version = 1;

  /// Where the made pictures are, and no others.
  static const List<String> _made = [
    'android/app/src/main/res',
    'ios/Runner/Assets.xcassets',
    'web',
  ];

  /// Tells pictures made from another logo or background apart.
  String get stamp => _hash(
    utf8
        .encode('$_version ${_agency.iconBackground} ${_agency.primary}')
        .followedBy(File(_source).readAsBytesSync()),
  );

  /// Tells whether the pictures in [project] are still the ones that were made: a picture
  /// changed by hand, or left by a run that was cut short, gives another one.
  static String madeStamp([String project = '.']) {
    final pictures = {
      for (final folder in _made)
        for (final file in Directory(
          '$project/$folder',
        ).listSync(recursive: true).whereType<File>())
          if (file.path.endsWith('.png'))
            file.path.substring(project.length + 1).replaceAll(r'\', '/'): file,
    };
    return _hash([
      for (final path in pictures.keys.toList()..sort()) ...[
        ...utf8.encode(path),
        ...pictures[path]!.readAsBytesSync(),
      ],
    ]);
  }

  /// Refuses a logo the icons can't be made from, before anything is written.
  static void checkLogo(String path, List<int> bytes) {
    final data = Uint8List.fromList(bytes);
    // The decoder reads past the end of a file that is no picture at all.
    final logo = PngDecoder().isValidFile(data) ? decodePng(data) : null;
    if (logo == null) throw AgencyProblem(['$path is not a PNG picture']);
    if (logo.width != logo.height || logo.width < 512) {
      final size = '${logo.width} x ${logo.height}';
      throw AgencyProblem([
        '$path is $size: it must be square and at least 512 x 512',
      ]);
    }
  }

  /// FNV-1a.
  static String _hash(Iterable<int> bytes) {
    var hash = 0xcbf29ce484222325;
    for (final byte in bytes) {
      hash = (hash ^ byte) * 0x100000001b3;
    }
    return [
      hash >>> 32,
      hash & 0xffffffff,
    ].map((half) => half.toRadixString(16).padLeft(8, '0')).join();
  }

  void check() => checkLogo(_source, File(_source).readAsBytesSync());

  Future<void> make() async {
    await _launcherIcons();
    _openingLogos();
  }

  Future<void> _launcherIcons() async {
    final settings = File('build/agency/launcher_icons.yaml')
      ..createSync(recursive: true)
      ..writeAsStringSync('''
flutter_launcher_icons:
  image_path: "$_source"
  android: true
  # Android cuts the icon to the phone's own shape. The default inset of 16% leaves the whole
  # circle of the logo inside that shape, with its background around it.
  adaptive_icon_foreground: "$_source"
  adaptive_icon_background: "${_agency.iconBackground}"
  ios: true
  web:
    generate: true
    image_path: "$_source"
    background_color: "${_agency.iconBackground}"
    theme_color: "${_agency.primary}"
''');
    // Two faults of the package: it rewrites these files, and adds icons for iOS versions that
    // the app doesn't run on.
    final kept = {
      for (final path in [
        'ios/Runner.xcodeproj/project.pbxproj',
        '$_iosIcons/Contents.json',
      ])
        path: File(path).readAsBytesSync(),
    };
    final before = _names(_iosIcons);
    final result = await Process.run('dart', [
      'run',
      'flutter_launcher_icons',
      '-f',
      settings.path,
    ], runInShell: true);
    for (final MapEntry(key: path, value: bytes) in kept.entries) {
      File(path).writeAsBytesSync(bytes);
    }
    for (final name in _names(_iosIcons).difference(before)) {
      File('$_iosIcons/$name').deleteSync();
    }
    // It ends well even when it could not make them.
    if (result.exitCode != 0 || '${result.stdout}'.contains('✕')) {
      throw AgencyProblem([
        'the icons were not made: ${result.stdout}${result.stderr}',
      ]);
    }
  }

  /// The logo cut to its circle, for the screens the phone draws before Flutter runs.
  void _openingLogos() {
    final logo = decodePng(File(_source).readAsBytesSync())!;
    const ios = 'ios/Runner/Assets.xcassets/LaunchImage.imageset';
    for (final (path, size) in [
      ('android/app/src/main/res/drawable-xxhdpi/launch_logo.png', 384),
      ('$ios/LaunchImage.png', 128),
      ('$ios/LaunchImage@2x.png', 256),
      ('$ios/LaunchImage@3x.png', 384),
    ]) {
      final small = copyResize(
        logo.convert(numChannels: 4),
        width: size,
        height: size,
        interpolation: Interpolation.average,
      );
      File(path).writeAsBytesSync(encodePng(copyCropCircle(small), level: 9));
    }
  }

  static Set<String> _names(String folder) => {
    for (final file in Directory(folder).listSync()) file.uri.pathSegments.last,
  };
}
