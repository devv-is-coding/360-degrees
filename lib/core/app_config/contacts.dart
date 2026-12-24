import 'package:freezed_annotation/freezed_annotation.dart';

part 'contacts.freezed.dart';
part 'contacts.g.dart';

/// `app-config`'s `contacts`: the agency's support email and phone, its Messenger link, office
/// address and opening hours (free text, maybe over several lines), each null when not set.
@freezed
abstract class Contacts with _$Contacts {
  const factory Contacts({
    required String? email,
    required String? phone,
    Uri? messengerUrl,
    String? address,
    String? openingHours,
  }) = _Contacts;

  const Contacts._();

  factory Contacts.fromJson(Map<String, Object?> json) =>
      _$ContactsFromJson(json);

  /// [messengerUrl], when it is a web page: the only kind of link the app opens.
  Uri? get messenger {
    final url = messengerUrl;
    return url != null && url.isScheme('https') && url.host.isNotEmpty
        ? url
        : null;
  }
}
