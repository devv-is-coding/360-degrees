import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'saved_theme_mode_provider.g.dart';

/// The choice the app started with. `main` reads it before the first frame, so the app never
/// opens in one mode and jumps to the other.
@Riverpod(keepAlive: true)
ThemeMode savedThemeMode(Ref ref) => ThemeMode.system;
