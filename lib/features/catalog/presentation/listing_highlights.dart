import 'package:dgte_degrees/features/catalog/data/listing_profile.dart';
import 'package:dgte_degrees/features/catalog/presentation/icon_line.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The list a listing's type brings: what a tour includes, a hotel's amenities, a visa's
/// requirements. Nothing when it is empty.
class ListingHighlights extends StatelessWidget {
  const ListingHighlights({required this.profile, super.key});

  final ListingProfile? profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (title, icon, items) = switch (profile) {
      TourProfile(:final inclusions) => (
        l10n.listingInclusions,
        Icons.check,
        inclusions,
      ),
      HotelProfile(:final amenities) => (
        l10n.listingAmenities,
        Icons.check,
        amenities,
      ),
      VisaProfile(:final requirements) => (
        l10n.listingRequirements,
        Icons.description_outlined,
        requirements,
      ),
      null => ('', Icons.check, const <String>[]),
    };
    if (items.isEmpty) return const SizedBox.shrink();
    return ListingSection(
      title: title,
      child: Column(
        children: [for (final item in items) IconLine(icon: icon, text: item)],
      ),
    );
  }
}
