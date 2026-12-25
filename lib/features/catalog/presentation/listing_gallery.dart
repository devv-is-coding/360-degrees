import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_dots.dart';
import 'package:material_ui/material_ui.dart';

/// A listing's [photos], one at a time, swiped through, with a dot for each when there are several.
/// Without any it shows the [fallback] photo, or the colour of its [type] when that is null too
/// or the type has no pictures. Fills the box it is given.
class ListingGallery extends StatefulWidget {
  const ListingGallery({
    required this.photos,
    required this.fallback,
    required this.type,
    super.key,
  });

  final List<ListingMedia> photos;
  final Uri? fallback;

  /// Chooses the colour shown without a photo, and whether there are photos at all.
  final ListingType type;

  @override
  State<ListingGallery> createState() => _ListingGalleryState();
}

class _ListingGalleryState extends State<ListingGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    return photos.isEmpty || !widget.type.hasPhotos
        ? ListingPhoto(url: widget.fallback, type: widget.type)
        : Stack(
            children: [
              PageView.builder(
                itemCount: photos.length,
                onPageChanged: (index) => setState(() => _index = index),
                itemBuilder: (context, index) => ListingPhoto(
                  url: photos[index].url,
                  description: photos[index].description,
                  type: widget.type,
                ),
              ),
              if (photos.length > 1)
                PositionedDirectional(
                  start: 0,
                  end: 0,
                  bottom: 28,
                  child: Center(
                    child: PhotoDots(index: _index, count: photos.length),
                  ),
                ),
            ],
          );
  }
}
