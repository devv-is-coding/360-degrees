import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'night_stock.freezed.dart';
part 'night_stock.g.dart';

/// How many rooms are left on one night (docs/API.md, *Catalog*, `availability`).
@freezed
abstract class NightStock with _$NightStock {
  const factory NightStock({
    @CalendarDateConverter() required CalendarDate date,
    required int available,
  }) = _NightStock;

  factory NightStock.fromJson(Map<String, Object?> json) =>
      _$NightStockFromJson(json);
}
