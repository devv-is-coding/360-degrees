import 'package:dgte_degrees/core/appearance/theme_mode_controller.dart';
import 'package:dgte_degrees/features/account/presentation/appearance_sheet.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Whether the app is light or dark; opens the choice.
class AppearanceTile extends ConsumerWidget {
  const AppearanceTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.contrast),
      title: Text(l10n.appearance),
      subtitle: Text(
        appearanceLabel(ref.watch(themeModeControllerProvider), l10n),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showAppearanceSheet(context),
    );
  }
}
