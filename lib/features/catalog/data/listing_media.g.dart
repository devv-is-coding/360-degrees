// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingMedia _$ListingMediaFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ListingMedia', json, ($checkedConvert) {
      final val = _ListingMedia(
        url: $checkedConvert('url', (v) => Uri.parse(v as String)),
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(
            _$MediaTypeEnumMap,
            v,
            unknownValue: MediaType.unknown,
          ),
        ),
        description: $checkedConvert('description', (v) => v as String?),
        featured: $checkedConvert('featured', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$ListingMediaToJson(_ListingMedia instance) =>
    <String, dynamic>{
      'url': instance.url.toString(),
      'type': _$MediaTypeEnumMap[instance.type]!,
      'description': instance.description,
      'featured': instance.featured,
    };

const _$MediaTypeEnumMap = {
  MediaType.image: 'image',
  MediaType.video: 'video',
  MediaType.document: 'document',
  MediaType.unknown: 'unknown',
};
