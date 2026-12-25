import 'package:dgte_degrees/app/bootstrap/read_environment.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('valid settings give the environment and no problem', () {
    final read = readEnvironment(
      () => AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        isRelease: true,
      ),
    );

    expect(read.environment?.agencyDomain, 'dumaguete.devv-travels.world');
    expect(read.problem, isNull);
  });

  test('a build without its settings gives a problem, not a throw', () {
    // Tests run without --dart-defines: the same as opening a debug build from its icon.
    final read = readEnvironment(AppEnvironment.fromDefines);

    expect(read.environment, isNull);
    expect(read.problem, contains('CUSTOMER_API_KEY is not set'));
  });

  test('a malformed setting gives a problem, not a throw', () {
    final read = readEnvironment(
      () => AppEnvironment.fromValues(
        agencyDomain: 'https://dumaguete.devv-travels.world',
        isRelease: false,
      ),
    );

    expect(read.environment, isNull);
    expect(read.problem, contains('agencyDomain'));
  });

  test('a release build with http gives a problem, not a throw', () {
    final read = readEnvironment(
      () => AppEnvironment.fromValues(
        agencyDomain: 'dumaguete.devv-travels.world',
        scheme: 'http',
        isRelease: true,
      ),
    );

    expect(read.environment, isNull);
    expect(read.problem, contains('https'));
  });
}
