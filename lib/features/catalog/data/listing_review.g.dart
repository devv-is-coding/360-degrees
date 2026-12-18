// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListingReview _$ListingReviewFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_ListingReview',
      json,
      ($checkedConvert) {
        final val = _ListingReview(
          customerName: $checkedConvert('customer_name', (v) => v as String),
          rating: $checkedConvert('rating', (v) => (v as num).toInt()),
          title: $checkedConvert('title', (v) => v as String?),
          content: $checkedConvert('content', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'customerName': 'customer_name',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$ListingReviewToJson(_ListingReview instance) =>
    <String, dynamic>{
      'customer_name': instance.customerName,
      'rating': instance.rating,
      'title': instance.title,
      'content': instance.content,
      'created_at': instance.createdAt?.toIso8601String(),
    };
