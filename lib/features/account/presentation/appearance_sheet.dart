import 'package:dgte_degrees/core/appearance/theme_mode_controller.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showAppearanceSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const AppearanceSheet(),
    );

String appearanceLabel(ThemeMode mode, AppLocalizations l10n) => switch (mode) {
  ThemeMode.system => l10n.appearanceSystem,
  ThemeMode.light => l10n.appearanceLight,
  ThemeMode.dark => l10n.appearanceDark,
};

/// Picks light, dark, or the phone's own mode. A pick shows at once and closes the sheet.
class AppearanceSheet extends ConsumerWidget {
  const AppearanceSheet({super.key});

  static const Map<ThemeMode, IconData> _icons = {
    ThemeMode.system: Icons.phone_android,
    ThemeMode.light: Icons.light_mode_outlined,
    ThemeMode.dark: Icons.dark_mode_outlined,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: RadioGroup<ThemeMode>(
          groupValue: ref.watch(themeModeControllerProvider),
          onChanged: (mode) {
            if (mode == null) return;
            ref.read(themeModeControllerProvider.notifier).choose(mode);
            Navigator.of(context).pop();
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: Text(
                  l10n.appearance,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              for (final MapEntry(key: mode, value: icon) in _icons.entries)
                RadioListTile<ThemeMode>(
                  value: mode,
                  secondary: Icon(icon),
                  controlAffinity: ListTileControlAffinity.trailing,
                  title: Text(appearanceLabel(mode, l10n)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
