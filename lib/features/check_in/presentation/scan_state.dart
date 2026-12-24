import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/check_in/data/stop_check_in.dart';
import 'package:flutter/foundation.dart';

/// Where checking in at a stop stands. The cases are one sealed family, so they share this file.
@immutable
sealed class ScanState {
  const ScanState();
}

/// The camera looks for a code.
final class ScanLooking extends ScanState {
  const ScanLooking();
}

/// The code found is on its way to the agency.
final class ScanSending extends ScanState {
  const ScanSending();
}

/// It did not work, because of [failure]; [code] is what was scanned.
final class ScanFailed extends ScanState {
  const ScanFailed(this.failure, {required this.code});

  final ApiFailure failure;
  final String code;

  /// What to say, when the agency said it about the code or the booking.
  String? get reason => switch (failure) {
    ApiValidation(:final fieldErrors) =>
      (fieldErrors['qr'] ?? fieldErrors['booking'])?.firstOrNull,
    _ => null,
  };

  ScanWayOn get wayOn => switch (failure) {
    ApiValidation(:final fieldErrors) when fieldErrors.containsKey('qr') =>
      ScanWayOn.scanAgain,
    ApiNetworkFailure() ||
    ApiUnavailable() ||
    ApiRateLimited() ||
    ApiUnexpected() => ScanWayOn.sendAgain,
    ApiValidation() ||
    ApiRefusal() ||
    ApiUnauthenticated() ||
    ApiFeatureNotInPlan() ||
    ApiReadOnly() => ScanWayOn.none,
  };
}

/// What can help after a [ScanFailed].
enum ScanWayOn {
  /// Another code.
  scanAgain,

  /// The same code, a little later.
  sendAgain,

  /// Neither: the booking cannot be checked in.
  none,
}

/// The customer is checked in.
final class ScanCheckedIn extends ScanState {
  const ScanCheckedIn(this.checkIn);

  final StopCheckIn checkIn;
}
