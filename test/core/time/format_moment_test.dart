import 'package:dgte_degrees/core/time/format_moment.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  // Local times, so the test means the same in every time zone.
  final now = DateTime(2026, 12, 23, 20, 5);

  test('a moment of today needs only its time', () {
    expect(formatRecent(DateTime(2026, 12, 23, 0, 1), now, 'en'), '12:01 AM');
  });

  test('a moment of another day keeps its date', () {
    expect(
      formatRecent(DateTime(2026, 12, 22, 23, 59), now, 'en'),
      '22 Dec 2026, 11:59 PM',
    );
    expect(
      formatRecent(DateTime(2025, 12, 23, 20, 5), now, 'en'),
      '23 Dec 2025, 8:05 PM',
    );
  });
}
