import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where the router sends a request for [path], or null to let it through.
///
/// - Until `app-config` and the session are ready, everything waits on the startup screen.
/// - The startup screen and `/` go to the first tab the customer can open.
/// - A route whose plan feature is missing goes home (docs/API.md: hide every screen whose
///   feature is missing).
/// - A route that needs a token goes to sign-in while signed out, and remembers itself.
/// - The sign-in screens, once signed in, go back [from] where the customer came, when that is
///   one of the app's own screens, or to their account.
String? appRedirect({
  required String path,
  String? from,
  required AsyncValue<AppConfig> config,
  required AsyncValue<SessionState> session,
}) {
  final appConfig = config.value;
  final sessionState = session.value;
  if (appConfig == null || sessionState == null) {
    return path == AppRoute.startup.path ? null : AppRoute.startup.path;
  }
  final signedIn = sessionState is SignedIn;

  if (path == AppRoute.startup.path || path == AppRoute.root.path) {
    return _firstTab(appConfig, signedIn: signedIn).path;
  }

  final route = AppRoute.forPath(path);
  if (route == null) return null;
  final feature = route.feature;
  if (feature != null && !appConfig.hasFeature(feature)) {
    return AppRoute.root.path;
  }
  if (route.requiresSignIn && !signedIn) {
    return AppRoute.withReturn(AppRoute.signIn.path, path);
  }
  if (route == AppRoute.signIn && signedIn) {
    return isOwnScreen(from) ? from : AppRoute.account.path;
  }
  return null;
}

/// Whether [path] leads to a screen of this app worth returning to: never another address, nor
/// sign-in or startup, which would go round in circles.
bool isOwnScreen(String? path) {
  if (path == null || !path.startsWith('/') || path.startsWith('//')) {
    return false;
  }
  return switch (AppRoute.forPath(path)) {
    null || AppRoute.root || AppRoute.startup || AppRoute.signIn => false,
    _ => true,
  };
}

/// Whether [tab] shows in the home tabs: its feature is in the plan.
bool isTabAvailable(AppRoute tab, AppConfig config) {
  final feature = tab.tabFeature ?? tab.feature;
  return feature == null || config.hasFeature(feature);
}

AppRoute _firstTab(AppConfig config, {required bool signedIn}) =>
    AppRoute.homeTabs.firstWhere(
      (tab) => isTabAvailable(tab, config) && (signedIn || !tab.requiresSignIn),
      orElse: () => AppRoute.account,
    );
