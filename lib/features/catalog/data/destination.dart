import 'package:freezed_annotation/freezed_annotation.dart';

part 'destination.freezed.dart';
part 'destination.g.dart';

/// A place the agency's tours stop at (docs/API.md, `GET destinations`), on [trips] of them.
/// Its [name] lists those tours, as a query's `locality`.
@freezed
abstract class Destination with _$Destination {
  const factory Destination({
    required String name,
    required String? countryCode,
    required Uri? imageUrl,
    required int trips,
  }) = _Destination;

  factory Destination.fromJson(Map<String, Object?> json) =>
      _$DestinationFromJson(json);
}
