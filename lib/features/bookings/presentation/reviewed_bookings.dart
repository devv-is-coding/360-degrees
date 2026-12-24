import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reviewed_bookings.g.dart';

/// The references of the bookings the customer has reviewed since they opened the app. The API
/// does not say it of a booking yet (`frontend_needs.md`), so only these are known not to need
/// asking again.
@Riverpod(keepAlive: true)
class ReviewedBookings extends _$ReviewedBookings {
  @override
  Set<String> build() {
    ref.watch(sessionControllerProvider);
    return const {};
  }

  void add(String reference) => state = {...state, reference};
}
