import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'booking_attempts.g.dart';

/// The bookings the customer sent without learning whether they went through, by what was sent.
/// Sending the same again uses the same key, also after leaving the form, so it is never booked
/// twice. Starts empty for each customer.
@Riverpod(keepAlive: true)
class BookingAttempts extends _$BookingAttempts {
  /// Past this, the same trip again is meant as another booking.
  static const Duration _lifetime = Duration(hours: 1);

  @override
  Map<String, (IdempotencyKey, DateTime)> build() {
    ref.watch(sessionControllerProvider.select(tokenOf));
    return const {};
  }

  /// The key to send [lines] with: the one of the attempt still open, or a new one.
  IdempotencyKey open(String lines) {
    final now = ref.read(clockProvider)();
    final recent = {
      for (final MapEntry(key: sent, value: attempt) in state.entries)
        if (now.difference(attempt.$2) < _lifetime) sent: attempt,
    };
    final attempt = recent[lines] ?? (IdempotencyKey.newAttempt(), now);
    state = {...recent, lines: attempt};
    return attempt.$1;
  }

  /// Whether [lines] were booked is known now.
  void settle(String lines) => state = {...state}..remove(lines);

  /// One of the customer's bookings was called off: booking the same again must not give that
  /// one back.
  void forgetAll() => state = const {};

  /// Whether the booking may have been made although [failure] came back.
  static bool isUnsure(Object? failure) => switch (failure) {
    null => false,
    ApiNetworkFailure() || ApiUnexpected() || ApiUnavailable() => true,
    ApiFailure() => false,
    _ => true,
  };
}
