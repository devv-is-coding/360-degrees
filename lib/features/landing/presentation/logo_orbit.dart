import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_slides.dart';
import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:material_ui/material_ui.dart';

/// The hero's picture: the agency's logo on a white disc until the first of [photos] is ready,
/// then those photos of its trips one after another in its place, gold rings echoing out from it,
/// a card naming the next real departure (when there is one), a small "make more memories" card
/// and the agency's own words, such as "360° of wonder", when it has some. Square, as wide as it
/// is given.
class LogoOrbit extends StatelessWidget {
  const LogoOrbit({
    required this.branding,
    required this.photos,
    required this.nextDeparture,
    super.key,
  });

  final Branding branding;

  /// Empty keeps the logo.
  final List<Uri> photos;
  final ListingSummary? nextDeparture;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final d = constraints.maxWidth.clamp(240.0, 600.0);
        final small = d < 440;
        final next = nextDeparture;
        final departs = next?.departsOn;
        return SizedBox.square(
          dimension: d,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Rings rippling out from under the white disc, like an echo.
              EchoRings(
                size: d,
                color: palette.ring,
                from: 0.62,
                strokeWidth: 1.5,
              ),
              // The white disc, lifted off the page, holding the logo.
              DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: palette.ink.withValues(alpha: 0.14),
                      blurRadius: 40,
                      offset: const Offset(0, 18),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(d * 0.022),
                  child: Stack(
                    children: [
                      AgencyLogo(branding: branding, size: d * 0.6),
                      if (photos.isNotEmpty)
                        Positioned.fill(child: _TripPhotos(photos: photos)),
                    ],
                  ),
                ),
              ),
              if (next != null && departs != null)
                Positioned(
                  top: d * 0.2,
                  right: small ? -4 : -12,
                  child: _FloatingCard(
                    maxWidth: small ? 200 : 260,
                    chipColor: palette.teal,
                    icon: Icons.flight_takeoff,
                    label: l10n.landingNextDeparture,
                    title: next.name,
                    subtitle: formatTripDates(
                      departs,
                      next.returnsOn,
                      Localizations.localeOf(context).toString(),
                    ),
                  ),
                ),
              Positioned(
                left: small ? -4 : -24,
                bottom: d * 0.1,
                child: ExcludeSemantics(
                  child: _FloatingCard(
                    maxWidth: small ? 200 : 260,
                    chipColor: palette.mustard,
                    icon: Icons.auto_awesome,
                    title: l10n.landingMemoriesTitle,
                    subtitle: l10n.landingMemoriesBody,
                  ),
                ),
              ),
              if (!small && l10n.landingWonderMark.isNotEmpty)
                Positioned(
                  right: 0,
                  bottom: d * 0.2,
                  child: ExcludeSemantics(
                    child: Transform.rotate(
                      angle: -0.2,
                      child: _Wonder(
                        color: palette.gold,
                        mark: l10n.landingWonderMark,
                        words: l10n.landingWonder,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// [photos] one after another in a circle, over what is under it once the first is ready.
class _TripPhotos extends StatelessWidget {
  const _TripPhotos({required this.photos});

  /// How much wider than the circle a photo is drawn, its sides cut off. Trip photos are wider
  /// than high, and one decoded at the circle's width would be too low to fill it sharply.
  static const double _spread = 1.5;

  final List<Uri> photos;

  @override
  Widget build(BuildContext context) {
    // On its own layer: a photo fading in then draws nothing else of the hero again.
    return RepaintBoundary(
      child: ClipOval(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth * _spread;
            return OverflowBox(
              minWidth: width,
              maxWidth: width,
              child: PhotoSlides(
                photos: photos,
                placeholder: const SizedBox.shrink(),
                placeholderFirst: true,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// A small white card floating over the rings: a coloured chip with an [icon], a [label] (when
/// set), a [title] and a [subtitle].
class _FloatingCard extends StatelessWidget {
  const _FloatingCard({
    required this.maxWidth,
    required this.chipColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.label,
  });

  final double maxWidth;
  final Color chipColor;
  final IconData icon;
  final String? label;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final label = this.label;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: palette.ink.withValues(alpha: 0.1),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 18, 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: chipColor,
                  shape: BoxShape.circle,
                ),
                child: SizedBox.square(
                  dimension: 40,
                  child: Icon(icon, size: 20, color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (label != null)
                      Text(
                        label,
                        style: text.labelSmall?.copyWith(color: palette.muted),
                      ),
                    Text(
                      title,
                      style: text.labelLarge?.copyWith(color: palette.ink),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subtitle,
                      style: text.labelSmall?.copyWith(color: palette.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// [mark] over [words] in capitals, as "360°" over "OF WONDER": a decoration.
class _Wonder extends StatelessWidget {
  const _Wonder({required this.color, required this.mark, required this.words});

  final Color color;
  final String mark;
  final String words;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          mark,
          style: accentStyle(text.headlineLarge)?.copyWith(color: color),
        ),
        Text(
          words.toUpperCase(),
          style: text.labelSmall?.copyWith(color: color, letterSpacing: 2),
        ),
      ],
    );
  }
}
