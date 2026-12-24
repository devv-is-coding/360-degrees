import 'package:dgte_degrees/core/app_config/agency_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'agency_info.freezed.dart';
part 'agency_info.g.dart';

/// `app-config`'s `agency`. Show [notice] when [readOnly]: nothing can be changed then.
/// [openedYear] is null when not set.
@freezed
abstract class AgencyInfo with _$AgencyInfo {
  const factory AgencyInfo({
    required String name,
    @JsonKey(unknownEnumValue: AgencyStatus.unknown)
    required AgencyStatus status,
    required bool readOnly,
    required String? notice,
    int? openedYear,
  }) = _AgencyInfo;

  factory AgencyInfo.fromJson(Map<String, Object?> json) =>
      _$AgencyInfoFromJson(json);
}
