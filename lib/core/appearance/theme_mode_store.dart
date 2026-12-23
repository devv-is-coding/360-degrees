import 'package:material_ui/material_ui.dart';

/// Keeps on this phone whether the app is light, dark, or as the phone is.
abstract interface class ThemeModeStore {
  /// The choice kept; as the phone is, when there is none or it can't be read.
  Future<ThemeMode> read();

  Future<void> write(ThemeMode mode);
}
