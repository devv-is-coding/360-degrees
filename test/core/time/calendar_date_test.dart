import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CalendarDate round-trips without time zone shift', () {
    // Dart cannot change the process time zone, so this pins the property instead: nothing
    // in CalendarDate reads the local zone. The same text comes back, and a date taken from a
    // local DateTime late at night or early in the morning keeps that DateTime's own day.
    final date = CalendarDate.parse('2027-03-10');

    expect(date.toJson(), '2027-03-10');
    expect((date.year, date.month, date.day), (2027, 3, 10));
    expect(
      CalendarDate.fromDateTime(DateTime(2027, 3, 10, 23, 59)).toJson(),
      '2027-03-10',
    );
    expect(
      CalendarDate.fromDateTime(DateTime(2027, 3, 10)).toJson(),
      '2027-03-10',
    );
    expect(
      CalendarDate.fromDateTime(DateTime.utc(2027, 3, 10, 23, 59)).toJson(),
      '2027-03-10',
    );
  });

  test('addDays counts whole days across DST changes, months and years', () {
    expect(CalendarDate.parse('2027-03-13').addDays(1).toJson(), '2027-03-14');
    expect(CalendarDate.parse('2027-03-14').addDays(1).toJson(), '2027-03-15');
    expect(CalendarDate.parse('2027-10-31').addDays(1).toJson(), '2027-11-01');
    expect(CalendarDate.parse('2027-12-31').addDays(1).toJson(), '2028-01-01');
    expect(CalendarDate.parse('2028-03-01').addDays(-1).toJson(), '2028-02-29');
    expect(CalendarDate.parse('2027-03-10').addDays(62).toJson(), '2027-05-11');
  });

  test('pads to YYYY-MM-DD', () {
    expect(CalendarDate.parse('2027-01-05').toJson(), '2027-01-05');
    expect(CalendarDate.parse('2027-01-05').toString(), '2027-01-05');
  });

  test('compares and equals by day', () {
    final a = CalendarDate.parse('2027-03-10');
    final b = CalendarDate.parse('2027-03-11');

    expect(a.compareTo(b), lessThan(0));
    expect(b.compareTo(a), greaterThan(0));
    expect(a, CalendarDate.parse('2027-03-10'));
    expect(a.hashCode, CalendarDate.parse('2027-03-10').hashCode);
    expect(a.isBefore(b), isTrue);
    expect(b.isAfter(a), isTrue);
  });

  test('rejects anything but a real YYYY-MM-DD date', () {
    for (final text in [
      '2027-02-30',
      '2027-13-01',
      '2027-3-10',
      '2027-03-10T00:00:00Z',
      ' 2027-03-10',
      '',
    ]) {
      expect(
        () => CalendarDate.parse(text),
        throwsFormatException,
        reason: text,
      );
    }
  });

  test('json converter reads and writes the API text', () {
    const converter = CalendarDateConverter();

    expect(converter.fromJson('2027-03-10'), CalendarDate.parse('2027-03-10'));
    expect(converter.toJson(CalendarDate.parse('2027-03-10')), '2027-03-10');
  });
}
