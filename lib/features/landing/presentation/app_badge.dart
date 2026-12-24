import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/data/app_download_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The button that gets the Android app, drawn in [color] on [background] (on the section itself,
/// outlined, when null).
///
/// Until the app is published it says "Coming soon on", has a faded border, and explains on tap
/// that the app is not out yet.
class AppBadge extends ConsumerWidget {
  const AppBadge({required this.color, this.background, super.key});

  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final link = ref.watch(appDownloadProvider);
    final launch = ref.watch(linkLauncherProvider);
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final background = this.background;
    final rest =
        background ?? (link == null ? color.withValues(alpha: 0.45) : color);
    // An app that isn't out yet only brightens its border; a link lifts, as it can be followed.
    final lit = link == null ? color.withValues(alpha: 0.7) : color;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.android, size: 26, color: color),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                link == null
                    ? l10n.landingAppComingSoon
                    : l10n.landingAppDownload,
                style: text.labelMedium?.copyWith(color: color),
              ),
              Text(
                l10n.landingAndroid,
                style: text.titleMedium?.copyWith(color: color),
              ),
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
      message: l10n.landingAppNotOutYet,
      triggerMode: TooltipTriggerMode.tap,
      showDuration: const Duration(seconds: 4),
      excludeFromSemantics: true,
      child: Semantics(
        label: l10n.landingAppComingSoonLabel,
        excludeSemantics: true,
        child: button,
      ),
    );
  }
}
