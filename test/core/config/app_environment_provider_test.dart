import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/test_container.dart';

void main() {
  test('reads the dart-defines, so a run without AGENCY_DOMAIN fails', () {
    final container = testContainer();

    expect(
      () => container.read(appEnvironmentProvider),
      throwsA(
        isA<ProviderException>().having(
          (e) => e.exception,
          'exception',
          isStateError,
        ),
      ),
    );
  });

  test('can be overridden with a test environment', () {
    final env = AppEnvironment.fromValues(
      agencyDomain: 'dumaguete.localhost:8000',
      scheme: 'http',
      isRelease: false,
    );
    final container = testContainer(
      overrides: [appEnvironmentProvider.overrideWithValue(env)],
    );

    expect(container.read(appEnvironmentProvider), same(env));
  });
}
