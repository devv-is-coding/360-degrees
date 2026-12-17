import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parseUtc keeps the API timestamp in UTC', () {
    final time = parseUtc('2026-12-12T03:15:00+00:00');

    expect(time.isUtc, isTrue);
    expect(time, DateTime.utc(2026, 12, 12, 3, 15));
  });

  test('parseUtc normalizes another offset to UTC', () {
    expect(
      parseUtc('2026-12-12T11:15:00+08:00'),
      DateTime.utc(2026, 12, 12, 3, 15),
    );
  });

  test('parseUtc refuses a time without an offset', () {
    // Without an offset Dart would read it as local time and shift it.
    expect(() => parseUtc('2026-12-12T03:15:00'), throwsFormatException);
    expect(() => parseUtc('not a time'), throwsFormatException);
  });

  test('json converter reads the API text and writes UTC ISO 8601', () {
    const converter = UtcDateTimeConverter();

    expect(
      converter.fromJson('2026-12-12T03:15:00+00:00'),
      DateTime.utc(2026, 12, 12, 3, 15),
    );
    expect(
      converter.toJson(DateTime.utc(2026, 12, 12, 3, 15)),
      '2026-12-12T03:15:00.000Z',
    );
    expect(
      converter.toJson(DateTime.utc(2026, 12, 12, 3, 15).toLocal()),
      '2026-12-12T03:15:00.000Z',
    );
  });
}
