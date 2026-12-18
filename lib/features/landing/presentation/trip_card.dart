import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:material_ui/material_ui.dart';

/// One card of the trips section: a [kicker], a [title] in the accent typeface and a [body]
/// over a [colors] gradient, or over a [photo] tinted with it. A thin ring echoing out and an
/// [icon] in the top corner; an arrow button ([linkLabel], [onLink]) at the foot. At least
/// [minHeight] tall, taller when large text needs it.
///
/// Under the mouse the card lifts, its photo zooms and shows more of itself, and the arrow
/// button turns solid; a click anywhere on it follows the arrow.
class TripCard extends StatelessWidget {
  const TripCard({
    required this.kicker,
    required this.title,
    required this.body,
    required this.colors,
    required this.icon,
    required this.linkLabel,
    required this.onLink,
    required this.minHeight,
    this.echoOffset = 0,
    this.photo,
    super.key,
  });

  static const BorderRadius _corners = BorderRadius.all(Radius.circular(14));

  final String kicker;
  final String title;
  final String? body;
  final Uri? photo;
  final List<Color> colors;
  final IconData icon;
  final String linkLabel;
  final VoidCallback onLink;
  final double minHeight;

  /// Where in its life the corner ring's echo starts (0 to 1), so cards side by side don't
  /// pulse together.
  final double echoOffset;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final photo = this.photo;
    final body = this.body?.trim();
    final soft = landingOnPhoto.withValues(alpha: 0.9);
    final picture = photo == null
        ? null
        // While it loads, or when it can't, the card is just its colour.
        : ListingPhoto(url: photo, placeholder: const SizedBox.shrink());
    final rings = EchoRings(
      size: 200,
      color: landingOnPhoto.withValues(alpha: 0.3),
      from: 0.25,
      waves: 2,
      period: const Duration(seconds: 6),
      offset: echoOffset,
    );
    final top = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            kicker.toUpperCase(),
            style: text.labelMedium?.copyWith(
              color: landingOnPhoto,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 12),
        ExcludeSemantics(child: Icon(icon, color: soft, size: 24)),
      ],
    );
    final words = [
      Text(
        title,
        style: landingAccent(text.headlineLarge)
            ?.copyWith(color: landingOnPhoto),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
      if (body != null && body.isNotEmpty) ...[
        const SizedBox(height: 14),
        Text(
          body,
          style: text.bodyLarge?.copyWith(color: soft, height: 1.5),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
      const SizedBox(height: 24),
    ];
    final ink = LandingPalette.of(context).ink;
    // The plain colours are brighter at the top than a photo under its tint.
    final labelShade = picture == null ? 0.31 : 0.22;

    // The mouse is followed on the card's resting place, so lifting the card can't move it out
    // from under the mouse. The arrow stays the button for the keyboard and screen readers.
    return HoverMotion(
      cursor: SystemMouseCursors.click,
      builder: (context, value, motion) => GestureDetector(
        onTap: onLink,
        excludeFromSemantics: true,
        child: Transform.translate(
          offset: Offset(0, -8 * motion),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: _corners,
              boxShadow: [
                if (value > 0)
                  BoxShadow(
                    color: ink.withValues(alpha: 0.3 * value),
                    blurRadius: 36 * value,
                    offset: Offset(0, 18 * value),
                  ),
              ],
            ),
            child: ClipRRect(
              borderRadius: _corners,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: Stack(
                  alignment: AlignmentDirectional.bottomStart,
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(decoration: _tint(colors, 1)),
                    ),
                    if (picture != null) ...[
                      Positioned.fill(
                        child: Transform.scale(
                          scale: 1 + 0.07 * motion,
                          child: picture,
                        ),
                      ),
                      // The card's colour over the photo, so the three cards still read as a
                      // set. It thins on hover to show more of the place.
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: _tint(colors, 0.62 - 0.2 * value),
                        ),
                      ),
                    ],
                    // A shade under the small label at the top and the text at the foot, so
                    // white reads on any colour or picture; deeper on hover, to make up for
                    // the thinner colour.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0, 0.14, 0.4, 0.75, 1],
                            colors: [
                              Colors.black.withValues(
                                alpha: labelShade + 0.12 * value,
                              ),
                              Colors.black.withValues(
                                alpha: labelShade + 0.12 * value,
                              ),
                              Colors.black.withValues(alpha: 0.04),
                              Colors.black.withValues(
                                alpha: 0.26 + 0.1 * value,
                              ),
                              Colors.black.withValues(
                                alpha: 0.42 + 0.1 * value,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(top: -70, right: -70, child: rings),
                    // The kicker pinned to the top; the rest sits at the foot, however tall
                    // the card.
                    Positioned(top: 30, left: 30, right: 30, child: top),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        30,
                        30 + MediaQuery.textScalerOf(context).scale(40) + 48,
                        30,
                        30,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ...words,
                          IconButton(
                            onPressed: onLink,
                            tooltip: linkLabel,
                            style: IconButton.styleFrom(
                              backgroundColor: landingOnPhoto.withValues(
                                alpha: 0.22 + 0.78 * value,
                              ),
                              foregroundColor: Color.lerp(
                                landingOnPhoto,
                                ink,
                                value,
                              ),
                              overlayColor: Colors.transparent,
                              minimumSize: const Size(48, 48),
                              animationDuration: Duration.zero,
                            ),
                            icon: Transform.translate(
                              offset: Offset(3 * motion, 0),
                              child: const Icon(Icons.arrow_forward),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static BoxDecoration _tint(List<Color> colors, double alpha) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [for (final color in colors) color.withValues(alpha: alpha)],
    ),
  );
}
