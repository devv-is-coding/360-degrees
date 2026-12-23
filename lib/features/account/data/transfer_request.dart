import 'package:dgte_degrees/features/account/data/transfer_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_request.freezed.dart';
part 'transfer_request.g.dart';

Object? _agencyName(Map<dynamic, dynamic> json, String key) =>
    (json[key] as Map<dynamic, dynamic>)['name'];

/// A customer's request to move from another agency to this one. The agency they are leaving
/// decides it.
@freezed
abstract class TransferRequest with _$TransferRequest {
  const factory TransferRequest({
    required int id,
    @JsonKey(unknownEnumValue: TransferStatus.unknown)
    required TransferStatus status,
    @JsonKey(readValue: _agencyName) required String fromAgency,
    @JsonKey(readValue: _agencyName) required String toAgency,
    required String? declineReason,
  }) = _TransferRequest;

  factory TransferRequest.fromJson(Map<String, Object?> json) =>
      _$TransferRequestFromJson(json);
}
