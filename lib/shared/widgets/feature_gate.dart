import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Shows [child] only when the agency's plan includes [feature]; nothing otherwise.
class FeatureGate extends ConsumerWidget {
  const FeatureGate({required this.feature, required this.child, super.key});

  final Feature feature;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(hasFeatureProvider(feature)) ? child : const SizedBox.shrink();
}
