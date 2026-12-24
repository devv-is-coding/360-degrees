import 'dart:ui';

import 'package:dgte_degrees/core/app_config/agency_status.dart';
import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_config_fixture.dart';

void main() {
  test('parses API.md app-config example', () {
    final config = AppConfig.fromJson(appConfigData());

    expect(config.agency.name, 'Dumaguete Branch');
    expect(config.agency.status, AgencyStatus.active);
    expect(config.agency.readOnly, isFalse);
    expect(config.agency.notice, isNull);
    expect(config.agency.openedYear, 2004);
    expect(config.branding.displayName, 'Dumaguete Tours');
    expect(
      config.branding.logoUrl,
      Uri.parse('https://dumaguete.example/tenancy/assets/branding/3fJ8kQ.png'),
    );
    expect(config.branding.primaryColor, const Color(0xFF0E7490));
    expect(config.branding.accentColor, const Color(0xFFF59E0B));
    expect(config.contacts.email, 'hello@example.com');
    expect(config.contacts.phone, '+63 35 123 4567');
    expect(
      config.contacts.messengerUrl,
      Uri.parse('https://m.me/dumaguete-tours'),
    );
    expect(config.contacts.address, '12 Rizal Boulevard, Dumaguete');
    expect(config.contacts.openingHours, 'Mon to Sat, 8 AM to 6 PM');
    expect(config.currency, 'PHP');
  });

  test('settings saved by an older version still read', () {
    final config = AppConfig.fromJson(
      appConfigDataWith({
        'agency': {
          'name': 'Dumaguete Branch',
          'status': 'active',
          'read_only': false,
          'notice': null,
        },
        'contacts': {'email': 'hello@example.com', 'phone': null},
      }),
    );

    expect(config.agency.openedYear, isNull);
    expect(config.contacts.email, 'hello@example.com');
    expect(config.contacts.messengerUrl, isNull);
    expect(config.contacts.address, isNull);
    expect(config.contacts.openingHours, isNull);
  });

  test('unknown feature is ignored', () {
    // The example also lists the staff features `team` and `audit_log`.
    expect(AppConfig.fromJson(appConfigData()).features, {
      Feature.catalog,
      Feature.inventory,
      Feature.bookings,
      Feature.brandedApp,
      Feature.notifications,
      Feature.qrCheckIn,
    });
    expect(
      AppConfig.fromJson(
        appConfigDataWith({
          'features': ['chat', 'teleport', 42, null],
        }),
      ).features,
      {Feature.chat},
    );
  });

  test('every feature the app gates on parses', () {
    final config = AppConfig.fromJson(
      appConfigDataWith({
        'features': [
          'catalog',
          'inventory',
          'bookings',
          'branded_app',
          'notifications',
          'qr_check_in',
          'stripe_payments',
          'itinerary_map',
          'reviews',
          'chat',
        ],
      }),
    );

    expect(config.features, Feature.values.toSet());
  });

  test('empty features hides everything', () {
    final config = AppConfig.fromJson(
      appConfigDataWith({'features': <String>[]}),
    );

    expect(config.features, isEmpty);
    expect(config.hasFeature(Feature.catalog), isFalse);
  });

  test('logo_url null is allowed', () {
    final data = appConfigData();
    (data['branding']! as Map<String, Object?>)['logo_url'] = null;
    data['contacts'] = {'email': null, 'phone': null};

    final config = AppConfig.fromJson(data);

    expect(config.branding.logoUrl, isNull);
    expect(config.contacts.email, isNull);
    expect(config.contacts.phone, isNull);
  });

  test('a read-only agency carries its notice', () {
    final config = AppConfig.fromJson(
      appConfigDataWith({
        'agency': {
          'name': 'Dumaguete Branch',
          'status': 'paused',
          'read_only': true,
          'notice': 'The agency is paused. You can still read your bookings.',
        },
      }),
    );

    expect(config.agency.status, AgencyStatus.paused);
    expect(config.agency.readOnly, isTrue);
    expect(
      config.agency.notice,
      'The agency is paused. You can still read your bookings.',
    );
  });

  test('unknown agency status parses to unknown', () {
    final config = AppConfig.fromJson(
      appConfigDataWith({
        'agency': {
          'name': 'X',
          'status': 'archived',
          'read_only': true,
          'notice': 'Gone.',
        },
      }),
    );

    expect(config.agency.status, AgencyStatus.unknown);
  });
}
