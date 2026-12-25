import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:material_ui/material_ui.dart';

/// A listing's photo filling its box, decoded at the size shown. Without a photo, or when it
/// fails to load, the [placeholder] takes its place: by default the colour of the listing's
/// [type], or a quiet tinted box when that is not given. A type without pictures
/// ([ListingType.hasPhotos]) never loads one. Screen readers hear the [description], or skip
/// the photo without one.
class ListingPhoto extends StatelessWidget {
  const ListingPhoto({
    required this.url,
    this.description,
    this.placeholder,
    this.type,
    super.key,
  });

  /// The picture at [url], decoded for a box [width] wide. The same for the same box, so one
  /// loaded ahead is the one shown.
  static ImageProvider<Object> image(
    Uri url, {
    required double width,
    required double pixelRatio,
  }) => ResizeImage(
    NetworkImage(url.toString()),
    width: (width * pixelRatio).round(),
  );

  final Uri? url;
  final String? description;
  final Widget? placeholder;
  final ListingType? type;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final type = this.type;
    final placeholder =
        this.placeholder ??
        (type == null ? null : ListingPlaceholder(type: type)) ??
        ColoredBox(
          color: scheme.surfaceContainerHighest,
          child: Center(
            child: Icon(
              Icons.landscape_outlined,
              color: scheme.onSurfaceVariant,
            ),
          ),
        );
    final url = this.url;
    if (url == null || type?.hasPhotos == false) return placeholder;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 600.0;
        return Image(
          image: image(
            url,
            width: width,
            pixelRatio: MediaQuery.devicePixelRatioOf(context),
          ),
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          semanticLabel: description,
          excludeFromSemantics: description == null,
          // Until the picture is ready, also before any of it has arrived.
          frameBuilder: (context, child, frame, wasLoaded) =>
              wasLoaded || frame != null ? child : placeholder,
          errorBuilder: (context, error, stackTrace) => placeholder,
        );
      },
    );
  }
}
