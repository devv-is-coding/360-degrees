import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/app_update/data/newer_release_provider.dart';
import 'package:dgte_degrees/features/app_update/presentation/update_put_off.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Says that a new version of the app is out and leads to its page; nothing otherwise. No store
/// updates this app, so it has to say so itself.
class UpdateNotice extends ConsumerWidget {
  const UpdateNotice({super.key});

  Future<void> _download(BuildContext context, WidgetRef ref, Uri page) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).updateFailed;
    var opened = false;
    try {
      opened = await ref.read(linkLauncherProvider)(page);
    } on Exception {
      // Said below.
    }
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final release = ref.watch(newerReleaseProvider).value;
    if (release == null || ref.watch(updatePutOffProvider)) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        color: scheme.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.updateReady(release.version),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSecondaryContainer),
              ),
              const SizedBox(height: 4),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: ref.read(updatePutOffProvider.notifier).putOff,
                    style: TextButton.styleFrom(
                      foregroundColor: scheme.onSecondaryContainer,
                    ),
                    child: Text(l10n.updateLater),
                  ),
                  FilledButton(
                    onPressed: () => _download(context, ref, release.url),
                    child: Text(l10n.updateDownload),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
