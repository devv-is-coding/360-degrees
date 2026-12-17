import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The label of a home tab.
String homeTabLabel(AppRoute tab, AppLocalizations l10n) => switch (tab) {
  AppRoute.explore => l10n.tabExplore,
  AppRoute.bookings => l10n.tabBookings,
  AppRoute.notifications => l10n.tabNotifications,
  _ => l10n.tabAccount,
};

/// The icon of a home tab.
IconData homeTabIcon(AppRoute tab) => switch (tab) {
  AppRoute.explore => Icons.explore_outlined,
  AppRoute.bookings => Icons.luggage_outlined,
  AppRoute.notifications => Icons.notifications_outlined,
  _ => Icons.person_outline,
};
