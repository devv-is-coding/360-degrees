import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/app_config_stale_signal.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/core/appearance/theme_mode_controller.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload_provider.dart';
import 'package:dgte_degrees/features/intro/presentation/intro_overlay.dart';
import 'package:dgte_degrees/l10n/agency_localizations.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The app: themed and titled from the agency's branding once `app-config` has loaded, and
/// routed by [appRouterProvider].
class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The agency may have changed its plan, notice or branding in the meantime.
    _lifecycle = AppLifecycleListener(
      onResume: ref.read(appConfigStaleSignalProvider.notifier).stale,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final branding = ref.watch(
      appConfigProvider.select((c) => c.value?.branding),
    );
    final theme = branding ?? builtInBranding;
    return MaterialApp.router(
      onGenerateTitle: (context) =>
          branding?.displayName ?? currentAgency.shortName,
      theme: buildAppTheme(theme, Brightness.light),
      darkTheme: buildAppTheme(theme, Brightness.dark),
      themeMode: ref.watch(themeModeControllerProvider),
      localizationsDelegates: agencyLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
      // Screens without an app bar need readable status bar icons too.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).appBarTheme.systemOverlayStyle!,
        child: IntroOverlay(
          preload: ref.read(introPreloadProvider),
          branding: theme,
          child: child!,
        ),
      ),
    );
  }
}
