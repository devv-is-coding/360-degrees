import 'dart:async';

import 'package:dgte_degrees/core/auth/device_name_provider.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/account/data/auth_service.dart';
import 'package:dgte_degrees/features/account/data/transfer_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_service_provider.g.dart';

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) => AuthService(
  api: ref.watch(apiClientProvider),
  firebase: ref.watch(firebaseSessionProvider),
  deviceName: () => ref.read(deviceNameProvider.future),
  onToken: (token) async {
    await ref.read(sessionControllerProvider.notifier).signedIn(token);
    unawaited(ref.read(transferControllerProvider.notifier).closeIfGranted());
  },
  alongside: (token, signIn) =>
      ref.read(sessionControllerProvider.notifier).alongside(token, signIn),
);
