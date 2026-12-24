// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_AppNotification',
      json,
      ($checkedConvert) {
        final val = _AppNotification(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          type: $checkedConvert(
            'type',
            (v) => $enumDecode(
              _$NotificationTypeEnumMap,
              v,
              unknownValue: NotificationType.unknown,
            ),
          ),
          title: $checkedConvert('title', (v) => v as String),
          message: $checkedConvert('message', (v) => v as String),
          bookingReference: $checkedConvert(
            'booking_reference',
            (v) => v as String?,
          ),
          read: $checkedConvert('read', (v) => v as bool),
          createdAt: $checkedConvert(
            'created_at',
            (v) => const UtcDateTimeConverter().fromJson(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'bookingReference': 'booking_reference',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'title': instance.title,
      'message': instance.message,
      'booking_reference': instance.bookingReference,
      'read': instance.read,
      'created_at': const UtcDateTimeConverter().toJson(instance.createdAt),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.userRegistered: 'user_registered',
  NotificationType.profileUpdated: 'profile_updated',
  NotificationType.bookingCreated: 'booking_created',
  NotificationType.bookingApproved: 'booking_approved',
  NotificationType.bookingRejected: 'booking_rejected',
  NotificationType.bookingCancelled: 'booking_cancelled',
  NotificationType.paymentReceived: 'payment_received',
  NotificationType.paymentLinkGenerated: 'payment_link_generated',
  NotificationType.paymentFailed: 'payment_failed',
  NotificationType.invoiceSent: 'invoice_sent',
  NotificationType.refundApproved: 'refund_approved',
  NotificationType.refundRejected: 'refund_rejected',
  NotificationType.refundProcessed: 'refund_processed',
  NotificationType.passwordChanged: 'password_changed',
  NotificationType.unknown: 'unknown',
};
