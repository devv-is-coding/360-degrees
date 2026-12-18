import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  // The app loads date symbols through its localization delegates; a unit test loads them
  // itself.
  setUpAll(() => initializeDateFormatting('en'));

  CalendarDate d(String text) => CalendarDate.parse(text);

  test('same month shows the month once', () {
    expect(
      formatTripDates(d('2026-12-01'), d('2026-12-12'), 'en'),
      '1–12 Dec 2026',
    );
  });

  test('two months in one year show the year once', () {
    expect(
      formatTripDates(d('2027-02-26'), d('2027-03-03'), 'en'),
      '26 Feb – 3 Mar 2027',
    );
  });

  test('across a new year shows both years', () {
    expect(
      formatTripDates(d('2026-12-28'), d('2027-01-03'), 'en'),
      '28 Dec 2026 – 3 Jan 2027',
    );
  });

  test('no return date or a day trip shows one date', () {
    expect(formatTripDates(d('2027-03-10'), null, 'en'), '10 Mar 2027');
    expect(
      formatTripDates(d('2027-03-10'), d('2027-03-10'), 'en'),
      '10 Mar 2027',
    );
  });
}
