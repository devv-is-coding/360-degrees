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
/// - A route that needs a token goes to sign-in while signed out.
String? appRedirect({
  required String path,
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
  if (route.requiresSignIn && !signedIn) return AppRoute.signIn.path;
  return null;
}

/// Whether [tab] shows in the home tabs: its feature is in the plan.
bool isTabAvailable(AppRoute tab, AppConfig config) {
  final feature = tab.feature;
  return feature == null || config.hasFeature(feature);
}

AppRoute _firstTab(AppConfig config, {required bool signedIn}) =>
    AppRoute.homeTabs.firstWhere(
      (tab) => isTabAvailable(tab, config) && (signedIn || !tab.requiresSignIn),
      orElse: () => AppRoute.account,
    );
