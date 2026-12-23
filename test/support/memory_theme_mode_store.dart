import 'package:dgte_degrees/core/appearance/theme_mode_store.dart';
import 'package:material_ui/material_ui.dart';

/// A [ThemeModeStore] in memory. With [fails] it can't be written.
class MemoryThemeModeStore implements ThemeModeStore {
  MemoryThemeModeStore({this.fails = false});

  final bool fails;
  ThemeMode mode = ThemeMode.system;

  @override
  Future<ThemeMode> read() async => mode;

  @override
  Future<void> write(ThemeMode mode) async {
    if (fails) throw Exception('no space left');
    this.mode = mode;
  }
}
