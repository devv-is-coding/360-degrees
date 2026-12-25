import 'dart:convert';
import 'dart:io';

import 'agency/agency_files.dart';
import 'agency/agency_icons.dart';
import 'agency/agency_problem.dart';
import 'agency/agency_settings.dart';

const String _usage = '''
Which agency the app and the landing page are built for (agencies/README.md).

  dart run tool/agency.dart use <agency>    checks agencies/<agency>/ and puts it in the project
  dart run tool/agency.dart check           fails when the project isn't up to date with it
  dart run tool/agency.dart show <setting>  prints one setting, such as app.id
''';

/// Where the last `use` noted what it did; Gradle reads it too.
const String _note = 'android/agency.properties';

/// The files a folder needs beside its settings.
const List<String> _pictures = [
  'logo.jpg',
  'logo_large.jpg',
  'logo_source.png',
];
const List<String> _fonts = [
  'text-400.ttf',
  'text-500.ttf',
  'text-600.ttf',
  'text-700.ttf',
  'accent-600.ttf',
  'text-license.txt',
  'accent-license.txt',
];

Future<void> main(List<String> arguments) async {
  Directory.current = File.fromUri(Platform.script).parent.parent;
  try {
    switch (arguments) {
      case ['use', final id]:
        await _use(id);
      case ['check']:
        await _check();
      case ['show', final setting]:
        _show(setting);
      default:
        stderr.write(_usage);
        exitCode = 2;
    }
  } on AgencyProblem catch (problem) {
    stderr.writeln('The agency is not ready:\n$problem');
    exitCode = 1;
  }
}

Future<void> _use(String id) async {
  final agency = _load(id);
  final icons = AgencyIcons(agency)..check();
  // Everything is worked out before the first file is written.
  await _files(agency);
  final hasIcons =
      _applied('icons') == icons.stamp &&
      _applied('pictures') == AgencyIcons.madeStamp();
  if (!hasIcons) {
    stdout.writeln('Making the icons...');
    // Until they are all made there is no telling whose they are: a run cut short here leaves
    // nothing that passes for finished.
    File(_note).writeAsStringSync(
      _read(_note)
          .replaceAll(RegExp('^(icons|pictures)=.*\n', multiLine: true), ''),
    );
    try {
      await icons.make();
    } on AgencyProblem catch (e) {
      throw AgencyProblem([
        ...e.problems,
        'the project is half changed: run `tool/agency.dart use` again',
      ]);
    }
  }
  final files = await _files(agency);
  var written = 0;
  for (final MapEntry(key: path, value: text) in files.entries) {
    if (_read(path) == text) continue;
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync(text);
    stdout.writeln('  $path');
    written++;
  }
  stdout.writeln(
    'The project is now ${agency.name} ($id). Files written: $written'
    '${hasIcons ? '' : ', and the icons'}.',
  );
}

Future<void> _check() async {
  final agency = _load(_appliedId());
  final files = await _files(agency);
  final old = [
    for (final MapEntry(key: path, value: text) in files.entries)
      if (_read(path) != text) path,
  ];
  if (old.isEmpty) {
    stdout.writeln('The project is up to date with agencies/${agency.id}.');
    return;
  }
  stderr.writeln(
    'These files are not what agencies/${agency.id} says. Run '
    '`dart run tool/agency.dart use ${agency.id}`:\n  ${old.join('\n  ')}',
  );
  exitCode = 1;
}

void _show(String setting) {
  final agency = _load(_appliedId());
  final value = {
    'id': agency.id,
    'name': agency.name,
    'api_domain': agency.apiDomain,
    'app.id': agency.appId,
    'app.file_name': agency.fileName,
    'app.signing': agency.signing,
    'firebase.android_app_id': agency.firebaseAndroidAppId,
    'google_sign_in':
        '${hasGoogleSignIn(agency, _read('android/app/google-services.json'))}',
    'landing.address': agency.landingAddress,
    'landing.pages_project': agency.pagesProject,
  }[setting];
  if (value == null) throw AgencyProblem(['there is no setting "$setting"']);
  stdout.writeln(value);
}

/// The agency in the folder [id], once every folder has been checked against the others.
AgencySettings _load(String id) {
  final ids = [
    for (final folder in Directory('agencies').listSync())
      if (folder is Directory)
        folder.uri.pathSegments.lastWhere((part) => part.isNotEmpty),
  ]..sort();
  if (!ids.contains(id)) {
    throw AgencyProblem([
      'there is no agencies/$id. There is: ${ids.join(', ')}',
    ]);
  }
  final problems = <String>[];
  final agencies = <AgencySettings>[];
  for (final each in ids) {
    try {
      final yaml = File('agencies/$each/agency.yaml');
      if (!yaml.existsSync()) {
        throw AgencyProblem(['agencies/$each has no agency.yaml']);
      }
      agencies.add(AgencySettings.parse(each, yaml.readAsStringSync()));
    } on AgencyProblem catch (e) {
      problems.addAll(e.problems.map((problem) => '$each: $problem'));
    }
  }
  for (final file in [..._pictures, for (final font in _fonts) 'fonts/$font']) {
    if (!File('agencies/$id/$file').existsSync()) {
      problems.add('agencies/$id/$file is missing');
    }
  }
  if (problems.isNotEmpty) throw AgencyProblem(problems);
  AgencySettings.checkUnique(agencies);
  final agency = agencies.firstWhere((agency) => agency.id == id);
  checkFirebase(agency, _read('android/app/google-services.json'));
  return agency;
}

/// The project's files for [agency], the Dart ones formatted as `dart format` does.
Future<Map<String, String>> _files(AgencySettings agency) async {
  final files = agencyFiles(
    agency,
    icons: AgencyIcons(agency).stamp,
    pictures: AgencyIcons.madeStamp(),
    read: _read,
  );
  return {
    for (final MapEntry(key: path, value: text) in files.entries)
      path: path.endsWith('.dart') ? await _format(path, text) : text,
  };
}

Future<String> _format(String path, String text) async {
  final process = await Process.start('dart', [
    'format',
    '--stdin-name=$path',
  ], runInShell: true);
  final output = process.stdout.transform(utf8.decoder).join();
  final errors = process.stderr.transform(utf8.decoder).join();
  process.stdin.add(utf8.encode(text));
  await process.stdin.close();
  final formatted = (await output).replaceAll('\r', '');
  if (await process.exitCode != 0) {
    throw AgencyProblem(['$path could not be formatted: ${await errors}']);
  }
  return formatted;
}

/// A file's text, whatever line endings git gave it here; empty when there is none.
String _read(String path) {
  final file = File(path);
  return file.existsSync()
      ? file.readAsStringSync().replaceAll('\r\n', '\n')
      : '';
}

String _appliedId() =>
    _applied('agency') ??
    (throw AgencyProblem([
      'no agency is in use yet: dart run tool/agency.dart use <agency>',
    ]));

/// A line of what the last `use` noted for Android.
String? _applied(String key) =>
    RegExp('^$key=(.+)\$', multiLine: true).firstMatch(_read(_note))?[1];
