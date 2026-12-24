import 'dart:math' as math;

import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment_status.dart';
import 'package:dgte_degrees/features/bookings/data/booking_refund.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/data/fulfilment_status.dart';
import 'package:dgte_degrees/features/bookings/data/refund_status.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

/// One of the customer's bookings (docs/API.md, *Bookings*). What can be done with it is worked
/// out here so the screens offer only that; the API has the last word.
@freezed
abstract class Booking with _$Booking {
  const factory Booking({
    required String reference,
    @JsonKey(unknownEnumValue: BookingStatus.unknown)
    required BookingStatus status,
    @JsonKey(unknownEnumValue: BookingPaymentStatus.unknown)
    required BookingPaymentStatus paymentStatus,
    @JsonKey(unknownEnumValue: FulfilmentStatus.unknown)
    required FulfilmentStatus fulfilmentStatus,
    @Default(false) bool reviewed,
    required String? rejectionReason,
    required Money total,
    required Money amountPaid,
    required Money amountRefunded,
    required Money balance,
    @UtcDateTimeConverter() required DateTime? expiresAt,
    @UtcDateTimeConverter() required DateTime createdAt,
    required List<BookingLine> lines,
    @Default(<BookingRefund>[]) List<BookingRefund> refunds,
  }) = _Booking;

  const Booking._();

  factory Booking.fromJson(Map<String, Object?> json) =>
      _$BookingFromJson(json);

  /// Whether the agency is still going ahead with it, or may.
  bool get isOpen =>
      status == BookingStatus.pending || status == BookingStatus.approved;

  /// Whether it is lost at [expiresAt] unless it is paid or approved first.
  bool get isHeld =>
      status == BookingStatus.pending &&
      paymentStatus == BookingPaymentStatus.unpaid &&
      expiresAt != null;

  bool get canPay => isOpen && balance.amountMinor > 0;

  bool get canCancel =>
      isOpen && fulfilmentStatus == FulfilmentStatus.notStarted;

  bool get _isBeforeItsEnd =>
      status == BookingStatus.approved &&
      (fulfilmentStatus == FulfilmentStatus.notStarted ||
          fulfilmentStatus == FulfilmentStatus.checkedIn);

  bool _has(ListingType type) => lines.any((line) => line.type == type);

  /// Whether the customer can check in at a tour's stops, one after another.
  bool get canScanStops => _isBeforeItsEnd && _has(ListingType.tour);

  /// Whether a hotel's staff can scan the booking's own code. Once checked in, only when that
  /// may have been to a tour booked with the stay.
  bool get canShowCode =>
      _isBeforeItsEnd &&
      _has(ListingType.hotel) &&
      (fulfilmentStatus == FulfilmentStatus.notStarted ||
          _has(ListingType.tour));

  /// Whether any of it has started by [day].
  bool startsBy(CalendarDate day) =>
      lines.any((line) => !(line.startsOn?.isAfter(day) ?? true));

  /// What can still be asked back: paid, less what went back or is on its way.
  Money get refundable {
    final spokenFor = refunds
        .where(
          (refund) => switch (refund.status) {
            RefundStatus.approved ||
            RefundStatus.failed ||
            RefundStatus.unknown => true,
            RefundStatus.requested ||
            RefundStatus.rejected ||
            RefundStatus.processed => false,
          },
        )
        .fold(0, (sum, refund) => sum + refund.amount.amountMinor);
    return Money.ofMinor(
      math.max(
        0,
        amountPaid.amountMinor - amountRefunded.amountMinor - spokenFor,
      ),
      amountPaid.currency,
    );
  }

  /// The listings to choose from when reviewing, slug to name: only a booking for several asks
  /// which one, and one no longer on sale cannot be named.
  Map<String, String> get reviewChoices => _isForOneListing
      ? const {}
      : {for (final line in lines) ?line.listingSlug: line.listingName};

  bool get _isForOneListing =>
      {for (final line in lines) line.listingName}.length == 1;

  /// Whether it can be reviewed: once, paid in full, and when it was called off only if money
  /// went back.
  bool get canReview {
    final isCalledOff = switch (status) {
      BookingStatus.cancelled ||
      BookingStatus.rejected ||
      BookingStatus.expired => true,
      BookingStatus.pending ||
      BookingStatus.approved ||
      BookingStatus.unknown => false,
    };
    return !reviewed &&
        amountPaid.amountMinor > 0 &&
        balance.amountMinor == 0 &&
        (!isCalledOff || amountRefunded.amountMinor > 0) &&
        (_isForOneListing || reviewChoices.isNotEmpty);
  }

  /// Whether money can be asked back: only once it is paid in full, and one request at a time.
  /// Being cancelled does not matter.
  bool get canAskRefund =>
      balance.amountMinor == 0 &&
      refundable.amountMinor > 0 &&
      refunds.every((refund) => refund.status != RefundStatus.requested);
}
