import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_review.freezed.dart';
part 'listing_review.g.dart';

/// A customer's review of a listing, in `GET listings/{slug}`'s `reviews` (docs/API.md,
/// *Catalog*): who wrote it, its [rating] out of 5, and an optional [title] and [content].
@freezed
abstract class ListingReview with _$ListingReview {
  const factory ListingReview({
    @JsonKey(name: 'customer_name') required String customerName,
    required int rating,
    required String? title,
    required String? content,
    @JsonKey(name: 'created_at') required DateTime? createdAt,
  }) = _ListingReview;

  factory ListingReview.fromJson(Map<String, Object?> json) =>
      _$ListingReviewFromJson(json);
}
