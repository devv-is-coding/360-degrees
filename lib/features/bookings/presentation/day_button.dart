import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Opens a calendar to pick one [day], and shows the one picked.
class DayButton extends ConsumerWidget {
  const DayButton({required this.day, required this.onPicked, super.key});

  final CalendarDate? day;
  final ValueChanged<CalendarDate> onPicked;

  Future<void> _pick(BuildContext context, WidgetRef ref) async {
    final today = ref.read(todayProvider);
    final first = localDay(today);
    final day = this.day;
    final picked = await showDatePicker(
      context: context,
      currentDate: first,
      firstDate: first,
      lastDate: localDay(today.addDays(730)),
      // One picked yesterday can have passed by now.
      initialDate: day == null || day.isBefore(today) ? null : localDay(day),
    );
    if (picked != null && context.mounted) {
      onPicked(CalendarDate.fromDateTime(picked));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final day = this.day;
    final locale = Localizations.localeOf(context).toString();
    return OutlinedButton.icon(
      onPressed: () => _pick(context, ref),
      icon: const Icon(Icons.calendar_today_outlined),
      label: Text(
        day == null
            ? AppLocalizations.of(context).bookDay
            : formatTripDates(day, null, locale),
      ),
    );
  }
}
