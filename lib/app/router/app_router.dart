import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/startup/startup_screen.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/account/presentation/account_screen.dart';
import 'package:dgte_degrees/features/account/presentation/change_email_screen.dart';
import 'package:dgte_degrees/features/account/presentation/change_password_screen.dart';
import 'package:dgte_degrees/features/account/presentation/devices_screen.dart';
import 'package:dgte_degrees/features/account/presentation/forgot_password_screen.dart';
import 'package:dgte_degrees/features/account/presentation/move_screen.dart';
import 'package:dgte_degrees/features/account/presentation/profile_screen.dart';
import 'package:dgte_degrees/features/account/presentation/sign_in_screen.dart';
import 'package:dgte_degrees/features/account/presentation/sign_up_screen.dart';
import 'package:dgte_degrees/features/bookings/presentation/book_screen.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_screen.dart';
import 'package:dgte_degrees/features/bookings/presentation/bookings_screen.dart';
import 'package:dgte_degrees/features/bookings/presentation/refund_screen.dart';
import 'package:dgte_degrees/features/bookings/presentation/review_screen.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_screen.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_screen.dart';
import 'package:dgte_degrees/features/check_in/presentation/booking_code_screen.dart';
import 'package:dgte_degrees/features/check_in/presentation/scan_stop_screen.dart';
import 'package:dgte_degrees/features/help/presentation/chat_screen.dart';
import 'package:dgte_degrees/features/help/presentation/help_screen.dart';
import 'package:dgte_degrees/features/home/presentation/home_screen.dart';
import 'package:dgte_degrees/features/notifications/presentation/notifications_screen.dart';
import 'package:dgte_degrees/features/wishlist/presentation/saved_trips_screen.dart';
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

  final root = GlobalKey<NavigatorState>();
  final router = GoRouter(
    navigatorKey: root,
    initialLocation: AppRoute.startup.path,
    refreshListenable: refresh,
    redirect: (context, state) => appRedirect(
      path: state.uri.path,
      from: _returnPath(state),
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
        builder: (context, state) => SignInScreen(from: _returnPath(state)),
        routes: [
          GoRoute(
            path: _under(AppRoute.signIn, AppRoute.signUpPath),
            builder: (context, state) => SignUpScreen(from: _returnPath(state)),
          ),
          GoRoute(
            path: _under(AppRoute.signIn, AppRoute.forgotPasswordPath),
            builder: (context, state) => ForgotPasswordScreen(
              email: switch (state.extra) {
                final String email => email,
                _ => null,
              },
              from: _returnPath(state),
            ),
          ),
          GoRoute(
            path: _under(AppRoute.signIn, AppRoute.movePath),
            builder: (context, state) => MoveScreen(from: _returnPath(state)),
          ),
        ],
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
                        routes: [
                          GoRoute(
                            path: 'book',
                            // Over the tabs: one thing to finish.
                            parentNavigatorKey: root,
                            builder: (context, state) =>
                                BookScreen(slug: state.pathParameters['slug']!),
                          ),
                        ],
                      ),
                    ],
                  )
                else if (tab == AppRoute.bookings)
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => const BookingsScreen(),
                    routes: [
                      GoRoute(
                        path: ':reference',
                        builder: (context, state) => BookingScreen(
                          reference: state.pathParameters['reference']!,
                        ),
                        routes: [
                          // Its own page here, so going back returns to the booking.
                          GoRoute(
                            path: 'trip/:slug',
                            builder: (context, state) => ListingScreen(
                              slug: state.pathParameters['slug']!,
                            ),
                          ),
                          GoRoute(
                            path: 'refund',
                            parentNavigatorKey: root,
                            builder: (context, state) => RefundScreen(
                              reference: state.pathParameters['reference']!,
                            ),
                          ),
                          GoRoute(
                            path: 'review',
                            parentNavigatorKey: root,
                            builder: (context, state) => ReviewScreen(
                              reference: state.pathParameters['reference']!,
                            ),
                          ),
                          GoRoute(
                            path: 'code',
                            parentNavigatorKey: root,
                            builder: (context, state) => BookingCodeScreen(
                              reference: state.pathParameters['reference']!,
                            ),
                          ),
                          GoRoute(
                            path: 'scan',
                            parentNavigatorKey: root,
                            builder: (context, state) => ScanStopScreen(
                              reference: state.pathParameters['reference']!,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                else if (tab == AppRoute.help)
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => const HelpScreen(),
                    routes: [
                      GoRoute(
                        path: _under(tab, AppRoute.helpChat.path),
                        parentNavigatorKey: root,
                        builder: (context, state) => const ChatScreen(),
                        routes: [
                          GoRoute(
                            path: _under(
                              AppRoute.helpChat,
                              AppRoute.chatDetailsPath,
                            ),
                            parentNavigatorKey: root,
                            builder: (context, state) =>
                                ProfileScreen(returnTo: AppRoute.helpChat.path),
                          ),
                        ],
                      ),
                    ],
                  )
                else if (tab == AppRoute.account)
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => const AccountScreen(),
                    routes: [
                      GoRoute(
                        path: _under(tab, AppRoute.accountSaved.path),
                        builder: (context, state) => const SavedTripsScreen(),
                        routes: [
                          // Its own page here, so going back returns to the list.
                          GoRoute(
                            path: ':slug',
                            builder: (context, state) => ListingScreen(
                              slug: state.pathParameters['slug']!,
                            ),
                          ),
                        ],
                      ),
                      for (final (route, screen) in const [
                        (AppRoute.accountProfile, ProfileScreen()),
                        (AppRoute.accountEmail, ChangeEmailScreen()),
                        (AppRoute.accountPassword, ChangePasswordScreen()),
                        (AppRoute.accountDevices, DevicesScreen()),
                      ])
                        GoRoute(
                          path: _under(tab, route.path),
                          builder: (context, state) => screen,
                        ),
                    ],
                  )
                else
                  GoRoute(
                    path: tab.path,
                    builder: (context, state) => const NotificationsScreen(),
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

/// Where a sign-in screen should return to ([AppRoute.withReturn]).
String? _returnPath(GoRouterState state) =>
    state.uri.queryParameters[AppRoute.returnParameter];

/// [path] as the router wants it inside [parent]'s routes: without the parent's part.
String _under(AppRoute parent, String path) =>
    path.substring(parent.path.length + 1);
