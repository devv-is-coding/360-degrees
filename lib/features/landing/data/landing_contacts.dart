import 'package:dgte_degrees/core/app_config/contacts.dart';

/// The ways to reach the agency that the landing page shows: its Messenger link, office address
/// and opening hours, and its email and phone. Each is null when not set.
///
/// They come from app-config; a build can hold its own (`builtInContactsProvider`) for what
/// the agency has not set there.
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

  /// These details with app-config's, which win over built-in ones.
  LandingContacts withConfig(Contacts? config) => LandingContacts(
    messenger: config?.messenger ?? messenger,
    address: _set(config?.address) ?? address,
    hours: _set(config?.openingHours) ?? hours,
    email: _set(config?.email) ?? email,
    phone: _set(config?.phone) ?? phone,
  );

  static String? _set(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
