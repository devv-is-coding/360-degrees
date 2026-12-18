import 'package:dgte_degrees/features/landing/data/landing_review.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// One real customer [review], quoted large, with who wrote it, the trip it is about and its
/// stars. The page leaves this section out when there is no review to quote.
class ReviewQuoteSection extends StatelessWidget {
  const ReviewQuoteSection({required this.review, super.key});

  final LandingReview review;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = LandingPalette.of(context);
    final text = Theme.of(context).textTheme;
    final compact =
        MediaQuery.sizeOf(context).width < LandingLayout.compactWidth;
    final name = review.review.customerName.trim();
    final rating = review.review.rating.clamp(0, 5);
    return LandingSection(
      color: palette.mist,
      child: ScrollReveal(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.format_quote_rounded,
                    size: 48,
                    color: palette.mustard,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '“${review.words}”',
                  textAlign: TextAlign.center,
                  style:
                      landingAccent(
                        compact ? text.headlineMedium : text.displaySmall,
                      )?.copyWith(
                        color: palette.ink,
                        height: 1.25,
                        letterSpacing: -0.6,
                      ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ExcludeSemantics(
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: palette.sun.last,
                        foregroundColor: landingOnPhoto,
                        child: Text(
                          _initials(name),
                          style: text.labelLarge?.copyWith(
                            color: landingOnPhoto,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: text.titleMedium?.copyWith(
                              color: palette.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                l10n.landingQuoteReviewed(review.listing.name),
                                style: text.bodyMedium?.copyWith(
                                  color: palette.muted,
                                ),
                              ),
                              Semantics(
                                label: l10n.landingQuoteStars(rating),
                                excludeSemantics: true,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    for (var i = 0; i < rating; i++)
                                      Icon(
                                        Icons.star_rounded,
                                        size: 16,
                                        color: palette.mustard,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p.characters.first.toUpperCase()).join();
  }
}
