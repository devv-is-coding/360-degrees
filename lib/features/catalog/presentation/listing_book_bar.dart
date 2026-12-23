import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/bottom_action_bar.dart';
import 'package:dgte_degrees/shared/widgets/write_action_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The Book button under a [listing]'s page; nothing when it cannot be booked in
/// the app.
class ListingBookBar extends ConsumerWidget {
  const ListingBookBar({required this.listing, super.key});

  final Listing listing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookable =
        ref.watch(hasFeatureProvider(Feature.bookings)) &&
        listing.options.any(
          (option) => option.availability != OptionAvailability.unknown,
        ) &&
        !ListingStock.watch(ref, listing).hasLeft;
    if (!bookable) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return BottomActionBar(
      action: WriteActionGate(
        onPressed: () => context.go(AppRoute.bookPath(listing.summary.slug)),
        builder: (context, onPressed) =>
            FilledButton(onPressed: onPressed, child: Text(l10n.bookAction)),
      ),
    );
  }
}
