import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// A listing's [photos], one at a time, swiped through, with a count when there are several.
/// Without any it shows the [fallback] photo, or a quiet box when that is null too.
class ListingGallery extends StatefulWidget {
  const ListingGallery({
    required this.photos,
    required this.fallback,
    super.key,
  });

  final List<ListingMedia> photos;
  final Uri? fallback;

  @override
  State<ListingGallery> createState() => _ListingGalleryState();
}

class _ListingGalleryState extends State<ListingGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    final theme = Theme.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: photos.isEmpty
            ? ListingPhoto(url: widget.fallback)
            : Stack(
                children: [
                  PageView.builder(
                    itemCount: photos.length,
                    onPageChanged: (index) => setState(() => _index = index),
                    itemBuilder: (context, index) => ListingPhoto(
                      url: photos[index].url,
                      description: photos[index].description,
                    ),
                  ),
                  if (photos.length > 1)
                    PositionedDirectional(
                      end: 12,
                      bottom: 12,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.inverseSurface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          child: Text(
                            AppLocalizations.of(context)
                                .listingPhotoCount(_index + 1, photos.length),
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: theme.colorScheme.onInverseSurface,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
