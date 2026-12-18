import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_option.freezed.dart';
part 'listing_option.g.dart';

/// One thing a customer can book on a listing: a tour seat, a room, a visa service
/// (docs/API.md, *Catalog*, `options`). [price] is for one seat, one night or one service.
/// [minNights] and [maxNights] are set on nightly options only.
@freezed
abstract class ListingOption with _$ListingOption {
  const factory ListingOption({
    required int id,
    required String name,
    required String? description,
    @JsonKey(unknownEnumValue: OptionAvailability.unknown)
    required OptionAvailability availability,
    required Money price,
    required int? minNights,
    required int? maxNights,
  }) = _ListingOption;

  factory ListingOption.fromJson(Map<String, Object?> json) =>
      _$ListingOptionFromJson(json);
}
