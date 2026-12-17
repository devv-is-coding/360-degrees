import 'package:freezed_annotation/freezed_annotation.dart';

part 'contacts.freezed.dart';
part 'contacts.g.dart';

/// `app-config`'s `contacts`: the agency's support email and phone, each null when not set.
@freezed
abstract class Contacts with _$Contacts {
  const factory Contacts({required String? email, required String? phone}) =
      _Contacts;

  factory Contacts.fromJson(Map<String, Object?> json) =>
      _$ContactsFromJson(json);
}
