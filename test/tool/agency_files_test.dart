import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/agency/agency_files.dart';
import '../../tool/agency/agency_problem.dart';
import '../../tool/agency/agency_settings.dart';
import '../../tool/agency/agency_texts.dart';
import '../../tool/agency/dart_text.dart';

String _read(String path) => File(path).readAsStringSync().replaceAll('\r', '');

final String _sample = _read('test/fixtures/agencies/sample.yaml');

Matcher _problem(Object problem) => throwsA(
  isA<AgencyProblem>().having((e) => e.problems, 'problems', [problem]),
);

void main() {
  final sample = AgencySettings.parse('sample', _sample);
  final files = agencyFiles(sample, icons: 'abc', pictures: 'def', read: _read);

  test('nothing of the agency in use now is left in any file', () {
    for (final MapEntry(key: path, value: text) in files.entries) {
      expect(
        text,
        isNot(
          matches(
            RegExp(
              'dumaguete|360 ?deg|360°|A43263|Fraunces',
              caseSensitive: false,
            ),
          ),
        ),
        reason: path,
      );
    }
  });

  test('the app gets the agency\'s name, address and ids', () {
    final agency = files['lib/core/agency/current_agency.dart']!;

    expect(agency, contains("name: 'Sample & Sons \"Travel\"'"));
    expect(agency, contains(r"shortName: 'Sample\'s'"));
    expect(agency, contains("apiDomain: 'sample.example.com'"));
    expect(agency, contains('primaryColor: Color(0xFF005500)'));
    expect(
      files['android/agency.properties'],
      allOf(
        contains('\nappId=com.example.sample\n'),
        contains("\nlabel=Sample's\n"),
        contains('\nsigning=key-sample.properties\n'),
        contains('\nicons=abc\npictures=def\n'),
      ),
    );
  });

  test('the look: colours, corners and the shape of buttons', () {
    final look = files['lib/app/theme/agency_look.dart']!;

    expect(look, contains('ink: Color(0xFF111111)'));
    expect(look, contains('sea: [Color(0xFF005588), Color(0xFF003366)]'));
    expect(look, contains('appCardRadius = 4;'));
    expect(look, contains('landingCardRadius = 2;'));
    expect(look, contains('BorderRadius.all(Radius.circular(5))'));
  });

  test('iOS gets its name and id, and keeps the rest of the project', () {
    final project = files['ios/Runner.xcodeproj/project.pbxproj']!;
    final ids = RegExp('PRODUCT_BUNDLE_IDENTIFIER = (.+);')
        .allMatches(project)
        .map((match) => match[1])
        .toSet();

    expect(ids, {'com.example.sample', 'com.example.sample.RunnerTests'});
    expect(
      project.split('\n').length,
      _read('ios/Runner.xcodeproj/project.pbxproj').split('\n').length,
    );
    expect(
      RegExp("<string>Sample's</string>")
          .allMatches(files['ios/Runner/Info.plist']!),
      hasLength(2),
    );
  });

  test('the page is safe with any name, and reads on any colour', () {
    final page = files['web/index.html']!;

    expect(page, contains('<title>Sample &lt;page&gt;</title>'));
    expect(page, contains('content="All of &quot;Sample&quot; &amp; more"'));
    expect(page, contains('background: #005500; color: #FFFFFF;'));
    expect(page, contains('assets/agencies/sample/fonts/text-400.ttf'));
    expect(page, isNot(contains('[[')));
    // Flutter fills these in when it builds.
    expect(page, contains('{{flutter_js}}'));

    final pale = AgencySettings.parse(
      'sample',
      _sample.replaceFirst('primary: "#005500"', 'primary: "#FFEE88"'),
    );
    expect(
      agencyFiles(pale, icons: '', pictures: '', read: _read)['web/index.html'],
      contains('background: #FFEE88; color: #000000;'),
    );
  });

  test('the privacy page is the agency\'s, in its colours', () {
    final page = files['web/privacy.html'];

    expect(page, isNotNull);
    expect(page, contains('We” is Sample &amp; Sons &quot;Travel&quot;, the'));
    expect(page, contains('assets/agencies/sample/fonts/text-400.ttf'));
    expect(page, contains('--paper: ${sample.light.single['paper']};'));
    expect(page, isNot(contains('[[')));
  });

  test('the page says which version can be downloaded, and where', () {
    expect(jsonDecode(files['web/app-version.json']!), {
      'version': '2.1.0',
      'url': 'https://downloads.example.com/sample',
    });
    expect(
      files['lib/core/agency/current_agency.dart'],
      contains("downloadPage: 'https://downloads.example.com/sample'"),
    );
    expect(
      files['lib/core/agency/current_agency.dart'],
      contains("uptodownPage: 'https://sample.en.uptodown.com/android'"),
    );
  });

  group('own words', () {
    const arb = '''
{
  "title": "Hello",
  "body": "From {agencyName}",
  "@body": {"placeholders": {"agencyName": {"type": "String"}}},
  "count": "{n, plural, other{{n} trips}}",
  "@count": {"placeholders": {"n": {"type": "int"}}}
}''';
    AgencySettings saying(String texts) => AgencySettings.parse(
      'sample',
      '${_sample.substring(0, _sample.indexOf('texts:'))}texts:\n  $texts\n',
    );

    test('take the place of the shared ones', () {
      expect(
        agencyTextsFile(saying('title: It\'s "on" for \$5'), arb),
        contains('String get title => \'It\\\'s "on" for \\\$5\';'),
      );
      expect(
        agencyTextsFile(saying('body: "{agencyName}s of {agencyName}."'), arb),
        contains(
          r"String body(String agencyName) => '${agencyName}s of $agencyName.';",
        ),
      );
    });

    test('for a text that is not there, or fills in what is not there', () {
      expect(
        () => agencyTextsFile(saying('titel: Hi'), arb),
        _problem('texts.titel is not a text of lib/l10n/app_en.arb'),
      );
      expect(
        () => agencyTextsFile(saying('title: "Hi {name}"'), arb),
        _problem('texts.title has no {name} to fill in'),
      );
    });

    test('never replace a text that counts', () {
      expect(
        () => agencyTextsFile(saying('count: Many trips'), arb),
        _problem('texts.count counts or formats something: it stays shared'),
      );
    });
  });

  test('a Dart text is written exactly as it is', () {
    expect(dartText(r'a\n $b {c}'), r"'a\\n \$b {c}'");
  });

  test('an app Firebase does not know is refused', () {
    String services(String id) => jsonEncode({
      'client': [
        {
          'client_info': {
            'mobilesdk_app_id': id,
            'android_client_info': {'package_name': 'com.example.sample'},
          },
        },
      ],
    });

    expect(
      () => checkFirebase(sample, services('1:1:android:aa')),
      returnsNormally,
    );
    expect(
      () => checkFirebase(sample, services('1:1:android:ff')),
      _problem(contains('google-services.json has: 1:1:android:ff')),
    );
    expect(
      () => checkFirebase(sample, _read('android/app/google-services.json')),
      _problem(contains('has no com.example.sample')),
    );
  });

  test('Google sign-in needs a signing key Firebase knows for this app', () {
    String services(String package, {int type = 1}) => jsonEncode({
      'client': [
        {
          'client_info': <String, Object?>{},
          'oauth_client': [
            {
              'client_type': type,
              if (type == 1) 'android_info': {'package_name': package},
            },
          ],
        },
        {'client_info': <String, Object?>{}},
      ],
    });

    expect(hasGoogleSignIn(sample, services('com.example.sample')), isTrue);
    expect(hasGoogleSignIn(sample, services('com.example.other')), isFalse);
    expect(
      hasGoogleSignIn(sample, services('com.example.sample', type: 3)),
      isFalse,
    );
  });
}
