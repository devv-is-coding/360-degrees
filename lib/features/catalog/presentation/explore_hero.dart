import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/app/theme/app_typography.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_search.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_slides.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/brand_bar.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:dgte_degrees/shared/widgets/status_bar_shade.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The top of Explore: the agency, what it offers and the search field, over [photos] of its own
/// trips, one after another, or a plain colour without any. They run on behind the status bar,
/// [statusBar] high; the words stay below it.
class ExploreHero extends StatelessWidget {
  const ExploreHero({
    required this.photos,
    required this.query,
    required this.statusBar,
    required this.onSearch,
    required this.onFilter,
    super.key,
  });

  final List<Uri> photos;
  final ListingQuery query;
  final double statusBar;

  /// Gets the words to look for, or null for none.
  final ValueChanged<String?> onSearch;
  final VoidCallback onFilter;

  /// Keeps the words off the end, where the photo is clear.
  static const _clear = EdgeInsetsDirectional.only(end: 72);

  static const _corners = BorderRadius.vertical(
    bottom: Radius.circular(appSheetRadius),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final heading = text.displaySmall?.copyWith(color: onPhoto);
    final bars =
        theme.appBarTheme.systemOverlayStyle ?? const SystemUiOverlayStyle();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          top: -statusBar,
          child: AnnotatedRegion(
            value: bars.copyWith(
              statusBarBrightness: Brightness.dark,
              statusBarIconBrightness: Brightness.light,
            ),
            child: ClipRRect(
              borderRadius: _corners,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PhotoSlides(
                    photos: photos,
                    placeholder: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: AppPalette.of(context).sea,
                        ),
                      ),
                    ),
                  ),
                  const _Shade(),
                ],
              ),
            ),
          ),
        ),
        ContentWidth(
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const BrandBar(color: onPhoto),
                const SizedBox(height: 28),
                Padding(
                  padding: _clear,
                  child: Semantics(
                    header: true,
                    child: LargeHeading(
                      child: Text.rich(
                        TextSpan(
                          text: '${l10n.exploreTitle} ',
                          children: [
                            TextSpan(
                              text: l10n.exploreTitleEnd,
                              style: TextStyle(
                                color: AppPalette.of(context).mustard,
                              ),
                            ),
                          ],
                        ),
                        style: heading,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: _clear,
                  child: Text(
                    l10n.exploreIntro,
                    style: text.bodyLarge?.copyWith(color: onPhoto),
                  ),
                ),
                const SizedBox(height: 24),
                ExploreSearch(
                  query: query,
                  onSearch: onSearch,
                  onFilter: onFilter,
                ),
              ],
            ),
          ),
        ),
        if (statusBar > 0)
          Positioned.fill(
            top: -statusBar,
            child: StatusBarShade(
              height: statusBar,
              color: AppPalette.dark.paper,
              borderRadius: _corners,
            ),
          ),
      ],
    );
  }
}

/// Navy over the photo, deepest at the start where the words are, so white reads on any
/// picture, and clear at the end where the photo shows.
class _Shade extends StatelessWidget {
  const _Shade();

  @override
  Widget build(BuildContext context) {
    final navy = AppPalette.dark.paper;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.centerStart,
          end: AlignmentDirectional.centerEnd,
          stops: const [0, 0.6, 1],
          colors: [
            navy.withValues(alpha: 0.8),
            navy.withValues(alpha: 0.6),
            navy.withValues(alpha: 0.05),
          ],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0, 0.3, 0.6, 1],
            colors: [
              navy.withValues(alpha: 0.4),
              navy.withValues(alpha: 0.1),
              navy.withValues(alpha: 0.3),
              navy.withValues(alpha: 0.75),
            ],
          ),
        ),
      ),
    );
  }
}
