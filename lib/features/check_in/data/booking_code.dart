import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_code.freezed.dart';
part 'booking_code.g.dart';

/// A booking's own QR [code], which staff scan to check the guest in (docs/API.md, *Check-in*).
/// It works once, until [expiresAt].
@freezed
abstract class BookingCode with _$BookingCode {
  const factory BookingCode({
    required String code,
    @UtcDateTimeConverter() required DateTime expiresAt,
  }) = _BookingCode;

  factory BookingCode.fromJson(Map<String, Object?> json) =>
      _$BookingCodeFromJson(json);
}
