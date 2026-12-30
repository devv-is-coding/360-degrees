import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/landing/data/app_download_provider.dart';
import 'package:dgte_degrees/features/landing/data/uptodown_page_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/app_badge.dart';
import 'package:dgte_degrees/features/landing/presentation/app_preview.dart';
import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:dgte_degrees/features/landing/presentation/eyebrow.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:dgte_degrees/features/landing/presentation/phone_mockup.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/features/landing/presentation/uptodown_badge.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/split_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// "The world is waiting": the closing call to install, on the brand colour, with the
/// download button (and how to install the file, once there is one) and, on wide screens, the app itself on a phone, showing real [tours].
class InstallSection extends ConsumerWidget {
  const InstallSection({
    required this.agencyName,
    required this.tours,
    super.key,
  });

  final String agencyName;
  final List<ListingSummary> tours;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final palette = AppPalette.of(context);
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
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AppBadge(color: Colors.white, background: palette.ink),
            if (ref.watch(uptodownPageProvider) case final page?)
              UptodownBadge(page: page, color: Colors.white),
          ],
        ),
        if (ref.watch(appDownloadProvider) != null) ...[
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Text(
              l10n.landingInstallHint,
              style: text.bodyMedium?.copyWith(
                color: scheme.onPrimary.withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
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
                                  screenSize: AppPreview.size,
                                  screen: AppPreview(tours: tours),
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
