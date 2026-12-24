import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_group.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_standing.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_text.dart';
import 'package:dgte_degrees/features/bookings/presentation/check_in_buttons.dart';
import 'package:dgte_degrees/features/bookings/presentation/review_button.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/detail_line.dart';
import 'package:dgte_degrees/shared/widgets/photo_badge.dart';
import 'package:dgte_degrees/shared/widgets/photo_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A [booking] in the list: what, when and for whom, where it stands, and what it comes to.
/// While it is still to come it also counts the days, and leads to paying what is left and to
/// checking in; once it is over, to reviewing it.
class BookingCard extends ConsumerWidget {
  const BookingCard({required this.booking, required this.onTap, super.key});

  final Booking booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final locale = Localizations.localeOf(context).toString();
    final today = ref.watch(todayProvider);
    final isUpcoming = BookingGroup.of(booking, today) == BookingGroup.upcoming;
    final lines = booking.lines;
    final stay = lines
        .where((line) => bookingLineDates(line, locale) != null)
        .firstOrNull;
    final guests = lines.length == 1
        ? bookingLineGuests(lines.single, l10n)
        : null;
    final canReview = !isUpcoming && ReviewButton.isNeeded(ref, booking);
    // From the day before: some leave for the first stop at night.
    final canCheckIn =
        booking.startsBy(today.addDays(1)) &&
        CheckInButtons.isNeeded(ref, booking);
    final daysLeft = _daysLeft(lines, today.daysUntil);
    final total = Text(
      booking.total.formatted,
      style: text.titleLarge?.copyWith(color: theme.colorScheme.primary),
    );
    return PhotoCard(
      onTap: onTap,
      photo: ListingPhoto(
        url: lines.map((line) => line.imageUrl).nonNulls.firstOrNull,
        placeholder: ListingPlaceholder(
          type: lines.firstOrNull?.type ?? _noType,
        ),
      ),
      badge: isUpcoming && daysLeft != null
          ? PhotoBadge(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.event_outlined,
                    size: 14,
                    color: onPhoto,
                    applyTextScaling: true,
                  ),
                  const SizedBox(width: 4),
                  Flexible(child: Text(l10n.bookingStartsIn(daysLeft))),
                ],
              ),
            )
          : null,
      footer: isUpcoming || canReview
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    total,
                    if (canReview)
                      ReviewButton(booking: booking)
                    else if (booking.canPay)
                      FilledButton(
                        onPressed: onTap,
                        child: Text(l10n.bookingViewAndPay),
                      )
                    else
                      OutlinedButton(
                        onPressed: onTap,
                        child: Text(l10n.bookingView),
                      ),
                  ],
                ),
                if (canCheckIn) ...[
                  const SizedBox(height: 12),
                  CheckInButtons(booking: booking),
                ],
              ],
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  bookingTitle(booking, l10n),
                  style: text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (stay == null)
            DetailLine(
              icon: Icons.receipt_long_outlined,
              text: l10n.bookingMadeOn(formatDay(booking.createdAt, locale)),
            )
          else
            DetailLine(
              icon: Icons.calendar_today_outlined,
              text: switch ((bookingLineDates(stay, locale)!, stay.nights)) {
                (final dates, final nights?) => l10n.listingStay(dates, nights),
                (final dates, null) => dates,
              },
            ),
          if (guests != null) ...[
            const SizedBox(height: 4),
            DetailLine(icon: Icons.group_outlined, text: guests),
          ],
          const SizedBox(height: 10),
          BookingStanding(booking: booking),
          if (!isUpcoming && !canReview) ...[const SizedBox(height: 10), total],
        ],
      ),
    );
  }

  static const _noType = ListingType.unknown;

  /// The days until the first of them starts; null without one, or once it has.
  static int? _daysLeft(
    List<BookingLine> lines,
    int Function(CalendarDate day) until,
  ) {
    final days = [
      for (final line in lines)
        if (line.startsOn case final day?) until(day),
    ]..sort();
    final first = days.firstOrNull;
    return first == null || first < 0 ? null : first;
  }
}
