import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/presentation/account_guest.dart';
import 'package:dgte_degrees/features/account/presentation/account_menu.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The account tab: an invitation to sign in for a guest, or the customer's details and what
/// they can change. Coming back to the app reads the account again, so an email confirmed in
/// the mail app shows.
class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refresh() {
    if (ref.read(sessionControllerProvider).value is SignedIn) {
      ref.invalidate(accountControllerProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final signedIn = ref.watch(
      sessionControllerProvider.select((session) => session.value is SignedIn),
    );
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 16, bottom: 32),
          child: signedIn ? const AccountMenu() : const AccountGuest(),
        ),
      ),
    );
  }
}
