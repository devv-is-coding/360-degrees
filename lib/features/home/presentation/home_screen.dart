import 'dart:async';

import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/app_update/presentation/update_notice.dart';
import 'package:dgte_degrees/features/help/data/assistant_consent.dart';
import 'package:dgte_degrees/features/home/presentation/home_tab_label.dart';
import 'package:dgte_degrees/features/notifications/presentation/alerts_icon.dart';
import 'package:dgte_degrees/features/notifications/presentation/notifications_controller.dart';
import 'package:dgte_degrees/features/wishlist/presentation/save_after_sign_in.dart';
import 'package:dgte_degrees/features/wishlist/presentation/wishlist_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/read_only_banner.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The home shell: the read-only notice, the current tab, and a navigation bar with only the
/// tabs the agency's plan includes.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// Who was signed in when each tab was last on screen.
  final Map<int, SessionState?> _seenBy = {};

  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refreshAlerts);
    // From the start, so signing out takes the consent back even if Help was never opened.
    ref.listenManual(assistantConsentProvider, (_, _) {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_saveTripAskedFor());
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refreshAlerts() {
    final session = ref.read(sessionControllerProvider).value;
    if (session is! SignedIn) return;
    final alerts = notificationsControllerProvider(session);
    if (ref.read(alerts.exists)) ref.invalidate(alerts);
  }

  /// Saves the trip whose heart sent a guest to sign in, now that they are back.
  Future<void> _saveTripAskedFor() async {
    final listing = ref.read(saveAfterSignInProvider.notifier).take();
    final session = ref.read(sessionControllerProvider).value;
    if (listing == null || session is! SignedIn) return;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    String message;
    try {
      await ref
          .read(wishlistControllerProvider(session).notifier)
          .setSaved(listing, saved: true);
      message = l10n.savedDone(listing.name);
    } on Exception catch (e) {
      message = AsyncValueView.failureMessage(e, l10n);
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  /// Opens the [branch] where it was left. Its own tab again, or one the last customer left,
  /// starts over instead.
  void _open(int branch) {
    final shell = widget.shell;
    if (AppRoute.homeTabs[branch] == AppRoute.notifications) _refreshAlerts();
    final left =
        AppRoute.homeTabs[branch].requiresSignIn &&
        _seenBy[branch] != ref.read(sessionControllerProvider).value;
    shell.goBranch(
      branch,
      initialLocation: left || branch == shell.currentIndex,
    );
  }

  static Widget _iconOf(AppRoute tab, {bool isShown = false}) {
    final icon = homeTabIcon(tab, isShown: isShown);
    return tab == AppRoute.notifications ? AlertsIcon(icon) : Icon(icon);
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    _seenBy[shell.currentIndex] = ref.watch(sessionControllerProvider).value;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final config = ref.watch(appConfigProvider).value;
    final tabs = [
      for (final tab in AppRoute.homeTabs)
        if (config == null || isTabAvailable(tab, config)) tab,
    ];
    final current = tabs.indexOf(AppRoute.homeTabs[shell.currentIndex]);
    final hasNotice = config?.agency.readOnly ?? false;

    final screen = Scaffold(
      body: Column(
        children: [
          const ReadOnlyBanner(),
          Expanded(
            // The notice, when it shows, sits under the status bar in the tab's place.
            child: Builder(
              builder: (context) => MediaQuery.removePadding(
                context: context,
                removeTop: hasNotice,
                child: shell,
              ),
            ),
          ),
        ],
      ),
      // A navigation bar needs two destinations; with one tab there is nothing to switch.
      bottomNavigationBar: tabs.length < 2
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const UpdateNotice(),
                DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                  ),
                  child: NavigationBar(
                    // Bookings without a tab are opened from Account, always the last.
                    selectedIndex: current < 0 ? tabs.length - 1 : current,
                    onDestinationSelected: (index) =>
                        _open(AppRoute.homeTabs.indexOf(tabs[index])),
                    destinations: [
                      for (final tab in tabs)
                        NavigationDestination(
                          icon: _iconOf(tab),
                          selectedIcon: _iconOf(tab, isShown: true),
                          label: homeTabLabel(tab, l10n),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
    // Explore's photo asks for light icons over it; every other screen gets these.
    return AnnotatedRegion(
      value:
          theme.appBarTheme.systemOverlayStyle ?? const SystemUiOverlayStyle(),
      child: screen,
    );
  }
}
