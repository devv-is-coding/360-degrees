import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_palette.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_theme.dart';
import 'package:material_ui/material_ui.dart';

/// A drawing of the app on a phone, tilted, for the install section: the agency's name, a
/// real [photo] from the catalogue (a sun over warm bands without one), and the app's
/// opening line. A decoration: screen readers skip it.
class PhoneMockup extends StatelessWidget {
  const PhoneMockup({
    required this.agencyName,
    required this.title,
    required this.button,
    this.photo,
    super.key,
  });

  final String agencyName;
  final String title;
  final String button;
  final Uri? photo;

  @override
  Widget build(BuildContext context) {
    final palette = LandingPalette.of(context);
    final text = Theme.of(context).textTheme;
    final photo = this.photo;
    return ExcludeSemantics(
      child: Transform.rotate(
        angle: 0.21,
        child: Container(
          width: 270,
          height: 540,
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: palette.ink,
            borderRadius: BorderRadius.circular(44),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 50,
                offset: const Offset(10, 30),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 11,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (photo != null)
                        ListingPhoto(url: photo)
                      else ...[
                        ColoredBox(color: palette.mustard),
                        Align(
                          alignment: const Alignment(0, 0.15),
                          child: FractionallySizedBox(
                            heightFactor: 0.38,
                            widthFactor: 1,
                            child: ColoredBox(color: palette.wheat),
                          ),
                        ),
                        Align(
                          alignment: const Alignment(1.4, 0.55),
                          child: SizedBox.square(
                            dimension: 120,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: palette.wheat,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ],
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 26, 22, 0),
                        child: Text(
                          agencyName.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textScaler: TextScaler.noScaling,
                          style: text.labelSmall?.copyWith(
                            color: landingOnPhoto,
                            letterSpacing: 1.6,
                            fontWeight: FontWeight.w600,
                            shadows: const [
                              Shadow(color: Colors.black38, blurRadius: 6),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 10,
                  child: ColoredBox(
                    color: palette.sea.first,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            textScaler: TextScaler.noScaling,
                            style: landingAccent(text.headlineMedium)
                                ?.copyWith(color: landingOnPhoto),
                          ),
                          const SizedBox(height: 16),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: palette.ink,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      button,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textScaler: TextScaler.noScaling,
                                      style: text.labelMedium?.copyWith(
                                        color: landingOnPhoto,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.arrow_forward,
                                    size: 14,
                                    color: landingOnPhoto,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
