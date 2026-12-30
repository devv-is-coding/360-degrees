import 'dart:ui';

import 'package:flutter/foundation.dart';

/// One agency of the platform, as its folder `agencies/<id>/` describes it. Each build of the
/// app and of the landing page is for one agency (`currentAgency`), and holds nothing of the
/// others.
///
/// It is what the build knows by itself. The agency's own name, logo, colours and contacts in
/// the console (`GET app-config`) win once they have loaded.
@immutable
class Agency {
  const Agency({
    required this.id,
    required this.name,
    required this.shortName,
    required this.openedYear,
    required this.apiDomain,
    required this.appId,
    required this.downloadPage,
    required this.uptodownPage,
    required this.landingAddress,
    required this.firebaseAndroidAppId,
    required this.firebaseIosAppId,
    required this.firebaseIosClientId,
    required this.primaryColor,
    required this.accentColor,
  });

  /// The name of its folder in `agencies/`.
  final String id;

  final String name;

  /// The name under the app's icon.
  final String shortName;

  final int openedYear;

  /// The host of its API.
  final String apiDomain;

  /// The Android application id and iOS bundle id.
  final String appId;

  /// Where the Android app can be downloaded; null until it is published.
  final String? downloadPage;

  /// The app's page on Uptodown; null when it isn't there.
  final String? uptodownPage;

  /// The landing page, without a slash at the end.
  final String landingAddress;

  final String firebaseAndroidAppId;
  final String firebaseIosAppId;
  final String firebaseIosClientId;

  final Color primaryColor;
  final Color accentColor;

  /// The bundled logo for small sizes (256 px) and for large ones (520 px).
  String get logo => 'agencies/$id/logo.jpg';
  String get largeLogo => 'agencies/$id/logo_large.jpg';

  /// The licences of the bundled fonts.
  String get textFontLicense => 'agencies/$id/fonts/text-license.txt';
  String get accentFontLicense => 'agencies/$id/fonts/accent-license.txt';
}
