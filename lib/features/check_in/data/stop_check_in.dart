import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stop_check_in.freezed.dart';
part 'stop_check_in.g.dart';

/// The customer checked in at a tour's [stop] (docs/API.md, *Check-in*). [checkedInAt] is the
/// time the guide's device gave.
@freezed
abstract class StopCheckIn with _$StopCheckIn {
  const factory StopCheckIn({
    required String stop,
    required String booking,
    @UtcDateTimeConverter() required DateTime checkedInAt,
  }) = _StopCheckIn;

  factory StopCheckIn.fromJson(Map<String, Object?> json) =>
      _$StopCheckInFromJson(json);
}
