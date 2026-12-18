import 'package:dgte_degrees/core/app_config/feature.dart';

/// Every screen the router knows, with what it needs: the plan [feature] that must be in
/// `app-config`, and whether it [requiresSignIn] (an endpoint marked *token*).
enum AppRoute {
  startup('/startup'),
  root('/'),
  signIn('/sign-in'),
  explore('/explore', feature: Feature.catalog),
  bookings('/bookings', feature: Feature.bookings, requiresSignIn: true),
  notifications(
    '/notifications',
    feature: Feature.notifications,
    requiresSignIn: true,
  ),
  account('/account');

  const AppRoute(this.path, {this.feature, this.requiresSignIn = false});

  final String path;
  final Feature? feature;
  final bool requiresSignIn;

  /// The path of one listing's page, under [explore].
  static String listingPath(String slug) =>
      '${explore.path}/${Uri.encodeComponent(slug)}';

  /// The home tabs, in order.
  static const List<AppRoute> homeTabs = [
    explore,
    bookings,
    notifications,
    account,
  ];

  /// The route at [path], or the route whose screens [path] is under (`/bookings/BK-1` is
  /// under [bookings], so it needs what [bookings] needs); null when there is none.
  static AppRoute? forPath(String path) {
    AppRoute? match;
    for (final route in values) {
      final under = path == route.path || path.startsWith('${route.path}/');
      if (under && route.path.length > (match?.path.length ?? -1)) {
        match = route;
      }
    }
    return match;
  }
}
