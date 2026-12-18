import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_media.freezed.dart';
part 'listing_media.g.dart';

/// One picture, video or document of a listing, in `GET listings/{slug}`'s `media`
/// (docs/API.md, *Catalog*). [description] says what it shows; [featured] marks the listing's
/// main picture.
@freezed
abstract class ListingMedia with _$ListingMedia {
  const factory ListingMedia({
    required Uri url,
    @JsonKey(unknownEnumValue: MediaType.unknown) required MediaType type,
    required String? description,
    required bool featured,
  }) = _ListingMedia;

  factory ListingMedia.fromJson(Map<String, Object?> json) =>
      _$ListingMediaFromJson(json);
}
