import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:intl/intl.dart';

/// A tour's dates for a listing card, e.g. `1–12 Dec 2026` or `26 Feb – 3 Mar 2027`.
///
/// Formats each [CalendarDate] through a UTC `DateTime` of the same fields, so the day shown
/// never moves with the viewer's time zone.
String formatTripDates(CalendarDate start, CalendarDate? end, String locale) {
  final full = DateFormat('d MMM y', locale);
  final from = _utc(start);
  if (end == null || end == start) return full.format(from);

  final to = _utc(end);
  if (start.year != end.year) {
    return '${full.format(from)} – ${full.format(to)}';
  }
  if (start.month != end.month) {
    return '${DateFormat('d MMM', locale).format(from)} – ${full.format(to)}';
  }
  return '${DateFormat('d', locale).format(from)}–${full.format(to)}';
}

/// A hotel's clock time from the API (`14:00:00`) as the customer reads it, e.g. `2:00 PM`;
/// null when it is not a time.
String? formatClockTime(String? time, String locale) {
  final match = RegExp(r'^(\d{1,2}):(\d{2})').firstMatch(time ?? '');
  if (match == null) return null;
  final hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2)!);
  if (hour > 23 || minute > 59) return null;
  return DateFormat(
    'h:mm a',
    locale,
  ).format(DateTime.utc(2000, 1, 1, hour, minute));
}

/// [date] as Flutter's date pickers take it: midnight on this device's clock. Turn what they
/// return back with [CalendarDate.fromDateTime], which reads the same fields.
DateTime localDay(CalendarDate date) =>
    DateTime(date.year, date.month, date.day);

DateTime _utc(CalendarDate date) =>
    DateTime.utc(date.year, date.month, date.day);
