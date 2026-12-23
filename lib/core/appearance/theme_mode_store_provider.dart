import 'package:dgte_degrees/core/appearance/prefs_theme_mode_store.dart';
import 'package:dgte_degrees/core/appearance/theme_mode_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_mode_store_provider.g.dart';

@Riverpod(keepAlive: true)
ThemeModeStore themeModeStore(Ref ref) =>
    PrefsThemeModeStore(SharedPreferencesAsync());
