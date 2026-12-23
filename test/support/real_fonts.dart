import 'package:flutter/services.dart';

/// Loads the app's own fonts, for tests about where real words wrap: the default test
/// font draws every letter as a full square, much wider than the app does.
Future<void> loadAppFonts() async {
  final loader = FontLoader('DM Sans');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/DMSans-$weight.ttf'));
  }
  await loader.load();
  await (FontLoader(
    'Fraunces',
  )..addFont(rootBundle.load('assets/fonts/Fraunces-SemiBold.ttf'))).load();
}
