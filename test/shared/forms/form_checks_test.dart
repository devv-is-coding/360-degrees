import 'package:dgte_degrees/l10n/app_localizations_en.dart';
import 'package:dgte_degrees/shared/forms/form_checks.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('an email needs a name, one @ and a domain', () {
    for (final good in ['maria@example.com', ' a.b+c@mail.example.ph ']) {
      expect(checkEmail(good, l10n), isNull, reason: good);
    }
    for (final bad in ['maria', 'maria@', '@example.com', 'a@b', 'a b@c.com']) {
      expect(checkEmail(bad, l10n), l10n.emailMalformed, reason: bad);
    }
    expect(checkEmail('  ', l10n), l10n.emailRequired);
  });

  test('a new password counts letters of any alphabet, and spaces', () {
    expect(checkNewPassword('Str0ng-password', l10n), isNull);
    expect(checkNewPassword('Ñandú volador 1', l10n), isNull);
    expect(checkNewPassword('Str0ng-pass', l10n), l10n.passwordRule);
  });
}
