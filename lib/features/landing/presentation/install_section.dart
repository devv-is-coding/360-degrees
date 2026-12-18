import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:dgte_degrees/features/landing/presentation/eyebrow.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/phone_mockup.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/features/landing/presentation/split_heading.dart';
import 'package:dgte_degrees/features/landing/presentation/store_badges.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// "The world is waiting": the closing call to install, on the brand colour, with the store
/// buttons and, on wide screens, a drawing of the app on a phone showing a real [photo].
class InstallSection extends StatelessWidget {
  const InstallSection({required this.agencyName, this.photo, super.key});

  final String agencyName;
  final Uri? photo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = LandingPalette.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final compact =
        MediaQuery.sizeOf(context).width < LandingLayout.compactWidth;
    final ring = scheme.onPrimary.withValues(alpha: 0.16);
    final pitch = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Eyebrow(l10n.landingInstallEyebrow, color: palette.wheat),
        const SizedBox(height: 24),
        SplitHeading(
          title: l10n.landingInstallTitle,
          accent: l10n.landingInstallAccent,
          style: compact ? text.displayMedium : text.displayLarge,
          color: scheme.onPrimary,
          accentColor: palette.wheat,
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(
            l10n.landingInstallBody(agencyName),
            style: text.titleMedium?.copyWith(
              color: scheme.onPrimary.withValues(alpha: 0.9),
              fontWeight: FontWeight.w400,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 36),
        StoreBadges(color: Colors.white, background: palette.ink),
      ],
    );
    return ClipRect(
      child: ColoredBox(
        color: scheme.primary,
        child: Stack(
          children: [
            // Two faint rings behind the content, echoing out slowly.
            Positioned(
              left: -260,
              bottom: -420,
              child: EchoRings(
                size: 760,
                color: ring,
                from: 0.3,
                period: const Duration(seconds: 10),
              ),
            ),
            LandingSection(
              color: Colors.transparent,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 900) {
                    return ScrollReveal(child: pitch);
                  }
                  return Row(
                    children: [
                      Expanded(child: ScrollReveal(child: pitch)),
                      const SizedBox(width: 48),
                      Expanded(
                        child: SizedBox(
                          height: 560,
                          child: Stack(
                            alignment: Alignment.center,
                            clipBehavior: Clip.none,
                            children: [
                              EchoRings(
                                size: 500,
                                color: ring,
                                from: 0.4,
                                period: const Duration(milliseconds: 7200),
                                offset: 0.5,
                              ),
                              ScrollReveal(
                                delay: const Duration(milliseconds: 120),
                                child: PhoneMockup(
                                  agencyName: agencyName,
                                  title: l10n.landingPhoneScreenTitle,
                                  button: l10n.landingPhoneScreenButton,
                                  photo: photo,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
