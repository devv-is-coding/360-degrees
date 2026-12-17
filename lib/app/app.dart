import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The app: themed and titled from the agency's branding once `app-config` has loaded, and
/// routed by [appRouterProvider].
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branding = ref.watch(
      appConfigProvider.select((c) => c.value?.branding),
    );
    final theme = branding ?? platformBranding;
    return MaterialApp.router(
      onGenerateTitle: (context) =>
          branding?.displayName ?? AppLocalizations.of(context).appTitle,
      theme: buildAppTheme(theme, Brightness.light),
      darkTheme: buildAppTheme(theme, Brightness.dark),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
