// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingLine _$BookingLineFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_BookingLine',
  json,
  ($checkedConvert) {
    final val = _BookingLine(
      optionId: $checkedConvert('option_id', (v) => (v as num?)?.toInt()),
      listingName: $checkedConvert('listing_name', (v) => v as String),
      optionName: $checkedConvert('option_name', (v) => v as String),
      type: $checkedConvert(
        'type',
        (v) => $enumDecode(
          _$ListingTypeEnumMap,
          v,
          unknownValue: ListingType.unknown,
        ),
      ),
      quantity: $checkedConvert('quantity', (v) => (v as num).toInt()),
      nights: $checkedConvert('nights', (v) => (v as num?)?.toInt()),
      startsOn: $checkedConvert(
        'starts_on',
        (v) => _$JsonConverterFromJson<String, CalendarDate>(
          v,
          const CalendarDateConverter().fromJson,
        ),
      ),
      endsOn: $checkedConvert(
        'ends_on',
        (v) => _$JsonConverterFromJson<String, CalendarDate>(
          v,
          const CalendarDateConverter().fromJson,
        ),
      ),
      adults: $checkedConvert('adults', (v) => (v as num?)?.toInt()),
      kids: $checkedConvert('kids', (v) => (v as num?)?.toInt()),
      unitPrice: $checkedConvert(
        'unit_price',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
      lineTotal: $checkedConvert(
        'line_total',
        (v) => Money.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'optionId': 'option_id',
    'listingName': 'listing_name',
    'optionName': 'option_name',
    'startsOn': 'starts_on',
    'endsOn': 'ends_on',
    'unitPrice': 'unit_price',
    'lineTotal': 'line_total',
  },
);

Map<String, dynamic> _$BookingLineToJson(_BookingLine instance) =>
    <String, dynamic>{
      'option_id': instance.optionId,
      'listing_name': instance.listingName,
      'option_name': instance.optionName,
      'type': _$ListingTypeEnumMap[instance.type]!,
      'quantity': instance.quantity,
      'nights': instance.nights,
      'starts_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.startsOn,
        const CalendarDateConverter().toJson,
      ),
      'ends_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.endsOn,
        const CalendarDateConverter().toJson,
      ),
      'adults': instance.adults,
      'kids': instance.kids,
      'unit_price': instance.unitPrice.toJson(),
      'line_total': instance.lineTotal.toJson(),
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
