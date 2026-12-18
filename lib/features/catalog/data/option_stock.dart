import 'dart:math' as math;

import 'package:dgte_degrees/features/catalog/data/night_stock.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'option_stock.freezed.dart';
part 'option_stock.g.dart';

/// What is left of one option (docs/API.md, `GET listings/{slug}/availability`): seats in
/// [available], rooms night by night in [nights], and neither when it is unlimited.
@freezed
abstract class OptionStock with _$OptionStock {
  const factory OptionStock({
    required int optionId,
    @JsonKey(unknownEnumValue: OptionAvailability.unknown)
    required OptionAvailability availability,
    required int? available,
    required List<NightStock>? nights,
  }) = _OptionStock;

  const OptionStock._();

  factory OptionStock.fromJson(Map<String, Object?> json) =>
      _$OptionStockFromJson(json);

  /// How many can still be booked: the seats, or for a stay the rooms free on every one of its
  /// nights. Null when there is no count to show.
  int? get left {
    final nights = this.nights;
    if (nights == null || nights.isEmpty) return available;
    return nights.map((night) => night.available).reduce(math.min);
  }
}
