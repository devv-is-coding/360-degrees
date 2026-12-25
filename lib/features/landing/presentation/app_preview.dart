import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/app/theme/app_component_themes.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/catalog/data/featured_photos.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_hero.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_card.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_sort_button.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_type_chips.dart';
import 'package:dgte_degrees/features/home/presentation/home_tab_label.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:dgte_degrees/shared/widgets/list_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The app's Explore tab as it opens, drawn by the app's own widgets with the agency's real
/// [tours], so the picture never differs from the app people install. Without tours, the app's
/// opening screen. Only to look at: nothing in it can be pressed, reached by the keyboard or
/// read by a screen reader.
class AppPreview extends ConsumerWidget {
  const AppPreview({required this.tours, super.key});

  /// The screen of a common phone, in logical pixels. The widgets in it lay out as on one.
  static const Size size = Size(375, 783);

  static const double _statusBar = 32;

  /// The room a phone keeps under the bottom bar, for swiping: it lifts the tabs clear of the
  /// display's round corners.
  static const _swipeBar = EdgeInsets.only(bottom: 20);

  /// More would be under the bottom bar.
  static const int _mostCards = 2;

  static const _query = ListingQuery(type: ListingType.tour);

  final List<ListingSummary> tours;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider).value;
    return ExcludeSemantics(
      child: ExcludeFocus(
        child: IgnorePointer(
          child: SizedBox.fromSize(
            size: size,
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                size: size,
                padding: _swipeBar,
                viewPadding: _swipeBar,
                textScaler: TextScaler.noScaling,
              ),
              child: Theme(
                data: withAppComponents(Theme.of(context)),
                child: tours.isEmpty || config == null
                    ? _Opening(size: size.width * 0.4)
                    : _Explore(
                        tours: tours,
                        tabs: [
                          for (final tab in AppRoute.homeTabs)
                            if (isTabAvailable(tab, config)) tab,
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Explore extends StatelessWidget {
  const _Explore({required this.tours, required this.tabs});

  final List<ListingSummary> tours;
  final List<AppRoute> tabs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: AppPreview._statusBar),
        child: ListView(
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          // The photo runs on behind the status bar.
          clipBehavior: Clip.none,
          children: [
            ExploreHero(
              photos: featuredPhotos(tours),
              query: AppPreview._query,
              statusBar: AppPreview._statusBar,
              onSearch: (_) {},
              onFilter: () {},
            ),
            ListingTypeChips(
              selected: AppPreview._query.type,
              onSelected: (_) {},
            ),
            ListHeading(
              l10n.catalogTours,
              action: ListingSortButton(
                query: AppPreview._query,
                onSelected: (_) {},
              ),
            ),
            for (final tour in tours.take(AppPreview._mostCards))
              ContentWidth(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ListingCard(listing: tour, onTap: () {}),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: tabs.length < 2
          ? null
          : DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: scheme.outlineVariant)),
              ),
              child: NavigationBar(
                destinations: [
                  for (final tab in tabs)
                    NavigationDestination(
                      icon: Icon(homeTabIcon(tab)),
                      selectedIcon: Icon(homeTabIcon(tab, isShown: true)),
                      label: homeTabLabel(tab, l10n),
                    ),
                ],
              ),
            ),
    );
  }
}

/// The logo on the agency's colour, as the app opens.
class _Opening extends ConsumerWidget {
  const _Opening({required this.size});

  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ColoredBox(
    color: Theme.of(context).colorScheme.surface,
    child: Center(
      child: AgencyLogo(
        branding:
            ref.watch(appConfigProvider).value?.branding ?? builtInBranding,
        size: size,
      ),
    ),
  );
}
