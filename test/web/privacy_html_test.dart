import 'dart:io';

import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:flutter_test/flutter_test.dart';

/// The privacy policy, web/privacy.html, is read outside the app: by customers before they
/// install, and by those who check the app.
void main() {
  final html = File('web/privacy.html').readAsStringSync();

  test('every file it shows is there', () {
    final files = RegExp(
      '(?:src="|href="|url\\(")((?:assets/)?[\\w/.-]+\\.\\w+)"',
    ).allMatches(html).map((m) => m.group(1)!).toList();

    expect(files, hasLength(4));
    for (final file in files) {
      final source = file.startsWith('assets/')
          ? file.substring('assets/'.length)
          : 'web/$file';
      expect(File(source).existsSync(), isTrue, reason: file);
    }
  });

  test('it names the agency and how to have the account deleted', () {
    final name = currentAgency.name.replaceAll('&', '&amp;');

    expect(html, contains('Privacy policy: $name'));
    expect(html, contains('id="delete"'));
  });

  test('it holds no address of its own that could go out of date', () {
    expect(html, isNot(matches(RegExp(r'[\w.]+@[\w.]+\.\w+|\+63'))));
  });
}
