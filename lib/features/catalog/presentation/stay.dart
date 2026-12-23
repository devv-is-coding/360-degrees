import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:flutter/foundation.dart';

/// The nights a customer wants: from the day they arrive to the day they leave.
@immutable
class Stay {
  const Stay(this.from, this.to);

  /// The days picked on a calendar. The same day twice means the one night that starts on it.
  factory Stay.picked(CalendarDate from, CalendarDate to) =>
      Stay(from, to == from ? from.addDays(1) : to);

  final CalendarDate from;
  final CalendarDate to;

  int get nights => from.daysUntil(to);

  @override
  bool operator ==(Object other) =>
      other is Stay && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);

  @override
  String toString() => 'Stay($from – $to)';
}
