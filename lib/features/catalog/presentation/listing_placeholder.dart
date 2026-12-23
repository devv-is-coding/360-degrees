import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/trip_colors.dart';
import 'package:material_ui/material_ui.dart';

/// What takes a photo's place when a listing of [type] has none, or while it loads: a plain
/// colour from the logo, never a picture of somewhere else.
class ListingPlaceholder extends StatelessWidget {
  const ListingPlaceholder({required this.type, super.key});

  final ListingType type;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: tripColors(AppPalette.of(context), type),
        ),
      ),
      child: Center(child: Icon(tripIcon(type), size: 40, color: onPhoto)),
    );
  }
}
