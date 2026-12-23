import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:material_ui/material_ui.dart';

/// The landing page's theme: the look it shares with the app, in light only.
ThemeData buildLandingTheme(Branding branding) =>
    buildBaseTheme(branding, Brightness.light);
