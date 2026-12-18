import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/landing/presentation/agency_logo.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_button_styles.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_section.dart';
import 'package:material_ui/material_ui.dart';

/// The top bar: the agency's logo and name, and a dark pill button down the page
/// ([actionLabel]): to the agency's contacts when there are any, otherwise to the install
/// section.
class LandingHeader extends StatelessWidget {
  const LandingHeader({
    required this.branding,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  /// The narrowest content width, at text scale 1, that fits the logo, the name and the button
  /// on one row.
  static const double _oneRowWidth = 300;

  final Branding branding;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final palette = LandingPalette.of(context);
    final text = Theme.of(context).textTheme;
    final compact =
        MediaQuery.sizeOf(context).width < LandingLayout.compactWidth;
    return LandingSection(
      color: Colors.transparent,
      top: 20,
      bottom: 20,
      // One row when it fits: the name takes what the button leaves, on two lines at most.
      // Very narrow screens or large text put the button under the name instead.
      child: LayoutBuilder(
        builder: (context, constraints) {
          final logo = AgencyLogo(branding: branding, size: compact ? 40 : 48);
          final gap = SizedBox(width: compact ? 10 : 12);
          final name = Text(
            branding.displayName,
            style: (compact ? text.titleMedium : text.titleLarge)?.copyWith(
              color: palette.ink,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          );
          final button = FilledButton(
            onPressed: onAction,
            style: landingPillStyle(
              context,
              minimumSize: const Size(48, 48),
              padding: EdgeInsets.symmetric(horizontal: compact ? 14 : 20),
            ),
            child: Text(actionLabel),
          );
          final oneRow =
              constraints.maxWidth >=
              MediaQuery.textScalerOf(context).scale(_oneRowWidth);
          if (oneRow) {
            return Row(
              children: [
                logo,
                gap,
                Expanded(child: name),
                const SizedBox(width: 12),
                button,
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  logo,
                  gap,
                  Expanded(child: name),
                ],
              ),
              const SizedBox(height: 12),
              button,
            ],
          );
        },
      ),
    );
  }
}
