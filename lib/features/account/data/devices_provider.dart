import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/account/data/account_repository_provider.dart';
import 'package:dgte_degrees/features/account/data/device_session.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'devices_provider.g.dart';

/// Every device the customer is signed in on; none for a guest.
@riverpod
Future<List<DeviceSession>> devices(Ref ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  if (session is! SignedIn) return const [];
  final repository = ref.read(accountRepositoryProvider);
  var page = await repository.devices();
  final devices = [...page.items];
  var next = page.next;
  while (next != null) {
    page = await repository.moreDevices(next);
    devices.addAll(page.items);
    next = page.next;
  }
  return devices;
}
