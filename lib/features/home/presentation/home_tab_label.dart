import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The label of a home tab.
String homeTabLabel(AppRoute tab, AppLocalizations l10n) => switch (tab) {
  AppRoute.explore => l10n.tabExplore,
  AppRoute.bookings => l10n.tabBookings,
  AppRoute.help => l10n.tabHelp,
  AppRoute.notifications => l10n.tabNotifications,
  _ => l10n.tabAccount,
};

/// The icon of a home tab, filled in while it is the one shown.
IconData homeTabIcon(AppRoute tab, {bool isShown = false}) => switch (tab) {
  AppRoute.explore => isShown ? Icons.explore : Icons.explore_outlined,
  AppRoute.bookings => isShown ? Icons.luggage : Icons.luggage_outlined,
  AppRoute.help => isShown ? Icons.forum : Icons.forum_outlined,
  AppRoute.notifications =>
    isShown ? Icons.notifications : Icons.notifications_outlined,
  _ => isShown ? Icons.person : Icons.person_outline,
};
