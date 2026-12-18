import 'dart:async';

import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A listing's videos and documents, each opened outside the app.
class ListingFiles extends ConsumerWidget {
  const ListingFiles({required this.files, super.key});

  final List<ListingMedia> files;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    Future<void> open(Uri url) async {
      final messenger = ScaffoldMessenger.of(context);
      var opened = false;
      // Only web addresses: anything else could start something other than a file.
      if (url.isScheme('https') || url.isScheme('http')) {
        try {
          opened = await ref.read(linkLauncherProvider)(url);
        } on Exception {
          opened = false;
        }
      }
      if (!opened) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.listingLinkFailed)));
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          for (final file in files)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                file.type == MediaType.video
                    ? Icons.play_circle_outline
                    : Icons.description_outlined,
              ),
              title: Text(
                file.description ??
                    (file.type == MediaType.video
                        ? l10n.listingVideo
                        : l10n.listingDocument),
              ),
              trailing: const Icon(Icons.open_in_new),
              onTap: () => unawaited(open(file.url)),
            ),
        ],
      ),
    );
  }
}
