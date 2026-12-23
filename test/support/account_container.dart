import 'package:dgte_degrees/core/auth/device_name_provider.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/features/account/data/transfer_store_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake_api.dart';
import 'fake_firebase_session.dart';
import 'memory_token_store.dart';
import 'memory_transfer_store.dart';
import 'test_container.dart';

/// A container for account tests without widgets, on [api].
ProviderContainer accountContainer({
  required FakeApi api,
  required MemoryTokenStore tokens,
  required FakeFirebaseSession firebase,
  MemoryTransferStore? transfers,
}) {
  final container = testContainer(
    overrides: [
      appEnvironmentProvider.overrideWithValue(
        AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          isRelease: true,
        ),
      ),
      tokenStoreProvider.overrideWithValue(tokens),
      firebaseSessionProvider.overrideWithValue(firebase),
      deviceNameProvider.overrideWith((ref) => 'Pixel 8'),
      transferStoreProvider.overrideWithValue(
        transfers ?? MemoryTransferStore(),
      ),
    ],
  );
  container.read(dioProvider).httpClientAdapter = api;
  return container;
}
