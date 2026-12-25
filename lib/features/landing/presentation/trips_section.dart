import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/landing/data/landing_photo.dart';
import 'package:dgte_degrees/features/landing/presentation/eyebrow.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/features/landing/presentation/trip_card.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/split_heading.dart';
import 'package:material_ui/material_ui.dart';

/// "There's a whole world out there": a card for each kind the agency sells (tours, hotel
/// stays, visa services), on the featured photo of that kind's listing in [listings], from
/// [photos]. The pictures only ever come from the API; a kind without one, as visas always
/// are, is a coloured box.
class TripsSection extends StatelessWidget {
  const TripsSection({
    required this.listings,
    required this.photos,
    required this.linkLabel,
    required this.onLink,
    super.key,
  });

  final List<ListingSummary> listings;
  final List<LandingPhoto> photos;

  /// Where each card's arrow leads: the agency's contacts, or the install section.
  final String linkLabel;
  final VoidCallback onLink;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final compact =
        MediaQuery.sizeOf(context).width < LandingLayout.compactWidth;
    final kinds = [
      (
        type: ListingType.tour,
        kicker: l10n.landingServiceToursKicker,
        title: l10n.landingServiceTours,
        body: l10n.landingServiceToursBody,
        colors: palette.sun,
        icon: Icons.auto_awesome,
      ),
      (
        type: ListingType.hotel,
        kicker: l10n.landingServiceHotelsKicker,
        title: l10n.landingServiceHotels,
        body: l10n.landingServiceHotelsBody,
        colors: palette.sea,
        icon: Icons.diamond_outlined,
      ),
      (
        type: ListingType.visa,
        kicker: l10n.landingServiceVisasKicker,
        title: l10n.landingServiceVisas,
        body: l10n.landingServiceVisasBody,
        colors: palette.grove,
        icon: Icons.bolt_outlined,
      ),
    ];
    final minHeight = compact ? 360.0 : 400.0;

    final cards = [
      for (final (i, kind) in kinds.indexed)
        TripCard(
          kicker: kind.kicker,
          title: kind.title,
          body: kind.body,
          photo: _photoOf(kind.type),
          colors: kind.colors,
          icon: kind.icon,
          linkLabel: linkLabel,
          onLink: onLink,
          minHeight: minHeight,
          echoOffset: i / kinds.length,
        ),
    ];

    final heading = SplitHeading(
      title: l10n.landingTripsTitle,
      accent: l10n.landingTripsAccent,
      style: compact ? text.displaySmall : text.displayMedium,
    );
    final intro = Text(
      l10n.landingTripsIntro,
      style: text.titleMedium?.copyWith(
        color: palette.muted,
        fontWeight: FontWeight.w400,
        height: 1.6,
      ),
    );
    return LandingSection(
      color: palette.paper,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScrollReveal(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Eyebrow(l10n.landingTripsEyebrow, rule: false),
                    const SizedBox(height: 20),
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(flex: 3, child: heading),
                          const SizedBox(width: 48),
                          Expanded(flex: 2, child: intro),
                        ],
                      )
                    else ...[
                      heading,
                      const SizedBox(height: 16),
                      intro,
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 48),
              if (wide)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, card) in cards.indexed) ...[
                        if (i > 0) const SizedBox(width: 22),
                        // Side by side, they come in one after another.
                        Expanded(
                          child: ScrollReveal(
                            delay: Duration(milliseconds: 120 * i),
                            child: card,
                          ),
                        ),
                      ],
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, card) in cards.indexed) ...[
                      if (i > 0) const SizedBox(height: 18),
                      ScrollReveal(child: card),
                    ],
                  ],
                ),
            ],
          );
        },
      ),
    );
  }

  Uri? _photoOf(ListingType type) {
    if (!type.hasPhotos) return null;
    final listing = listings.where((l) => l.type == type).firstOrNull;
    if (listing == null) return null;
    for (final photo in photos) {
      if (photo.listing.slug == listing.slug) return photo.url;
    }
    return listing.imageUrl;
  }
}
