import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:flutter/services.dart';

/// Loads the app's own fonts, for tests about where real words wrap: the default test
/// font draws every letter as a full square, much wider than the app does.
Future<void> loadAppFonts() async {
  final fonts = 'agencies/${currentAgency.id}/fonts';
  final loader = FontLoader(appTextFont);
  for (final weight in [400, 500, 600, 700]) {
    loader.addFont(rootBundle.load('$fonts/text-$weight.ttf'));
  }
  await loader.load();
  await (FontLoader(
    appAccentFont,
  )..addFont(rootBundle.load('$fonts/accent-600.ttf'))).load();
}
