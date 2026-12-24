import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_text.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_label.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/trip_colors.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a [booking]'s page: what it is, its number and its days, on the same navy as the
/// top of Explore.
class BookingBanner extends StatelessWidget {
  const BookingBanner({required this.booking, super.key});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final type = booking.lines.firstOrNull?.type ?? ListingType.unknown;
    const navy = AppPalette.dark;
    final small = text.bodyMedium?.copyWith(color: onPhoto);
    final stay = bookingStay(booking);
    final dates = bookingDates(booking, locale);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(appCardRadius),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [navy.highest, navy.paper],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(tripIcon(type), color: navy.mustard, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    listingTypeLabel(l10n, type),
                    style: text.labelLarge?.copyWith(color: navy.mustard),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Semantics(
              header: true,
              child: LargeHeading(
                child: Text(
                  bookingTitle(booking, l10n),
                  style: text.headlineMedium?.copyWith(color: onPhoto),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.bookingNumber(booking.reference), style: small),
            Text(
              l10n.bookingMadeOn(formatDay(booking.createdAt, locale)),
              style: small,
            ),
            if (stay != null) ...[
              const SizedBox(height: 20),
              StayDates(stay: stay, color: onPhoto, quiet: onPhoto),
            ] else if (dates != null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.event_outlined, color: onPhoto, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      dates,
                      style: text.titleMedium?.copyWith(color: onPhoto),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
