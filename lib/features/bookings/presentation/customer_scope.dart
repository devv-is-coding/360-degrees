import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Builds a screen for the customer signed in now. What it reads goes by their session, so a
/// tab still there from the last customer has nothing of theirs to show the next one. Blank
/// while nobody is signed in: the router is on its way elsewhere.
class CustomerScope extends ConsumerStatefulWidget {
  const CustomerScope({
    required this.builder,
    this.isPersonal = false,
    super.key,
  });

  final Widget Function(BuildContext context, SignedIn session) builder;

  /// Whether the screen is about something of the customer who opened it, such as one booking:
  /// it stays blank for anyone else, and asks for nothing.
  final bool isPersonal;

  @override
  ConsumerState<CustomerScope> createState() => _CustomerScopeState();
}

class _CustomerScopeState extends ConsumerState<CustomerScope> {
  SignedIn? _openedBy;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider).value;
    if (session is! SignedIn) return const Scaffold();
    final openedBy = _openedBy ??= session;
    if (widget.isPersonal && openedBy != session) return const Scaffold();
    return KeyedSubtree(
      key: ValueKey(session),
      child: Builder(builder: (context) => widget.builder(context, session)),
    );
  }
}
