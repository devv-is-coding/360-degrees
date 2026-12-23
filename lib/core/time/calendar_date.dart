import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

/// A day on the calendar, as the API sends it (`YYYY-MM-DD`): a departure, an availability
/// night, a stay's start. It has no time and no time zone, so it never shifts: a phone at
/// UTC−10 and one at UTC+14 show and send the same day. Never convert one through a
/// `DateTime` in local time.
@immutable
class CalendarDate implements Comparable<CalendarDate> {
  const CalendarDate._(this.year, this.month, this.day);

  /// Reads `YYYY-MM-DD`. Throws [FormatException] for any other text or a day that does not
  /// exist.
  factory CalendarDate.parse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) throw FormatException('Not a YYYY-MM-DD date', text);
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final check = DateTime.utc(year, month, day);
    if (check.year != year || check.month != month || check.day != day) {
      throw FormatException('No such day', text);
    }
    return CalendarDate._(year, month, day);
  }

  /// The day [dateTime] shows on its own clock (its own fields, whatever its zone).
  factory CalendarDate.fromDateTime(DateTime dateTime) =>
      CalendarDate._(dateTime.year, dateTime.month, dateTime.day);

  final int year;
  final int month;
  final int day;

  static final RegExp _pattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// [days] later (or earlier when negative), counted in whole days.
  CalendarDate addDays(int days) =>
      CalendarDate.fromDateTime(DateTime.utc(year, month, day + days));

  /// How many days until [other]: 1 the day before it, negative once it has passed.
  int daysUntil(CalendarDate other) => DateTime.utc(
    other.year,
    other.month,
    other.day,
  ).difference(DateTime.utc(year, month, day)).inDays;

  bool isBefore(CalendarDate other) => compareTo(other) < 0;

  bool isAfter(CalendarDate other) => compareTo(other) > 0;

  /// The API's text, `YYYY-MM-DD`.
  String toJson() =>
      '${year.toString().padLeft(4, '0')}-'
      '${month.toString().padLeft(2, '0')}-'
      '${day.toString().padLeft(2, '0')}';

  @override
  int compareTo(CalendarDate other) =>
      (year - other.year) * 10000 +
      (month - other.month) * 100 +
      (day - other.day);

  @override
  bool operator ==(Object other) =>
      other is CalendarDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toJson();
}

/// Reads and writes a [CalendarDate] field in a model.
class CalendarDateConverter implements JsonConverter<CalendarDate, String> {
  const CalendarDateConverter();

  @override
  CalendarDate fromJson(String json) => CalendarDate.parse(json);

  @override
  String toJson(CalendarDate object) => object.toJson();
}
