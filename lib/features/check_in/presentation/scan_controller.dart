import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/bookings/presentation/booking_provider.dart';
import 'package:dgte_degrees/features/check_in/data/check_in_repository_provider.dart';
import 'package:dgte_degrees/features/check_in/presentation/scan_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_controller.g.dart';

/// Checks in on the booking [reference] at the stop whose code the camera sees.
@riverpod
class ScanController extends _$ScanController {
  @override
  ScanState build(SignedIn session, String reference) => const ScanLooking();

  /// The camera saw [code]. It sees the same one many times a second: only the first counts.
  Future<void> found(String code) async {
    if (state is ScanLooking) await _send(code);
  }

  /// Sends the code scanned before once more.
  Future<void> sendAgain() async {
    if (state case ScanFailed(:final code)) await _send(code);
  }

  /// Back to the camera, for another code.
  void scanAgain() => state = const ScanLooking();

  Future<void> _send(String code) async {
    state = const ScanSending();
    // Leaving the screen does not take back what was sent: its answer still counts.
    final untilAnswered = ref.keepAlive();
    ScanState result;
    try {
      result = ScanCheckedIn(
        await ref
            .read(checkInRepositoryProvider)
            .checkIn(booking: reference, code: code),
      );
    } on ApiFailure catch (failure) {
      result = ScanFailed(failure, code: code);
    }
    if (!ref.mounted) return;
    state = result;
    // The agency also refuses someone who is checked in already, e.g. when the answer to the
    // first try was lost.
    if (result case ScanCheckedIn() || ScanFailed(failure: ApiValidation())) {
      ref.invalidate(bookingProvider(session, reference));
    }
    untilAnswered.close();
  }
}
