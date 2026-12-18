import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/startup/startup_screen.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_screen.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_screen.dart';
import 'package:dgte_degrees/features/home/presentation/home_screen.dart';
import 'package:dgte_degrees/features/home/presentation/home_tab_label.dart';
import 'package:dgte_degrees/shared/widgets/placeholder_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// The app's router. It re-checks [appRedirect] whenever the app config or the session
/// changes, so a sign-out or a plan change moves the customer off a screen they can no
/// longer open.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(appConfigProvider, (_, _) => refresh.value++)
    ..listen(sessionControllerProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: AppRoute.startup.path,
    refreshListenable: refresh,
    redirect: (context, state) => appRedirect(
      path: state.uri.path,
      config: ref.read(appConfigProvider),
      session: ref.read(sessionControllerProvider),
    ),
    routes: [
      GoRoute(
        path: AppRoute.startup.path,
        builder: (context, state) => const StartupScreen(),
      ),
      // Always redirected to the first tab; the builder only satisfies the router.
      GoRoute(
        path: AppRoute.root.path,
        builder: (context, state) => const StartupScreen(),
      ),
      GoRoute(
        path: AppRoute.signIn.path,
        builder: (context, state) =>
            PlaceholderScreen(title: (l10n) => l10n.signInTitle),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeScreen(shell: shell),
        branches: [
          for (final tab in AppRoute.homeTabs)
            StatefulShellBranch(
              routes: [
                if (tab == AppRoute.explore)
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => const ExploreScreen(),
                    routes: [
                      GoRoute(
                        path: ':slug',
                        builder: (context, state) =>
                            ListingScreen(slug: state.pathParameters['slug']!),
                      ),
                    ],
                  )
                else
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => PlaceholderScreen(
                      title: (l10n) => homeTabLabel(tab, l10n),
                    ),
                  ),
              ],
            ),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}
