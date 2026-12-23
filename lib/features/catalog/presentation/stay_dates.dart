import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// The day a [stay] starts and the day it ends, in big numbers, with how many nights that is.
/// In [color], the small words in [quiet]. Screen readers hear it as one line.
class StayDates extends StatelessWidget {
  const StayDates({
    required this.stay,
    required this.color,
    required this.quiet,
    super.key,
  });

  final Stay stay;
  final Color color;
  final Color quiet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final from = _Day(
      label: l10n.stayArrive,
      date: stay.from,
      color: color,
      quiet: quiet,
    );
    final to = _Day(
      label: l10n.stayLeave,
      date: stay.to,
      color: color,
      quiet: quiet,
    );
    final nights = Text(
      l10n.stayNights(stay.nights),
      style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
    );
    // Large text has no room for them side by side.
    final isLarge = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    return Semantics(
      label: l10n.listingStay(
        formatTripDates(stay.from, stay.to, locale),
        stay.nights,
      ),
      excludeSemantics: true,
      child: isLarge
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                from,
                const SizedBox(height: 12),
                to,
                const SizedBox(height: 8),
                nights,
              ],
            )
          : Row(
              spacing: 12,
              children: [
                Expanded(child: from),
                Icon(Icons.arrow_forward, size: 20, color: quiet),
                Expanded(child: to),
                Flexible(child: nights),
              ],
            ),
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.label,
    required this.date,
    required this.color,
    required this.quiet,
  });

  final String label;
  final CalendarDate date;
  final Color color;
  final Color quiet;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final text = Theme.of(context).textTheme;
    final small = text.bodyMedium?.copyWith(color: quiet);
    // Fields only: the day never moves with the time zone.
    final day = DateTime.utc(date.year, date.month, date.day);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: small),
        LargeHeading(
          child: Text(
            DateFormat('d', locale).format(day),
            style: text.displaySmall?.copyWith(color: color),
          ),
        ),
        const SizedBox(height: 2),
        Text(DateFormat('EEE, MMM y', locale).format(day), style: small),
      ],
    );
  }
}
