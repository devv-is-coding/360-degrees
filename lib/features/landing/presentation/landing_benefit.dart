import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:material_ui/material_ui.dart';

/// One thing the app does, as the landing page advertises it. Each shows only when the
/// agency's plan has its [feature], so the page never promises what the app will not offer.
enum LandingBenefit {
  browse(Feature.catalog, Icons.travel_explore_outlined),
  book(Feature.bookings, Icons.event_available_outlined),
  pay(Feature.bookings, Icons.payments_outlined),
  chat(Feature.chat, Icons.support_agent_outlined),
  checkIn(Feature.qrCheckIn, Icons.qr_code_2_outlined);

  const LandingBenefit(this.feature, this.icon);

  final Feature feature;
  final IconData icon;

  /// The benefits a plan with [features] offers, in page order.
  static List<LandingBenefit> offeredWith(Set<Feature> features) => [
    for (final benefit in values)
      if (features.contains(benefit.feature)) benefit,
  ];
}
