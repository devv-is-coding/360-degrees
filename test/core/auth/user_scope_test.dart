import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/memory_token_store.dart';
import '../../support/test_container.dart';

/// The pattern every provider holding one customer's data follows: it watches the session,
/// so it is rebuilt from nothing when the session changes.
final _customerData = FutureProvider<String?>((ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  return switch (session) {
    SignedIn(:final token) => 'bookings of $token',
    SignedOut() => null,
  };
});

void main() {
  test('sign-out drops user-scoped providers', () async {
    final container = testContainer(
      overrides: [
        appEnvironmentProvider.overrideWithValue(
          AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.devv-travels.world',
            isRelease: true,
          ),
        ),
        tokenStoreProvider.overrideWithValue(MemoryTokenStore('t1')),
      ],
    );
    container.listen(_customerData, (_, _) {});
    expect(await container.read(_customerData.future), 'bookings of t1');

    await container
        .read(sessionControllerProvider.notifier)
        .signOut(remote: false);

    expect(await container.read(_customerData.future), isNull);
  });
}
