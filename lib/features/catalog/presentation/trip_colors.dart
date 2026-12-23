import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:material_ui/material_ui.dart';

/// The logo's colours for each kind of trip: sunset for tours, sea for hotel stays, grove for
/// visa services.
List<Color> tripColors(AppPalette palette, ListingType type) => switch (type) {
  ListingType.tour => palette.sun,
  ListingType.hotel || ListingType.unknown => palette.sea,
  ListingType.visa => palette.grove,
};

/// The sign for each kind of trip.
IconData tripIcon(ListingType type) => switch (type) {
  ListingType.tour => Icons.landscape_outlined,
  ListingType.hotel => Icons.hotel_outlined,
  ListingType.visa => Icons.badge_outlined,
  ListingType.unknown => Icons.luggage_outlined,
};
