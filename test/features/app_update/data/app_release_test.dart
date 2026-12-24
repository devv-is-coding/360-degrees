import 'dart:convert';
import 'dart:io';

import 'package:dgte_degrees/features/app_update/data/app_release.dart';
import 'package:dgte_degrees/features/app_update/data/app_release_source.dart';
import 'package:dgte_degrees/features/app_update/data/newer_release_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_api.dart';
import '../../../support/test_container.dart';

const _url = 'https://downloads.example.com/360.apk';

void main() {
  group('a version is newer', () {
    bool isNewer(String version, String installed) => AppRelease(
      version: version,
      url: Uri.parse(_url),
    ).isNewerThan(installed);

    test('by its numbers, not its letters', () {
      expect(isNewer('1.0.1', '1.0.0'), isTrue);
      expect(isNewer('1.10.0', '1.9.0'), isTrue);
      expect(isNewer('2.0', '1.9.9'), isTrue);
      expect(isNewer('1.0.0', '1.0.0'), isFalse);
      expect(isNewer('1.0', '1.0.0'), isFalse);
      expect(isNewer('1.0.0', '1.0.1'), isFalse);
    });

    test('never when it cannot be read', () {
      expect(isNewer('soon', '1.0.0'), isFalse);
      expect(isNewer('', '1.0.0'), isFalse);
      expect(isNewer('1.1.0', '1.0.0-dev'), isFalse);
    });
  });

  group('the version to offer', () {
    Future<AppRelease?> offered(FakeReply reply, {bool looks = true}) {
      final page = FakeApi(basePath: '/')
        ..on('GET', 'app-version.json', [reply]);
      final container = testContainer(
        overrides: [
          looksForReleasesProvider.overrideWithValue(looks),
          appReleaseSourceProvider.overrideWithValue(
            AppReleaseSource(Dio()..httpClientAdapter = page),
          ),
          installedVersionProvider.overrideWith((ref) async => '1.0.0'),
        ],
      );
      return container.read(newerReleaseProvider.future);
    }

    FakeReply file(Object? version, Object? url) =>
        FakeReply.json(200, {'version': version, 'url': url});

    test('is a later one with a page to get it from', () async {
      final release = await offered(file('1.1.0', _url));
      expect(release?.version, '1.1.0');
      expect(release?.url, Uri.parse(_url));
    });

    test('is none when up to date or not published', () async {
      expect(await offered(file('1.0.0', _url)), isNull);
      expect(await offered(file('1.1.0', null)), isNull);
    });

    test('is never one from an unsafe address', () async {
      for (final url in [
        'http://a.example/a.apk',
        'market://x',
        'https:',
        '',
      ]) {
        expect(await offered(file('1.1.0', url)), isNull, reason: url);
      }
    });

    test('is none when the answer is not one', () async {
      expect(await offered(const FakeReply.connectionError()), isNull);
      expect(await offered(const FakeReply.text(200, '<html>')), isNull);
      expect(await offered(const FakeReply.text(404, 'gone')), isNull);
      expect(await offered(file(2, _url)), isNull);
      expect(await offered(const FakeReply.json(200, <Object?>[])), isNull);
    });

    test('is not asked for by a build customers do not install', () async {
      expect(await offered(file('1.1.0', _url), looks: false), isNull);
    });
  });

  test("the landing page's own file can be read", () {
    final json = jsonDecode(File('web/app-version.json').readAsStringSync());
    expect(json, {
      'version': isA<String>(),
      'url': anyOf(isNull, isA<String>()),
    });
    final version = (json as Map<String, Object?>)['version']! as String;
    expect(version, matches(RegExp(r'^\d+\.\d+\.\d+$')));
    // A page in it must be one the app takes.
    if (json['url'] != null) expect(AppRelease.read(json), isNotNull);
  });
}
