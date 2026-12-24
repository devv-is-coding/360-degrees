import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/features/catalog/data/destination.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_tile.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:dgte_degrees/shared/widgets/list_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The places the agency's tours go to, as photos in a row to swipe through. Picking one lists
/// its tours; picking the one [selected] again lists them all.
class Destinations extends StatelessWidget {
  const Destinations({
    required this.destinations,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<Destination> destinations;

  /// The name of the place picked; null for none.
  final String? selected;

  /// Gets the name of the place picked, or null for none.
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scale = MediaQuery.textScalerOf(context)
        .clamp(maxScaleFactor: LargeHeading.maxScale)
        .scale(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListHeading(l10n.exploreDestinations),
        SizedBox(
          height: 132 * scale,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: destinations.length,
            separatorBuilder: (context, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final place = destinations[index];
              final isSelected = place.name == selected;
              return AspectRatio(
                aspectRatio: 1.1,
                child: PhotoTile(
                  photo: ListingPhoto(
                    url: place.imageUrl,
                    placeholder: const ListingPlaceholder(
                      type: ListingType.tour,
                    ),
                  ),
                  title: place.name,
                  detail: Text(
                    l10n.exploreTripCount(place.trips),
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: onPhoto),
                  ),
                  selected: isSelected,
                  onTap: () => onSelected(isSelected ? null : place.name),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
