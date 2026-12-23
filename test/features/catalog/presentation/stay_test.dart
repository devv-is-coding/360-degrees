import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/presentation/stay.dart';
import 'package:flutter_test/flutter_test.dart';

Stay _stay(String from, String to) =>
    Stay(CalendarDate.parse(from), CalendarDate.parse(to));

void main() {
  test('counts its nights, over months and clock changes', () {
    expect(_stay('2027-01-10', '2027-01-12').nights, 2);
    expect(_stay('2027-02-27', '2027-03-02').nights, 3);
    expect(_stay('2027-03-13', '2027-03-15').nights, 2);
  });

  test('the same day twice is the one night that starts on it', () {
    final day = CalendarDate.parse('2027-01-10');
    expect(Stay.picked(day, day), _stay('2027-01-10', '2027-01-11'));
    expect(
      Stay.picked(day, CalendarDate.parse('2027-01-12')),
      _stay('2027-01-10', '2027-01-12'),
    );
  });
}
