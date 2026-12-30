import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/data/app_download_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/badge_button.dart';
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
    final button = BadgeButton(
      icon: Icons.android,
      above: link == null ? l10n.landingAppComingSoon : l10n.landingAppDownload,
      name: l10n.landingAndroid,
      color: color,
      background: background,
      onPressed: link == null ? null : () => launch(link),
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
