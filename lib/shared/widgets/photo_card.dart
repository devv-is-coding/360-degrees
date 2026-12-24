import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:material_ui/material_ui.dart';

/// A card with a [photo] down its start side, a [badge] on the photo, and the [child] next to
/// it. With large text the photo goes on top, so the words get the whole width. The whole card
/// is one button, except for the [action] in its top corner.
class PhotoCard extends StatelessWidget {
  const PhotoCard({
    required this.photo,
    required this.onTap,
    required this.child,
    this.badge,
    this.action,
    this.footer,
    super.key,
  });

  static const double _photoWidth = 120;

  /// How much of its first lines a [child] next to the photo leaves to the [action].
  static const double actionRoom = 36;

  /// How far down the [child] next to the photo the [action] reaches.
  static const double actionDepth = 34;

  /// Whether the text is so large that the photo goes on top.
  static bool isStacked(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1) > 1.3;

  /// Fills the box it is given.
  final Widget photo;
  final Widget? badge;

  /// A button of its own, over the card's top end corner. Next to the photo it lies over the
  /// [child], which leaves [actionRoom] free there.
  final Widget? action;
  final VoidCallback onTap;
  final Widget child;

  /// Under both, across the whole card.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final isLarge = isStacked(context);
    final badge = this.badge;
    final action = this.action;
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
    final card = MergeSemantics(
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
    if (action == null) return card;
    return Stack(
      children: [
        card,
        PositionedDirectional(top: 4, end: 4, child: action),
      ],
    );
  }
}
