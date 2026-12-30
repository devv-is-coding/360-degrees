import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/agency/agency_colors.dart';
import '../../tool/agency/agency_problem.dart';
import '../../tool/agency/agency_settings.dart';

final String _sample = File('test/fixtures/agencies/sample.yaml')
    .readAsStringSync()
    .replaceAll('\r', '');

/// What is refused about the sample once [from] in it is [to].
List<String> _problems(String from, String to) {
  expect(_sample, contains(from));
  try {
    AgencySettings.parse('sample', _sample.replaceFirst(from, to));
  } on AgencyProblem catch (e) {
    return e.problems;
  }
  return const [];
}

void main() {
  test('reads every setting', () {
    final agency = AgencySettings.parse('sample', _sample);

    expect(agency.id, 'sample');
    expect(agency.name, 'Sample & Sons "Travel"');
    expect(agency.openedYear, 1999);
    expect(agency.appId, 'com.example.sample');
    expect(agency.downloadPage, 'https://downloads.example.com/sample');
    expect(agency.uptodownPage, 'https://sample.en.uptodown.com/android');
    expect(agency.cardCorners, 4);
    expect(agency.buttonCorners, 5);
    expect(agency.primary, '#005500');
    expect(agency.light.single['ink'], '#111111');
    expect(agency.dark.pairs['sea'], ['#005588', '#003366']);
    expect(agency.texts, {'landingHeroTitle': r'Go "out" & $ee'});
  });

  test('round buttons and an app not out yet', () {
    final agency = AgencySettings.parse(
      'sample',
      _sample
          .replaceFirst('buttons: 5', 'buttons: pill')
          .replaceFirst(
            '  download_page: https://downloads.example.com/sample',
            '  download_page:',
          ),
    );

    expect(agency.buttonCorners, isNull);
    expect(agency.downloadPage, isNull);
  });

  test('an agency needs no words of its own', () {
    final cut = _sample.substring(0, _sample.indexOf('texts:'));

    for (final yaml in [cut, '${cut}texts:\n']) {
      expect(AgencySettings.parse('sample', yaml).texts, isEmpty);
    }
  });

  test('names what is missing, mistyped or the wrong kind', () {
    expect(_problems('    ink: "#111111"\n', ''), [
      'colors.light.ink is missing',
    ]);
    expect(_problems('  accent: "#0000AA"', '  accent: blue'), [
      'colors.accent must be a colour such as "#A43263", not "blue"',
    ]);
    expect(_problems('short_name:', 'shortname:'), [
      'short_name is missing',
      'shortname is not a setting',
    ]);
    expect(_problems('  cards: 4', '  cards: 400'), [
      'corners.cards must be a whole number from 0 to 40, not "400"',
    ]);
    expect(_problems('  buttons: 5', '  buttons: round'), [
      'corners.buttons must be a whole number from 0 to 24, not "round"',
    ]);
    expect(_problems('api_domain: ', 'api_domain: https://'), [
      startsWith('api_domain must be an address without https://'),
    ]);
    expect(_problems('["#005588", "#003366"]', '["#005588"]'), [
      startsWith('colors.light.sea must be two colours'),
    ]);
    expect(_problems('name: Sample & Sons "Travel"', 'name: 360'), [
      'name must be some words on one line, in quotes',
    ]);
  });

  test('a missing section is one problem, not one for each setting', () {
    final cut = _sample.replaceFirst(RegExp(r'fonts:\n.*\n.*\n'), '');
    expect(
      () => AgencySettings.parse('sample', cut),
      throwsA(
        isA<AgencyProblem>().having((e) => e.problems, 'problems', [
          'fonts is missing',
        ]),
      ),
    );
  });

  test('says every problem at once', () {
    expect(
      () => AgencySettings.parse(
        'sample',
        _sample
            .replaceFirst('opened_year: 1999\n', '')
            .replaceFirst('  cards: 4', '  cards: x'),
      ),
      throwsA(
        isA<AgencyProblem>().having(
          (e) => e.problems,
          'problems',
          hasLength(2),
        ),
      ),
    );
  });

  test('a broken or empty file says so', () {
    for (final yaml in ['', 'name: "a', '- a']) {
      expect(
        () => AgencySettings.parse('sample', yaml),
        throwsA(isA<AgencyProblem>()),
        reason: yaml,
      );
    }
  });

  test('colours nobody can read are refused', () {
    expect(_problems('    muted: "#444444"', '    muted: "#AAAAAA"'), [
      startsWith('colors.light.muted is too close to paper to read: contrast'),
      ...List.filled(4, startsWith('colors.light.muted is too close to')),
    ]);
    expect(AgencyColors.contrast('#000000', '#FFFFFF'), closeTo(21, 0.01));
  });

  test('a copied folder still holding the first one\'s ids is refused', () {
    final first = AgencySettings.parse('sample', _sample);
    final copy = AgencySettings.parse(
      'copy',
      _sample
          .replaceFirst('com.example.sample', 'com.example.copy')
          .replaceFirst('sample.example.com', 'copy.example.com'),
    );

    expect(
      () => AgencySettings.checkUnique([first, copy]),
      throwsA(
        isA<AgencyProblem>().having((e) => e.problems, 'problems', [
          'copy and sample have the same app.file_name: sample',
          'copy and sample have the same app.signing: key-sample.properties',
          startsWith('copy and sample have the same firebase.android_app_id'),
          startsWith('copy and sample have the same firebase.ios_app_id'),
          startsWith('copy and sample have the same firebase.ios_client_id'),
          startsWith('copy and sample have the same landing.address'),
          startsWith('copy and sample have the same landing.pages_project'),
        ]),
      ),
    );
    expect(() => AgencySettings.checkUnique([first]), returnsNormally);
  });

  test('the settings of every agency are sound', () {
    final agencies = [
      for (final folder in Directory(
        'agencies',
      ).listSync().whereType<Directory>())
        AgencySettings.parse(
          folder.uri.pathSegments[folder.uri.pathSegments.length - 2],
          File('${folder.path}/agency.yaml').readAsStringSync(),
        ),
    ];

    expect(agencies.map((agency) => agency.id), contains('dumaguete'));
    expect(() => AgencySettings.checkUnique(agencies), returnsNormally);
  });
}
