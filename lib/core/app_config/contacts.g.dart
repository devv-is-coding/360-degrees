// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Contacts _$ContactsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Contacts', json, ($checkedConvert) {
      final val = _Contacts(
        email: $checkedConvert('email', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ContactsToJson(_Contacts instance) => <String, dynamic>{
  'email': instance.email,
  'phone': instance.phone,
};
