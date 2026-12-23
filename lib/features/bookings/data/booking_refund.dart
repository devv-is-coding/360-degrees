import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:dgte_degrees/features/bookings/data/refund_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_refund.freezed.dart';
part 'booking_refund.g.dart';

/// Money asked back on a booking, and what the agency decided (docs/API.md, *Refunds*).
@freezed
abstract class BookingRefund with _$BookingRefund {
  const factory BookingRefund({
    required int id,
    @JsonKey(unknownEnumValue: RefundStatus.unknown)
    required RefundStatus status,
    required Money amount,
    required String? reason,
    required String? decisionReason,
    @UtcDateTimeConverter() required DateTime? requestedAt,
  }) = _BookingRefund;

  factory BookingRefund.fromJson(Map<String, Object?> json) =>
      _$BookingRefundFromJson(json);
}
