import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's logo and name, at the top of a home tab.
class BrandBar extends ConsumerWidget {
  const BrandBar({this.color, super.key});

  /// The name's colour; the text's own when null.
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branding =
        ref.watch(
          appConfigProvider.select((config) => config.value?.branding),
        ) ??
        builtInBranding;
    return Row(
      children: [
        // The name next to it says the same.
        ExcludeSemantics(child: AgencyLogo(branding: branding, size: 40)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            branding.displayName,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: color),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
