import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/features/check_in/data/booking_code.dart';
import 'package:dgte_degrees/features/check_in/data/stop_check_in.dart';

/// Checking in at a tour's stops and at a hotel (docs/API.md, *Check-in*).
class CheckInRepository {
  CheckInRepository(this._api);

  final ApiClient _api;

  /// A fresh code of the booking [reference], for the hotel's staff to scan.
  Future<BookingCode> bookingCode(String reference) => _api.get(
    'bookings/${Uri.encodeComponent(reference)}/qr',
    decode: (data) => BookingCode.fromJson(data! as Map<String, Object?>),
  );

  /// Checks in on [booking] at the stop whose [code] was scanned.
  Future<StopCheckIn> checkIn({
    required String booking,
    required String code,
  }) => _api.post(
    'check-ins',
    body: {'booking': booking, 'code': code},
    decode: (data) => StopCheckIn.fromJson(data! as Map<String, Object?>),
  );
}
