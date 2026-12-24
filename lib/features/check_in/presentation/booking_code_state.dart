import 'package:dgte_degrees/features/check_in/data/booking_code.dart';
import 'package:flutter/foundation.dart';

/// The [code] to show now, or why there is none ([failure]); neither while it is on its way.
@immutable
class BookingCodeState {
  const BookingCodeState({this.code, this.failure});

  final BookingCode? code;
  final Object? failure;
}
