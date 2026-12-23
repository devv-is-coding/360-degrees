// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AppConfig', json, ($checkedConvert) {
      final val = _AppConfig(
        agency: $checkedConvert(
          'agency',
          (v) => AgencyInfo.fromJson(v as Map<String, dynamic>),
        ),
        branding: $checkedConvert(
          'branding',
          (v) => const BrandingConverter().fromJson(v),
        ),
        contacts: $checkedConvert(
          'contacts',
          (v) => Contacts.fromJson(v as Map<String, dynamic>),
        ),
        currency: $checkedConvert('currency', (v) => v as String),
        features: $checkedConvert(
          'features',
          (v) => const FeaturesConverter().fromJson(v as List),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) =>
    <String, dynamic>{
      'agency': instance.agency.toJson(),
      'branding': const BrandingConverter().toJson(instance.branding),
      'contacts': instance.contacts.toJson(),
      'currency': instance.currency,
      'features': const FeaturesConverter().toJson(instance.features),
    };
