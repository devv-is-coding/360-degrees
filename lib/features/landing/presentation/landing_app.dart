import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_page.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:dgte_degrees/l10n/agency_localizations.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The web landing page's app: themed from the agency's branding once `app-config` has
/// loaded, and from [builtInBranding] until then or when it cannot load.
class LandingApp extends ConsumerWidget {
  const LandingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branding =
        ref.watch(
          appConfigProvider.select((config) => config.value?.branding),
        ) ??
        builtInBranding;
    return MaterialApp(
      title: branding.displayName,
      debugShowCheckedModeBanner: false,
      theme: buildLandingTheme(branding),
      localizationsDelegates: agencyLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const LandingPage(),
    );
  }
}
