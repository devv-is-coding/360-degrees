import 'package:dgte_degrees/features/bookings/presentation/booking_form.dart';
import 'package:dgte_degrees/features/catalog/data/listing.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Booking the listing [slug]: its form once it has loaded, or why there is nothing to book.
class BookScreen extends ConsumerWidget {
  const BookScreen({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final listing = ref.watch(listingProvider(slug));
    final loaded = listing.value;
    final refusal = loaded == null ? null : _refusal(ref, loaded, l10n);
    if (loaded != null && refusal == null) {
      return BookingForm(key: ValueKey(slug), listing: loaded);
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookAction)),
      body: AsyncValueView(
        value: listing,
        onRetry: () => ref.invalidate(listingProvider(slug)),
        data: (_) => MessageView(
          icon: Icons.event_busy_outlined,
          message: refusal ?? l10n.bookNothingToBook,
        ),
      ),
    );
  }

  String? _refusal(WidgetRef ref, Listing listing, AppLocalizations l10n) {
    if (ListingStock.watch(ref, listing).hasLeft) return l10n.listingTourLeft;
    final bookable = listing.options.any(
      (option) => option.availability != OptionAvailability.unknown,
    );
    return bookable ? null : l10n.bookNothingToBook;
  }
}
