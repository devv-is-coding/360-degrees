import 'package:freezed_annotation/freezed_annotation.dart';

part 'account.freezed.dart';
part 'account.g.dart';

/// The signed-in customer (docs/API.md, `GET me`).
@freezed
abstract class Account with _$Account {
  const factory Account({
    required String username,
    required String email,
    required bool emailVerified,
    required String firstName,
    required String? middleName,
    required String lastName,
    required String fullName,
    required String? contactNumber,
  }) = _Account;

  factory Account.fromJson(Map<String, Object?> json) =>
      _$AccountFromJson(json);
}
