// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingSummary _$ListingSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ListingSummary',
      json,
      ($checkedConvert) {
        final val = _ListingSummary(
          slug: $checkedConvert('slug', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          type: $checkedConvert(
            'type',
            (v) => $enumDecode(
              _$ListingTypeEnumMap,
              v,
              unknownValue: ListingType.unknown,
            ),
          ),
          summary: $checkedConvert('summary', (v) => v as String?),
          fromPrice: $checkedConvert(
            'from_price',
            (v) => v == null ? null : Money.fromJson(v as Map<String, dynamic>),
          ),
          imageUrl: $checkedConvert(
            'image_url',
            (v) => v == null ? null : Uri.parse(v as String),
          ),
          rating: $checkedConvert(
            'rating',
            (v) => ListingRating.fromJson(v as Map<String, dynamic>),
          ),
          departsOn: $checkedConvert(
            'departs_on',
            (v) => _$JsonConverterFromJson<String, CalendarDate>(
              v,
              const CalendarDateConverter().fromJson,
            ),
          ),
          returnsOn: $checkedConvert(
            'returns_on',
            (v) => _$JsonConverterFromJson<String, CalendarDate>(
              v,
              const CalendarDateConverter().fromJson,
            ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'fromPrice': 'from_price',
        'imageUrl': 'image_url',
        'departsOn': 'departs_on',
        'returnsOn': 'returns_on',
      },
    );

Map<String, dynamic> _$ListingSummaryToJson(_ListingSummary instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'name': instance.name,
      'type': _$ListingTypeEnumMap[instance.type]!,
      'summary': instance.summary,
      'from_price': instance.fromPrice?.toJson(),
      'image_url': instance.imageUrl?.toString(),
      'rating': instance.rating.toJson(),
      'departs_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.departsOn,
        const CalendarDateConverter().toJson,
      ),
      'returns_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.returnsOn,
        const CalendarDateConverter().toJson,
      ),
    };

const _$ListingTypeEnumMap = {
  ListingType.tour: 'tour',
  ListingType.visa: 'visa',
  ListingType.hotel: 'hotel',
  ListingType.unknown: 'unknown',
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
