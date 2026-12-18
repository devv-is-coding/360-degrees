// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TourProfile _$TourProfileFromJson(Map<String, dynamic> json) => $checkedCreate(
  'TourProfile',
  json,
  ($checkedConvert) {
    final val = TourProfile(
      maxAdults: $checkedConvert('max_adults', (v) => (v as num?)?.toInt()),
      maxKids: $checkedConvert('max_kids', (v) => (v as num?)?.toInt()),
      baggageAllowanceKg: $checkedConvert(
        'baggage_allowance_kg',
        (v) => (v as num?)?.toInt(),
      ),
      meetingPoint: $checkedConvert('meeting_point', (v) => v as String?),
      inclusions: $checkedConvert(
        'inclusions',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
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
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'maxAdults': 'max_adults',
    'maxKids': 'max_kids',
    'baggageAllowanceKg': 'baggage_allowance_kg',
    'meetingPoint': 'meeting_point',
    'departsOn': 'departs_on',
    'returnsOn': 'returns_on',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$TourProfileToJson(TourProfile instance) =>
    <String, dynamic>{
      'max_adults': instance.maxAdults,
      'max_kids': instance.maxKids,
      'baggage_allowance_kg': instance.baggageAllowanceKg,
      'meeting_point': instance.meetingPoint,
      'inclusions': instance.inclusions,
      'departs_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.departsOn,
        const CalendarDateConverter().toJson,
      ),
      'returns_on': _$JsonConverterToJson<String, CalendarDate>(
        instance.returnsOn,
        const CalendarDateConverter().toJson,
      ),
      'type': instance.$type,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

HotelProfile _$HotelProfileFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'HotelProfile',
      json,
      ($checkedConvert) {
        final val = HotelProfile(
          maxAdults: $checkedConvert('max_adults', (v) => (v as num?)?.toInt()),
          amenities: $checkedConvert(
            'amenities',
            (v) =>
                (v as List<dynamic>?)?.map((e) => e as String).toList() ??
                const <String>[],
          ),
          checkInTime: $checkedConvert('check_in_time', (v) => v as String?),
          checkOutTime: $checkedConvert('check_out_time', (v) => v as String?),
          $type: $checkedConvert('type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'maxAdults': 'max_adults',
        'checkInTime': 'check_in_time',
        'checkOutTime': 'check_out_time',
        r'$type': 'type',
      },
    );

Map<String, dynamic> _$HotelProfileToJson(HotelProfile instance) =>
    <String, dynamic>{
      'max_adults': instance.maxAdults,
      'amenities': instance.amenities,
      'check_in_time': instance.checkInTime,
      'check_out_time': instance.checkOutTime,
      'type': instance.$type,
    };

VisaProfile _$VisaProfileFromJson(Map<String, dynamic> json) => $checkedCreate(
  'VisaProfile',
  json,
  ($checkedConvert) {
    final val = VisaProfile(
      processingDaysMin: $checkedConvert(
        'processing_days_min',
        (v) => (v as num?)?.toInt(),
      ),
      processingDaysMax: $checkedConvert(
        'processing_days_max',
        (v) => (v as num?)?.toInt(),
      ),
      validityDays: $checkedConvert(
        'validity_days',
        (v) => (v as num?)?.toInt(),
      ),
      requirements: $checkedConvert(
        'requirements',
        (v) =>
            (v as List<dynamic>?)?.map((e) => e as String).toList() ??
            const <String>[],
      ),
      $type: $checkedConvert('type', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'processingDaysMin': 'processing_days_min',
    'processingDaysMax': 'processing_days_max',
    'validityDays': 'validity_days',
    r'$type': 'type',
  },
);

Map<String, dynamic> _$VisaProfileToJson(VisaProfile instance) =>
    <String, dynamic>{
      'processing_days_min': instance.processingDaysMin,
      'processing_days_max': instance.processingDaysMax,
      'validity_days': instance.validityDays,
      'requirements': instance.requirements,
      'type': instance.$type,
    };
