import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/features/home/presentation/home_tab_label.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The home shell: the read-only notice, the current tab, and a navigation bar with only the
/// tabs the agency's plan includes. Phase 2 designs it; this is the working structure.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final config = ref.watch(appConfigProvider).value;
    final tabs = [
      for (final tab in AppRoute.homeTabs)
        if (config == null || isTabAvailable(tab, config)) tab,
    ];
    final current = tabs.indexOf(AppRoute.homeTabs[shell.currentIndex]);

    return Scaffold(
      body: Column(
        children: [
          const SafeArea(bottom: false, child: ReadOnlyBanner()),
          Expanded(child: shell),
        ],
      ),
      // A navigation bar needs two destinations; with one tab there is nothing to switch.
      bottomNavigationBar: tabs.length < 2
          ? null
          : NavigationBar(
              selectedIndex: current < 0 ? 0 : current,
              onDestinationSelected: (index) {
                final branch = AppRoute.homeTabs.indexOf(tabs[index]);
                shell.goBranch(
                  branch,
                  initialLocation: branch == shell.currentIndex,
                );
              },
              destinations: [
                for (final tab in tabs)
                  NavigationDestination(
                    icon: Icon(homeTabIcon(tab)),
                    label: homeTabLabel(tab, l10n),
                  ),
              ],
            ),
    );
  }
}
