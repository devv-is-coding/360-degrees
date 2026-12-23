import 'dart:async';

import 'package:dgte_degrees/core/appearance/saved_theme_mode_provider.dart';
import 'package:dgte_degrees/core/appearance/theme_mode_store_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_controller.g.dart';

/// Whether the app is light, dark, or as the phone is. It belongs to the phone, not to who is
/// signed in.
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() => ref.watch(savedThemeModeProvider);

  /// Changes the app at once, and keeps [mode] for the next launch.
  void choose(ThemeMode mode) {
    state = mode;
    unawaited(_keep(mode));
  }

  Future<void> _keep(ThemeMode mode) async {
    try {
      await ref.read(themeModeStoreProvider).write(mode);
    } on Object {
      // Best effort: the choice then lasts until the app closes.
    }
  }
}
