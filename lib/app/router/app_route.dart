import 'package:dgte_degrees/core/app_config/feature.dart';

/// Every screen the router knows, with what it needs: the plan [feature] that must be in
/// `app-config`, and whether it [requiresSignIn] (an endpoint marked *token*). A part of a path
/// that starts with `:` stands for any one, as the router takes it.
enum AppRoute {
  startup('/startup'),
  root('/'),
  signIn('/sign-in'),
  explore('/explore', feature: Feature.catalog),
  book('/explore/:slug/book', feature: Feature.bookings, requiresSignIn: true),

  /// Without the feature nothing new can be booked, but customers keep the bookings they have
  /// (docs/API.md, *Bookings*): only the tab goes.
  bookings('/bookings', tabFeature: Feature.bookings, requiresSignIn: true),
  help('/help', feature: Feature.chat),
  helpChat('/help/chat', feature: Feature.chat, requiresSignIn: true),
  review(
    '/bookings/:reference/review',
    feature: Feature.reviews,
    requiresSignIn: true,
  ),
  bookingCode(
    '/bookings/:reference/code',
    feature: Feature.qrCheckIn,
    requiresSignIn: true,
  ),
  scanStop(
    '/bookings/:reference/scan',
    feature: Feature.qrCheckIn,
    requiresSignIn: true,
  ),
  notifications(
    '/notifications',
    feature: Feature.notifications,
    requiresSignIn: true,
  ),
  account('/account'),
  accountSaved('/account/saved', requiresSignIn: true),
  accountProfile('/account/profile', requiresSignIn: true),
  accountEmail('/account/email', requiresSignIn: true),
  accountPassword('/account/password', requiresSignIn: true),
  accountDevices('/account/devices', requiresSignIn: true);

  const AppRoute(
    this.path, {
    this.feature,
    this.tabFeature,
    this.requiresSignIn = false,
  });

  final String path;
  final Feature? feature;

  /// The feature its home tab needs, when its screens do not.
  final Feature? tabFeature;
  final bool requiresSignIn;

  /// The path of one listing's page, under [explore].
  static String listingPath(String slug) =>
      '${explore.path}/${Uri.encodeComponent(slug)}';

  /// The path of the page of a saved listing, under [accountSaved].
  static String savedTripPath(String slug) =>
      '${accountSaved.path}/${Uri.encodeComponent(slug)}';

  /// The path of the form that books the listing [slug].
  static String bookPath(String slug) => '${listingPath(slug)}/book';

  /// The path of one booking's page, under [bookings].
  static String bookingPath(String reference) =>
      '${bookings.path}/${Uri.encodeComponent(reference)}';

  /// The path of the page of the listing [slug] that a booking is for, under that booking.
  static String bookedTripPath(String reference, String slug) =>
      '${bookingPath(reference)}/trip/${Uri.encodeComponent(slug)}';

  /// The path of the form that asks for a booking's money back.
  static String refundPath(String reference) =>
      '${bookingPath(reference)}/refund';

  /// The path of the form that reviews what a booking was for.
  static String reviewPath(String reference) =>
      '${bookingPath(reference)}/review';

  /// The path of a booking's own QR code, for a hotel's staff to scan.
  static String bookingCodePath(String reference) =>
      '${bookingPath(reference)}/code';

  /// The path of the camera that scans the code of a stop on a booking's tour.
  static String scanStopPath(String reference) =>
      '${bookingPath(reference)}/scan';

  /// The path of the details an agent needs first, under [helpChat].
  static final String chatDetailsPath = '${helpChat.path}/details';

  /// The screens under [signIn].
  static final String signUpPath = '${signIn.path}/new';
  static final String forgotPasswordPath = '${signIn.path}/forgot';
  static final String movePath = '${signIn.path}/move';

  /// [path], one of the sign-in screens, that brings the customer to [from] once signed in.
  static String withReturn(String path, String? from) => Uri(
    path: path,
    queryParameters: from == null ? null : {returnParameter: from},
  ).toString();

  /// The query parameter [withReturn] puts the way back in.
  static const String returnParameter = 'from';

  /// The home tabs, in order.
  static const List<AppRoute> homeTabs = [
    explore,
    bookings,
    help,
    notifications,
    account,
  ];

  /// The route at [path], or the route whose screens [path] is under (`/bookings/BK-1` is
  /// under [bookings], so it needs what [bookings] needs); null when there is none.
  static AppRoute? forPath(String path) {
    final parts = path.split('/');
    AppRoute? match;
    var length = 0;
    for (final route in values) {
      final own = route.path.split('/');
      final under =
          own.length <= parts.length &&
          own.indexed.every((p) => p.$2.startsWith(':') || p.$2 == parts[p.$1]);
      if (under && own.length > length) {
        match = route;
        length = own.length;
      }
    }
    return match;
  }
}
