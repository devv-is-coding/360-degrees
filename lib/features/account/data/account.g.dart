// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Account _$AccountFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Account',
  json,
  ($checkedConvert) {
    final val = _Account(
      username: $checkedConvert('username', (v) => v as String),
      email: $checkedConvert('email', (v) => v as String),
      emailVerified: $checkedConvert('email_verified', (v) => v as bool),
      firstName: $checkedConvert('first_name', (v) => v as String),
      middleName: $checkedConvert('middle_name', (v) => v as String?),
      lastName: $checkedConvert('last_name', (v) => v as String),
      fullName: $checkedConvert('full_name', (v) => v as String),
      contactNumber: $checkedConvert('contact_number', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'emailVerified': 'email_verified',
    'firstName': 'first_name',
    'middleName': 'middle_name',
    'lastName': 'last_name',
    'fullName': 'full_name',
    'contactNumber': 'contact_number',
  },
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'username': instance.username,
  'email': instance.email,
  'email_verified': instance.emailVerified,
  'first_name': instance.firstName,
  'middle_name': instance.middleName,
  'last_name': instance.lastName,
  'full_name': instance.fullName,
  'contact_number': instance.contactNumber,
};
