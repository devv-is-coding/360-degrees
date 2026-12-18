import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/data/store_links_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The Google Play and App Store buttons, drawn in [color] on [background] (on the section
/// itself, outlined, when null).
///
/// A store without a link says "Coming soon on", has a faded border, and explains on tap
/// that the app is not out yet. These are the page's own
/// buttons, not the stores' badge artwork, which has its own rules and needs a real listing.
class StoreBadges extends ConsumerWidget {
  const StoreBadges({required this.color, this.background, super.key});

  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final links = ref.watch(storeLinksProvider);
    final launch = ref.watch(linkLauncherProvider);
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _StoreBadge(
          color: color,
          background: background,
          icon: Icons.play_arrow_outlined,
          store: l10n.landingGooglePlay,
          link: links.googlePlay,
          launch: launch,
        ),
        _StoreBadge(
          color: color,
          background: background,
          icon: Icons.phone_iphone,
          store: l10n.landingAppStore,
          link: links.appStore,
          launch: launch,
        ),
      ],
    );
  }
}

class _StoreBadge extends StatelessWidget {
  const _StoreBadge({
    required this.color,
    required this.background,
    required this.icon,
    required this.store,
    required this.link,
    required this.launch,
  });

  final Color color;
  final Color? background;
  final IconData icon;
  final String store;
  final Uri? link;
  final LinkLauncher launch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final link = this.link;
    final background = this.background;
    final rest =
        background ?? (link == null ? color.withValues(alpha: 0.45) : color);
    // A store that isn't out yet only brightens its border; a link lifts, as it can be followed.
    final lit = link == null ? color.withValues(alpha: 0.7) : color;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 26, color: color),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                link == null
                    ? l10n.landingStoreComingSoon
                    : l10n.landingStoreGetItOn,
                style: text.labelMedium?.copyWith(color: color),
              ),
              Text(store, style: text.titleMedium?.copyWith(color: color)),
            ],
          ),
        ),
      ],
    );
    final button = HoverMotion(
      builder: (context, value, motion) {
        final side = BorderSide(
          color: Color.lerp(rest, lit, value)!,
          width: background == null ? 1.5 : 1,
        );
        return Transform.translate(
          offset: Offset(0, link == null ? 0 : -3 * motion),
          child: OutlinedButton(
            onPressed: link == null ? null : () => launch(link),
            style: OutlinedButton.styleFrom(
              foregroundColor: color,
              disabledForegroundColor: color,
              backgroundColor: background,
              disabledBackgroundColor: background,
              minimumSize: const Size(48, 56),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 20, 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              animationDuration: Duration.zero,
            ).copyWith(side: WidgetStatePropertyAll(side)),
            child: content,
          ),
        );
      },
    );
    if (link != null) return button;
    // Not out yet: a tap or hover says so instead of doing nothing.
    return Tooltip(
      message: l10n.landingStoreNotOutYet(store),
      triggerMode: TooltipTriggerMode.tap,
      showDuration: const Duration(seconds: 4),
      excludeFromSemantics: true,
      child: Semantics(
        label: l10n.landingStoreComingSoonLabel(store),
        excludeSemantics: true,
        child: button,
      ),
    );
  }
}
