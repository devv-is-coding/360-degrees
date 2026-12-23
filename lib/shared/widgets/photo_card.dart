import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:material_ui/material_ui.dart';

/// A card with a [photo] down its start side, a [badge] on the photo, and the [child] next to
/// it. With large text the photo goes on top, so the words get the whole width. The whole card
/// is one button.
class PhotoCard extends StatelessWidget {
  const PhotoCard({
    required this.photo,
    required this.onTap,
    required this.child,
    this.badge,
    this.footer,
    super.key,
  });

  static const double _photoWidth = 120;

  /// Fills the box it is given.
  final Widget photo;
  final Widget? badge;
  final VoidCallback onTap;
  final Widget child;

  /// Under both, across the whole card.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final isLarge = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final badge = this.badge;
    final footer = this.footer;
    final picture = Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(appCardRadius),
          child: photo,
        ),
        if (badge != null)
          Align(
            alignment: AlignmentDirectional.topStart,
            child: Padding(padding: const EdgeInsets.all(8), child: badge),
          ),
      ],
    );
    return MergeSemantics(
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (isLarge) ...[
                SizedBox(height: 160, child: picture),
                Padding(padding: const EdgeInsets.all(16), child: child),
              ] else
                Stack(
                  children: [
                    PositionedDirectional(
                      start: 0,
                      top: 0,
                      bottom: 0,
                      width: _photoWidth,
                      child: picture,
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        _photoWidth + 14,
                        14,
                        14,
                        14,
                      ),
                      child: child,
                    ),
                  ],
                ),
              if (footer != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(16, isLarge ? 0 : 12, 16, 16),
                  child: footer,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
