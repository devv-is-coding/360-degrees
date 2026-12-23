import 'package:dgte_degrees/l10n/app_localizations.dart';

// One @, something on each side, and a dot in the domain. The API and Firebase have the last
// word; this only catches slips before asking them.
final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@.]+$');

/// What is wrong with an email, or null.
String? checkEmail(String text, AppLocalizations l10n) {
  final email = text.trim();
  if (email.isEmpty) return l10n.emailRequired;
  return _email.hasMatch(email) ? null : l10n.emailMalformed;
}

/// What is wrong with a new password (docs/API.md, `POST auth/register`), or null. Whether it
/// was in a known breach only the API can tell.
String? checkNewPassword(String text, AppLocalizations l10n) {
  final strong =
      text.runes.length >= 12 &&
      text.contains(RegExp(r'\p{Lu}', unicode: true)) &&
      text.contains(RegExp(r'\p{Ll}', unicode: true)) &&
      text.contains(RegExp(r'\p{N}', unicode: true)) &&
      text.contains(RegExp(r'[\p{Z}\p{S}\p{P}]', unicode: true));
  return strong ? null : l10n.passwordRule;
}

/// [message] when there is no text, or null.
String? checkRequired(String text, String message) =>
    text.trim().isEmpty ? message : null;
