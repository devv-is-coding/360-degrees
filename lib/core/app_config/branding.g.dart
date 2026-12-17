// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branding.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Branding _$BrandingFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_Branding',
  json,
  ($checkedConvert) {
    final val = _Branding(
      displayName: $checkedConvert('display_name', (v) => v as String),
      logoUrl: $checkedConvert(
        'logo_url',
        (v) => v == null ? null : Uri.parse(v as String),
      ),
      primaryColor: $checkedConvert(
        'primary_color',
        (v) => const HexColorConverter().fromJson(v as String),
      ),
      accentColor: $checkedConvert(
        'accent_color',
        (v) => const HexColorConverter().fromJson(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'displayName': 'display_name',
    'logoUrl': 'logo_url',
    'primaryColor': 'primary_color',
    'accentColor': 'accent_color',
  },
);

Map<String, dynamic> _$BrandingToJson(_Branding instance) => <String, dynamic>{
  'display_name': instance.displayName,
  'logo_url': instance.logoUrl?.toString(),
  'primary_color': const HexColorConverter().toJson(instance.primaryColor),
  'accent_color': const HexColorConverter().toJson(instance.accentColor),
};
