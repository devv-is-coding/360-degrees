// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Contacts _$ContactsFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Contacts',
  json,
  ($checkedConvert) {
    final val = _Contacts(
      email: $checkedConvert('email', (v) => v as String?),
      phone: $checkedConvert('phone', (v) => v as String?),
      messengerUrl: $checkedConvert(
        'messenger_url',
        (v) => v == null ? null : Uri.parse(v as String),
      ),
      address: $checkedConvert('address', (v) => v as String?),
      openingHours: $checkedConvert('opening_hours', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'messengerUrl': 'messenger_url',
    'openingHours': 'opening_hours',
  },
);

Map<String, dynamic> _$ContactsToJson(_Contacts instance) => <String, dynamic>{
  'email': instance.email,
  'phone': instance.phone,
  'messenger_url': instance.messengerUrl?.toString(),
  'address': instance.address,
  'opening_hours': instance.openingHours,
};
