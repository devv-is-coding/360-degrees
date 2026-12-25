import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/core/app_config/branding_converter.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_config_fixture.dart';

Branding parse(Map<String, Object?> changes) =>
    const BrandingConverter().fromJson({
      ...appConfigData()['branding']! as Map<String, Object?>,
      ...changes,
    });

void main() {
  test('built-in branding is the one in the agency\'s folder', () {
    expect(builtInBranding.displayName, currentAgency.name);
    expect(builtInBranding.logoUrl, isNull);
    expect(builtInBranding.primaryColor, currentAgency.primaryColor);
    expect(builtInBranding.accentColor, currentAgency.accentColor);
  });

  test('a broken colour falls back to the built-in one, the rest stays', () {
    for (final broken in <Object?>['teal', '#FFF', '', null, 42]) {
      final branding = parse({'primary_color': broken});

      expect(branding.primaryColor, builtInBranding.primaryColor);
      expect(branding.accentColor, const Color(0xFFF59E0B));
      expect(branding.displayName, 'Dumaguete Tours');
    }
    expect(
      parse({'accent_color': 'gold'}).accentColor,
      builtInBranding.accentColor,
    );
  });

  test('a missing name falls back', () {
    for (final broken in <Object?>[null, '', '   ', 7]) {
      expect(
        parse({'display_name': broken}).displayName,
        builtInBranding.displayName,
      );
    }
  });

  test('a broken logo address means no logo', () {
    for (final broken in <Object?>['', 'logo.png', 'ftp://x/y.png', '::', 1]) {
      expect(parse({'logo_url': broken}).logoUrl, isNull, reason: '$broken');
    }
  });

  test('the app config reads without usable branding', () {
    for (final broken in <Object?>[null, 'none', <Object?>[]]) {
      final config = AppConfig.fromJson(
        appConfigDataWith({'branding': broken}),
      );

      expect(config.branding, builtInBranding);
      expect(AppConfig.fromJson(config.toJson()), config);
    }
  });

  test('branding kept in the cache reads back the same', () {
    final branding = parse(const {});

    expect(Branding.fromJson(branding.toJson()), branding);
  });
}
