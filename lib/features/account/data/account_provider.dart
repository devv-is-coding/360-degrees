import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_provider.g.dart';

/// The account to show: what [AccountController] holds, but only while it belongs to the
/// customer signed in now. The controller keeps its last account while it reads the next one,
/// which on a shared phone can be someone else's.
@riverpod
AsyncValue<Account?> account(Ref ref) {
  final account = ref.watch(accountControllerProvider);
  final token = tokenOf(ref.watch(sessionControllerProvider));
  final controller = ref.read(accountControllerProvider.notifier);
  if (controller.belongsTo(token)) return account;
  return switch (account) {
    AsyncError(:final error, :final stackTrace, isLoading: false) => AsyncError(
      error,
      stackTrace,
    ),
    _ => const AsyncLoading(),
  };
}
