import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_rating.freezed.dart';
part 'listing_rating.g.dart';

/// A listing's reviews in short: [average] is null until someone has reviewed it.
@freezed
abstract class ListingRating with _$ListingRating {
  const factory ListingRating({required double? average, required int count}) =
      _ListingRating;

  factory ListingRating.fromJson(Map<String, Object?> json) =>
      _$ListingRatingFromJson(json);
}
