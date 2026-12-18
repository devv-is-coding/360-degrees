import 'package:dgte_degrees/core/app_config/contacts.dart';

/// The ways to reach the agency that the landing page shows: its Messenger link, office address
/// and opening hours, and its email and phone. Each is null when not set.
///
/// app-config sends only the email and phone, so the rest are built in for now
/// (`builtInContactsProvider`); `frontend_needs.md` asks the backend to add them to app-config.
class LandingContacts {
  const LandingContacts({
    this.messenger,
    this._address,
    this._hours,
    this._email,
    this._phone,
  });

  final Uri? messenger;
  final String? _address;
  final String? _hours;
  final String? _email;
  final String? _phone;

  String? get address => _set(_address);
  String? get hours => _set(_hours);
  String? get email => _set(_email);
  String? get phone => _set(_phone);

  /// Whether there is no way at all to reach the agency.
  bool get isEmpty =>
      messenger == null &&
      address == null &&
      hours == null &&
      email == null &&
      phone == null;

  /// These details with app-config's email and phone, which win over built-in ones.
  LandingContacts withConfig(Contacts? config) => LandingContacts(
    messenger: messenger,
    address: address,
    hours: hours,
    email: _set(config?.email) ?? email,
    phone: _set(config?.phone) ?? phone,
  );

  static String? _set(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
