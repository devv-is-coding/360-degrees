import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/landing/presentation/agency_logo.dart';
import 'package:dgte_degrees/features/landing/presentation/eyebrow.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_underline.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_benefit.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/features/landing/presentation/split_heading.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// "Travel more meaningfully": the agency's logo in an offset frame, beside what the app
/// does, limited to what the agency's plan ([features]) includes, and a link on down the page ([linkLabel], [onLink]).
class AboutSection extends StatelessWidget {
  const AboutSection({
    required this.branding,
    required this.features,
    required this.linkLabel,
    required this.onLink,
    super.key,
  });

  final Branding branding;
  final Set<Feature> features;
  final String linkLabel;
  final VoidCallback onLink;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = LandingPalette.of(context);
    final text = Theme.of(context).textTheme;
    final compact =
        MediaQuery.sizeOf(context).width < LandingLayout.compactWidth;
    final benefits = LandingBenefit.offeredWith(features);
    final cardPayments = features.contains(Feature.stripePayments);
    final story = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Eyebrow(l10n.landingAboutEyebrow, rule: false),
        const SizedBox(height: 20),
        SplitHeading(
          title: l10n.landingAboutTitle,
          accent: l10n.landingAboutAccent,
          style: compact ? text.displaySmall : text.displayMedium,
        ),
        const SizedBox(height: 24),
        Text(
          l10n.landingAboutBody,
          style: text.titleMedium?.copyWith(
            color: palette.muted,
            fontWeight: FontWeight.w400,
            height: 1.65,
          ),
        ),
        if (benefits.isNotEmpty) ...[
          const SizedBox(height: 32),
          for (final (i, benefit) in benefits.indexed) ...[
            if (i > 0) const SizedBox(height: 22),
            _Benefit(benefit: benefit, cardPayments: cardPayments),
          ],
        ],
        const SizedBox(height: 32),
        _UnderlinedLink(label: linkLabel, onPressed: onLink),
      ],
    );
    return LandingSection(
      color: palette.paper,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 900) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 24, bottom: 24),
                  child: ScrollReveal(child: _FramedLogo(branding: branding)),
                ),
                const SizedBox(height: 48),
                ScrollReveal(child: story),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 9,
                child: Padding(
                  padding: const EdgeInsets.only(right: 40, bottom: 40),
                  child: ScrollReveal(child: _FramedLogo(branding: branding)),
                ),
              ),
              const SizedBox(width: 72),
              Expanded(
                flex: 10,
                child: ScrollReveal(
                  delay: const Duration(milliseconds: 120),
                  child: story,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The logo, square, over a thin gold frame set down and to the right.
class _FramedLogo extends StatelessWidget {
  const _FramedLogo({required this.branding});

  final Branding branding;

  @override
  Widget build(BuildContext context) {
    final palette = LandingPalette.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = constraints.maxWidth.clamp(200.0, 520.0);
        return SizedBox(
          width: side,
          height: side,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: side * 0.23,
                top: side * 0.18,
                right: -side * 0.05,
                bottom: -side * 0.06,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: palette.ring),
                  ),
                ),
              ),
              AgencyLogo(branding: branding, size: side, round: false),
            ],
          ),
        );
      },
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.benefit, required this.cardPayments});

  final LandingBenefit benefit;
  final bool cardPayments;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = LandingPalette.of(context);
    final text = Theme.of(context).textTheme;
    final (title, body) = switch (benefit) {
      LandingBenefit.browse => (
        l10n.landingBenefitBrowseTitle,
        l10n.landingBenefitBrowseBody,
      ),
      LandingBenefit.book => (
        l10n.landingBenefitBookTitle,
        l10n.landingBenefitBookBody,
      ),
      LandingBenefit.pay => (
        l10n.landingBenefitPayTitle,
        cardPayments
            ? l10n.landingBenefitPayCardBody
            : l10n.landingBenefitPayAgencyBody,
      ),
      LandingBenefit.chat => (
        l10n.landingBenefitChatTitle,
        l10n.landingBenefitChatBody,
      ),
      LandingBenefit.checkIn => (
        l10n.landingBenefitCheckInTitle,
        l10n.landingBenefitCheckInBody,
      ),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: palette.mist,
            shape: BoxShape.circle,
          ),
          child: SizedBox.square(
            dimension: 44,
            child: Icon(benefit.icon, size: 22, color: palette.teal),
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: text.titleMedium?.copyWith(color: palette.ink),
              ),
              const SizedBox(height: 4),
              Text(
                body,
                style: text.bodyMedium?.copyWith(
                  color: palette.muted,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A brand-coloured text link with an arrow. Under the mouse a thin line draws itself below it
/// and the arrow moves on.
class _UnderlinedLink extends StatelessWidget {
  const _UnderlinedLink({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return HoverMotion(
      builder: (context, value, motion) => TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: primary,
          overlayColor: Colors.transparent,
          padding: EdgeInsets.zero,
          minimumSize: const Size(48, 48),
          textStyle: Theme.of(context).textTheme.titleMedium,
          shape: const RoundedRectangleBorder(),
        ),
        child: HoverUnderline(
          drawn: value,
          color: primary,
          child: Padding(
            // Room on the right for the arrow to move into.
            padding: const EdgeInsets.only(right: 6, bottom: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(child: Text(label)),
                const SizedBox(width: 12),
                Transform.translate(
                  offset: Offset(6 * motion, 0),
                  child: const Icon(Icons.arrow_forward, size: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
