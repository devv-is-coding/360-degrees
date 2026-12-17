import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Builds a control that changes something (book, save, send): [builder] gets [onPressed],
/// or null while the agency is read-only, so the control shows as disabled.
class WriteActionGate extends ConsumerWidget {
  const WriteActionGate({
    required this.onPressed,
    required this.builder,
    super.key,
  });

  final VoidCallback onPressed;
  final Widget Function(BuildContext context, VoidCallback? onPressed) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      builder(context, ref.watch(agencyReadOnlyProvider) ? null : onPressed);
}
