import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/landing/data/review_summary.dart';
import 'package:dgte_degrees/features/landing/presentation/eyebrow.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_button_styles.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/logo_orbit.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/split_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The first screen: the pitch for the app with two buttons, and the agency's logo and trip
/// photos in their rings beside it. Under the buttons, the agency's real average rating when it has reviews.
class LandingHero extends StatelessWidget {
  const LandingHero({
    required this.branding,
    required this.foundedYear,
    required this.reviews,
    required this.photos,
    required this.nextDeparture,
    required this.primaryLabel,
    required this.onPrimary,
    required this.secondaryLabel,
    required this.onSecondary,
    super.key,
  });

  final Branding branding;
  final int foundedYear;

  /// The newest listings' reviews together; null hides the rating.
  final ReviewSummary? reviews;

  /// The trips' photos, shown in turn where the logo opens; empty keeps the logo.
  final List<Uri> photos;

  /// The trip that leaves soonest, for the card beside the logo; null hides it.
  final ListingSummary? nextDeparture;

  final String primaryLabel;
  final VoidCallback onPrimary;
  final String secondaryLabel;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) {
    final window = MediaQuery.sizeOf(context).width;
    final compact = window < LandingLayout.compactWidth;
    final pitch = _Pitch(
      agencyName: branding.displayName,
      foundedYear: foundedYear,
      reviews: reviews,
      primaryLabel: primaryLabel,
      onPrimary: onPrimary,
      secondaryLabel: secondaryLabel,
      onSecondary: onSecondary,
    );
    final orbit = LogoOrbit(
      branding: branding,
      photos: photos,
      nextDeparture: nextDeparture,
    );
    return LandingSection(
      color: AppPalette.of(context).paper,
      top: compact ? 24 : 56,
      bottom: compact ? 56 : 96,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 900) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                pitch,
                const SizedBox(height: 48),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: orbit,
                  ),
                ),
              ],
            );
          }
          return Row(
            children: [
              Expanded(flex: 11, child: pitch),
              const SizedBox(width: 32),
              Expanded(flex: 10, child: orbit),
            ],
          );
        },
      ),
    );
  }
}

class _Pitch extends StatelessWidget {
  const _Pitch({
    required this.agencyName,
    required this.foundedYear,
    required this.reviews,
    required this.primaryLabel,
    required this.onPrimary,
    required this.secondaryLabel,
    required this.onSecondary,
  });

  final String agencyName;
  final int foundedYear;
  final ReviewSummary? reviews;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String secondaryLabel;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final width = MediaQuery.sizeOf(context).width;
    final headline = width < LandingLayout.compactWidth
        ? text.displayMedium?.copyWith(fontSize: 46)
        : width < 1100
        ? text.displayLarge?.copyWith(fontSize: 64)
        : text.displayLarge?.copyWith(fontSize: 80);
    final reviews = this.reviews;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Eyebrow(l10n.landingHeroEyebrow('$foundedYear')),
        const SizedBox(height: 24),
        SplitHeading(
          title: l10n.landingHeroTitle,
          accent: l10n.landingHeroAccent,
          style: headline,
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            l10n.landingHeroBody(agencyName),
            style: text.titleLarge?.copyWith(
              color: palette.muted,
              fontWeight: FontWeight.w400,
              height: 1.55,
            ),
          ),
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 28,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HoverMotion(
              builder: (context, _, motion) => Transform.translate(
                offset: Offset(0, -2 * motion),
                child: FilledButton(
                  onPressed: onPrimary,
                  style: landingPillStyle(
                    context,
                    minimumSize: const Size(48, 60),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    textStyle: text.titleMedium,
                    elevation: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(child: Text(primaryLabel)),
                      const SizedBox(width: 12),
                      Transform.translate(
                        offset: Offset(5 * motion, 0),
                        child: const Icon(Icons.arrow_forward, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            _CircleLink(label: secondaryLabel, onPressed: onSecondary),
          ],
        ),
        if (reviews != null) ...[
          const SizedBox(height: 40),
          _Rating(reviews: reviews),
        ],
      ],
    );
  }
}

/// A text button led by a ringed arrow, like "▶ Meet 360 Degrees" in the comp.
class _CircleLink extends StatelessWidget {
  const _CircleLink({required this.label, required this.onPressed});

  /// The circle's width.
  static const double _size = 40;

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    return HoverMotion(
      builder: (context, value, motion) {
        final arrow = Icon(
          Icons.south,
          size: 18,
          color: Color.lerp(scheme.primary, scheme.onPrimary, value),
        );
        return TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: palette.ink,
            // Only the circle answers the mouse, not the whole button.
            overlayColor: Colors.transparent,
            minimumSize: const Size(48, 48),
            textStyle: Theme.of(context).textTheme.titleMedium,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.lerp(
                    scheme.primary.withValues(alpha: 0),
                    scheme.primary,
                    value,
                  ),
                  border: Border.all(
                    color: Color.lerp(palette.line, scheme.primary, value)!,
                    width: 1.5,
                  ),
                ),
                child: SizedBox.square(
                  dimension: _size,
                  // The arrow drops out of the circle as the next one drops in.
                  child: motion == 0
                      ? arrow
                      : ClipOval(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Transform.translate(
                                offset: Offset(0, _size * motion),
                                child: arrow,
                              ),
                              Transform.translate(
                                offset: Offset(0, _size * (motion - 1)),
                                child: arrow,
                              ),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(child: Text(label)),
            ],
          ),
        );
      },
    );
  }
}

/// The real average rating: stars, the number and how many reviews.
class _Rating extends StatelessWidget {
  const _Rating({required this.reviews});

  final ReviewSummary reviews;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
    final text = Theme.of(context).textTheme;
    final shown = reviews.average.toStringAsFixed(1);
    return Semantics(
      label: l10n.landingRatingLabel(shown, reviews.count),
      excludeSemantics: true,
      child: Wrap(
        spacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (var i = 0; i < 5; i++)
            Icon(
              i < reviews.average.round()
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
              size: 20,
              color: palette.mustard,
            ),
          Text(shown, style: text.titleMedium?.copyWith(color: palette.ink)),
          Text(
            l10n.landingReviewsFrom(reviews.count),
            style: text.bodyLarge?.copyWith(color: palette.muted),
          ),
        ],
      ),
    );
  }
}
