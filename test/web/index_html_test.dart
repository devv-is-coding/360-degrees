import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The landing page's shell, web/index.html, names files it wants early. A renamed font or logo
/// would leave it fetching a file that is gone, and loading slowly again, without any error.
void main() {
  final html = File('web/index.html').readAsStringSync();
  final pubspec = File('pubspec.yaml').readAsStringSync();

  test('every font and logo it preloads is a bundled asset', () {
    final preloaded = RegExp('rel="preload" href="assets/(assets/[^"]+)"')
        .allMatches(html)
        .map((m) => m.group(1)!)
        .toList();

    expect(preloaded, isNotEmpty);
    for (final asset in preloaded) {
      expect(File(asset).existsSync(), isTrue, reason: asset);
      expect(pubspec, contains(asset));
    }
  });

  test('every font of the page is preloaded', () {
    final fonts = RegExp(r'asset: (assets/fonts/\S+)')
        .allMatches(pubspec)
        .map((m) => m.group(1)!)
        .toList();

    expect(fonts, isNotEmpty);
    for (final font in fonts) {
      expect(html, contains('href="assets/$font"'));
    }
  });
}
