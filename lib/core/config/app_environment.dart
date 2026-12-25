import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:flutter/foundation.dart';

/// Where the app finds its agency's API, read once at startup from `--dart-define`s.
///
/// - `AGENCY_DOMAIN`: a host other than the agency's own ([Agency.apiDomain]), with a port when it
///   has one, e.g. `dumaguete.localhost:8000` for the local Docker stack. No scheme, no path.
/// - `API_SCHEME` (default `https`): `http` only for the local Docker stack.
/// - `CUSTOMER_API_KEY`: the key that tells the API the request comes from this app. The agency's
///   own host refuses requests without it; a local stack may do without. Passed in when
///   building, never committed.
/// - `DEV_CONNECT_HOST` (optional, debug and profile builds only, http only): the host to open the connection to while the
///   URL, and so the `Host` header, keeps the agency domain, e.g. `127.0.0.1` with
///   `adb reverse tcp:8000 tcp:8000`.
///
/// A release build refuses `http` and `DEV_CONNECT_HOST`, so a build meant for the stores can
/// only talk to the agency over HTTPS.
@immutable
class AppEnvironment {
  const AppEnvironment._({
    required this.agencyDomain,
    required this.apiBase,
    required this.appKey,
    required this.devConnectHost,
  });

  /// Builds and checks an environment from plain values.
  ///
  /// Throws [ArgumentError] for a malformed domain, scheme, app key or dev host, and [StateError] when
  /// [isRelease] is true and the values are only allowed in development.
  factory AppEnvironment.fromValues({
    required String agencyDomain,
    String scheme = 'https',
    String? appKey,
    String? devConnectHost,
    required bool isRelease,
  }) {
    final match = _hostWithPort.firstMatch(agencyDomain);
    final port = match?.namedGroup('port');
    if (match == null || (port != null && !_validPort(int.parse(port)))) {
      throw ArgumentError.value(
        agencyDomain,
        'agencyDomain',
        'must be a host with an optional port, without scheme or path',
      );
    }
    if (scheme != 'https' && scheme != 'http') {
      throw ArgumentError.value(scheme, 'scheme', 'must be https or http');
    }
    // These errors never hold the value, which would put the key in a log or on the screen.
    if (appKey != null && appKey.toLowerCase().startsWith('base64:')) {
      throw ArgumentError(
        "CUSTOMER_API_KEY looks like the backend's own APP_KEY, its master secret, which must "
        'never be built into an app',
      );
    }
    if (appKey != null && !_headerValue.hasMatch(appKey)) {
      throw ArgumentError(
        'CUSTOMER_API_KEY must be plain letters, digits and symbols, without spaces',
      );
    }
    if (devConnectHost != null && !_host.hasMatch(devConnectHost)) {
      throw ArgumentError.value(
        devConnectHost,
        'devConnectHost',
        'must be a bare host, without scheme or port',
      );
    }
    if (isRelease && scheme != 'https') {
      throw StateError('A release build must use https (API_SCHEME=$scheme).');
    }
    if (isRelease && devConnectHost != null) {
      throw StateError('A release build must not set DEV_CONNECT_HOST.');
    }
    if (devConnectHost != null && scheme != 'http') {
      // Over https the certificate would be checked against the dev host, not the agency's.
      throw ArgumentError.value(
        devConnectHost,
        'devConnectHost',
        'only works with API_SCHEME=http, the local Docker stack',
      );
    }

    final domain = agencyDomain.toLowerCase();
    return AppEnvironment._(
      agencyDomain: domain,
      apiBase: Uri.parse('$scheme://$domain/api/v1/'),
      appKey: appKey,
      devConnectHost: devConnectHost,
    );
  }

  /// Reads the `--dart-define`s described on [AppEnvironment].
  ///
  /// Throws [StateError] when neither `CUSTOMER_API_KEY` nor `AGENCY_DOMAIN` is set: such a build
  /// was started without its settings, and the API would refuse all it asks.
  factory AppEnvironment.fromDefines() {
    const domain = String.fromEnvironment('AGENCY_DOMAIN');
    const scheme = String.fromEnvironment('API_SCHEME', defaultValue: 'https');
    const appKey = String.fromEnvironment('CUSTOMER_API_KEY');
    const devConnectHost = String.fromEnvironment('DEV_CONNECT_HOST');
    if (domain.isEmpty && appKey.isEmpty) {
      throw StateError(
        'CUSTOMER_API_KEY is not set: run with --dart-define-from-file=.env (see README.md).',
      );
    }
    return AppEnvironment.fromValues(
      agencyDomain: domain.isEmpty ? currentAgency.apiDomain : domain,
      scheme: scheme,
      appKey: appKey.isEmpty ? null : appKey,
      devConnectHost: devConnectHost.isEmpty ? null : devConnectHost,
      isRelease: kReleaseMode,
    );
  }

  /// The agency's host, lowercased, with its port when it has one.
  final String agencyDomain;

  /// The base of every API call, ending in `/api/v1/`.
  final Uri apiBase;

  /// The key sent as `X-App-Key` with every API call; null in a build made without one.
  final String? appKey;

  /// The host to connect to instead of [agencyDomain]'s, in debug and profile builds only; usually null.
  final String? devConnectHost;

  // Visible ASCII only, so the key always makes a valid header.
  static final RegExp _headerValue = RegExp(r'^[\x21-\x7e]+(?![\s\S])');

  // A DNS name or IPv4 address: dot-separated labels of letters, digits and inner hyphens.
  static final RegExp _host = RegExp(
    r'^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)*$',
    caseSensitive: false,
  );

  static final RegExp _hostWithPort = RegExp(
    r'^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)*(:(?<port>[0-9]{1,5}))?$',
    caseSensitive: false,
  );

  static bool _validPort(int port) => port >= 1 && port <= 65535;
}
