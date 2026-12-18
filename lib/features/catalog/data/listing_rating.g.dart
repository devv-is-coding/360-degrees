// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingRating _$ListingRatingFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ListingRating', json, ($checkedConvert) {
      final val = _ListingRating(
        average: $checkedConvert('average', (v) => (v as num?)?.toDouble()),
        count: $checkedConvert('count', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ListingRatingToJson(_ListingRating instance) =>
    <String, dynamic>{'average': instance.average, 'count': instance.count};
