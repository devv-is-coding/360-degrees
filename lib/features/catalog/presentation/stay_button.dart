import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/features/catalog/presentation/picked_stay.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Opens a calendar to pick the nights for the listing [slug], and shows the [stay] picked, or
/// [label] before that.
class StayButton extends ConsumerWidget {
  const StayButton({
    required this.slug,
    required this.stay,
    required this.label,
    super.key,
  });

  final String slug;
  final Stay? stay;
  final String label;

  Future<void> _pick(BuildContext context, WidgetRef ref) async {
    // No more nights than the API checks at once.
    const most = CatalogRepository.maxAvailabilityNights;
    final picked = ref.read(pickedStayProvider(slug).notifier);
    final today = ref.read(todayProvider);
    final first = localDay(today);
    final stay = this.stay;
    final range = await showDateRangePicker(
      context: context,
      currentDate: first,
      firstDate: first,
      lastDate: localDay(today.addDays(730)),
      initialDateRange: stay == null
          ? null
          : DateTimeRange(start: localDay(stay.from), end: localDay(stay.to)),
      selectableDayPredicate: (day, start, end) {
        if (start == null || end != null) return true;
        return !CalendarDate.fromDateTime(day)
            .isAfter(CalendarDate.fromDateTime(start).addDays(most));
      },
    );
    if (range == null || !context.mounted) return;
    final nights = Stay.picked(
      CalendarDate.fromDateTime(range.start),
      CalendarDate.fromDateTime(range.end),
    );
    // Typed dates are not held to the limit above.
    if (nights.nights > most) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).listingTooManyNights(most),
          ),
        ),
      );
      return;
    }
    picked.pick(nights);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stay = this.stay;
    final scheme = Theme.of(context).colorScheme;
    void pick() => _pick(context, ref);
    if (stay == null) {
      return OutlinedButton.icon(
        onPressed: pick,
        icon: const Icon(Icons.calendar_today_outlined),
        label: Text(label),
      );
    }
    return Semantics(
      button: true,
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(appCardRadius),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: pick,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: StayDates(
              stay: stay,
              color: scheme.onSurface,
              quiet: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
