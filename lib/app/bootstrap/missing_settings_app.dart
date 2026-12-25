import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/l10n/agency_localizations.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Run instead of the app when the build has no usable `--dart-define`s (see
/// `readEnvironment`): says so, and how to start the app, instead of hanging on the splash
/// screen. Themed with the platform's branding, since no agency is known.
class MissingSettingsApp extends StatelessWidget {
  const MissingSettingsApp({super.key, this.detail});

  /// What is wrong with the settings, for developers; `main` passes it in debug builds only.
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: buildAppTheme(builtInBranding, Brightness.light),
      darkTheme: buildAppTheme(builtInBranding, Brightness.dark),
      localizationsDelegates: agencyLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: _MissingSettingsScreen(detail: detail),
    );
  }
}

class _MissingSettingsScreen extends StatelessWidget {
  const _MissingSettingsScreen({required this.detail});

  final String? detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final detail = this.detail;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.settings_outlined,
                  size: 48,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.missingSettingsTitle,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.missingSettingsBody,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                if (detail != null) ...[
                  const SizedBox(height: 16),
                  SelectableText(
                    detail,
                    style: theme.textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
