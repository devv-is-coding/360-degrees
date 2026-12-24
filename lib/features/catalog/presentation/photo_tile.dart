import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:material_ui/material_ui.dart';

/// A [photo] filling its box, with its [title] and a line of [detail] at the bottom, in white
/// over the navy that keeps them readable. The whole tile is one button; one of a set to choose
/// from says whether it is [selected].
class PhotoTile extends StatelessWidget {
  const PhotoTile({
    required this.photo,
    required this.title,
    required this.detail,
    required this.onTap,
    this.selected,
    super.key,
  });

  final Widget photo;
  final String title;
  final Widget detail;
  final VoidCallback onTap;
  final bool? selected;

  @override
  Widget build(BuildContext context) {
    final navy = AppPalette.dark.paper;
    final isSelected = selected ?? false;
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(appCardRadius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              photo,
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.2, 0.6, 1],
                    colors: [
                      navy.withValues(alpha: 0),
                      navy.withValues(alpha: 0.65),
                      navy.withValues(alpha: 0.9),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: LargeHeading(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: onPhoto,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      detail,
                    ],
                  ),
                ),
              ),
              if (isSelected) ...[
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(appCardRadius),
                    border: Border.all(color: scheme.primary, width: 3),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.check,
                          size: 16,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              Material(
                type: MaterialType.transparency,
                child: InkWell(onTap: onTap),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
