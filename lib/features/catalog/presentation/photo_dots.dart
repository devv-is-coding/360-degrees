import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/photo_badge.dart';
import 'package:material_ui/material_ui.dart';

/// Which of [count] photos is showing: a dot for each, or numbers when they are too many for
/// dots.
class PhotoDots extends StatelessWidget {
  const PhotoDots({required this.index, required this.count, super.key});

  static const int _mostDots = 8;

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)
        .listingPhotoCount(index + 1, count);
    if (count > _mostDots) return PhotoBadge(child: Text(label));
    return Semantics(
      label: label,
      child: PhotoBadge(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            for (var dot = 0; dot < count; dot++)
              Icon(
                dot == index ? Icons.circle : Icons.circle_outlined,
                size: 10,
                color: onPhoto,
              ),
          ],
        ),
      ),
    );
  }
}
