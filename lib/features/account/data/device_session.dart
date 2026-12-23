import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_session.freezed.dart';
part 'device_session.g.dart';

/// A device the customer is signed in on (docs/API.md, `GET auth/sessions`). [current] marks
/// this one.
@freezed
abstract class DeviceSession with _$DeviceSession {
  const factory DeviceSession({
    required int id,
    required String device,
    @UtcDateTimeConverter() required DateTime? lastUsedAt,
    @UtcDateTimeConverter() required DateTime? createdAt,
    required bool current,
  }) = _DeviceSession;

  factory DeviceSession.fromJson(Map<String, Object?> json) =>
      _$DeviceSessionFromJson(json);
}
