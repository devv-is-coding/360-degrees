import 'package:dgte_degrees/core/time/utc_time.dart';
import 'package:dgte_degrees/features/notifications/data/notification_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';
part 'app_notification.g.dart';

/// One piece of news in the customer's feed (docs/API.md, *Notifications*). Named so because
/// Flutter already has a `Notification`. [bookingReference] is set when it is about a booking.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required int id,
    @JsonKey(unknownEnumValue: NotificationType.unknown)
    required NotificationType type,
    required String title,
    required String message,
    required String? bookingReference,
    required bool read,
    @UtcDateTimeConverter() required DateTime createdAt,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, Object?> json) =>
      _$AppNotificationFromJson(json);
}
