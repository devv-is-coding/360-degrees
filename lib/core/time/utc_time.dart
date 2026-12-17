import 'package:json_annotation/json_annotation.dart';

// An ISO 8601 time that ends in Z or an offset: without one Dart would read local time.
final RegExp _withOffset = RegExp(r'(Z|[+-]\d{2}:?\d{2})$');

/// Reads an API timestamp (docs/API.md, *Dates and times*: ISO 8601 with an offset) as a UTC
/// [DateTime]. Convert with `toLocal()` only to show it. Throws [FormatException] for text
/// without an offset or that is not a time.
DateTime parseUtc(String iso) {
  if (!_withOffset.hasMatch(iso)) {
    throw FormatException('Not an ISO 8601 time with an offset', iso);
  }
  return DateTime.parse(iso).toUtc();
}

/// Reads and writes a timestamp field in a model, always in UTC.
class UtcDateTimeConverter implements JsonConverter<DateTime, String> {
  const UtcDateTimeConverter();

  @override
  DateTime fromJson(String json) => parseUtc(json);

  @override
  String toJson(DateTime object) => object.toUtc().toIso8601String();
}
