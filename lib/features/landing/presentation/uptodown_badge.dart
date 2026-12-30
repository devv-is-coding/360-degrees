import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/badge_button.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The button to the app's [page] on Uptodown, outlined in [color]: second to the download.
class UptodownBadge extends ConsumerWidget {
  const UptodownBadge({required this.page, required this.color, super.key});

  final Uri page;
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final launch = ref.watch(linkLauncherProvider);
    final l10n = AppLocalizations.of(context);
    return BadgeButton(
      icon: Icons.file_download_outlined,
      above: l10n.landingAppAlsoOn,
      name: l10n.landingUptodown,
      color: color,
      onPressed: () => launch(page),
    );
  }
}
