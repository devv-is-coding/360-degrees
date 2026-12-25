import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/core/app_config/feature.dart';
import 'package:dgte_degrees/features/catalog/data/featured_photos.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/newest_of_each_type_provider.dart';
import 'package:dgte_degrees/features/landing/data/built_in_contacts_provider.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase_provider.dart';
import 'package:dgte_degrees/features/landing/data/newest_tours_provider.dart';
import 'package:dgte_degrees/features/landing/data/next_departure_provider.dart';
import 'package:dgte_degrees/features/landing/data/review_summary.dart';
import 'package:dgte_degrees/features/landing/presentation/about_section.dart';
import 'package:dgte_degrees/features/landing/presentation/book_with_us_section.dart';
import 'package:dgte_degrees/features/landing/presentation/install_section.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_footer.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_header.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_hero.dart';
import 'package:dgte_degrees/features/landing/presentation/review_quote_section.dart';
import 'package:dgte_degrees/features/landing/presentation/smooth_scroll_controller.dart';
import 'package:dgte_degrees/features/landing/presentation/trips_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The landing page: an advert for the app, aimed at installs. No sign-in, no booking.
///
/// Until `app-config` loads, or when it cannot, the page shows its built-in branding and
/// copy, the benefits of a catalogue-and-bookings plan, and the three trip cards as coloured
/// boxes: it never shows listings, photos, ratings or reviews it could not load.
class LandingPage extends ConsumerStatefulWidget {
  const LandingPage({super.key});

  @override
  ConsumerState<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends ConsumerState<LandingPage> {
  /// The plan the page assumes when it does not know the agency's.
  static const Set<Feature> _assumedFeatures = {
    Feature.catalog,
    Feature.bookings,
  };

  final SmoothScrollController _scroll = SmoothScrollController();
  final GlobalKey _tripsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _installKey = GlobalKey();
  final GlobalKey _bookKey = GlobalKey();

  /// Whether the sections under the hero are built yet. The first frame draws only the top of
  /// the page, so it shows sooner on a slow phone; the rest follows in the next one.
  bool _belowTheFold = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _belowTheFold = true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scroll.glide = !MediaQuery.disableAnimationsOf(context);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: _scroll.glide
          ? const Duration(milliseconds: 800)
          : Duration.zero,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider).value;
    final branding = config?.branding ?? builtInBranding;
    final showListings = config?.hasFeature(Feature.catalog) ?? false;
    final listings = showListings
        ? ref.watch(newestOfEachTypeProvider).value ?? const <ListingSummary>[]
        : const <ListingSummary>[];
    final showcase = showListings
        ? ref.watch(landingShowcaseProvider).value ??
              LandingShowcase.fromListings(listings)
        : const LandingShowcase(photos: [], review: null);
    final newest = showListings ? ref.watch(newestToursProvider) : null;
    final tours = newest?.value ?? const <ListingSummary>[];
    final features = config?.features ?? _assumedFeatures;
    final showTrips = features.contains(Feature.catalog);
    final contacts = ref
        .watch(builtInContactsProvider)
        .withConfig(config?.contacts);
    final canBook = !contacts.isEmpty;
    final foundedYear = config?.agency.openedYear ?? currentAgency.openedYear;
    final l10n = AppLocalizations.of(context);
    void lead() => _scrollTo(canBook ? _bookKey : _installKey);
    final leadLabel = canBook
        ? l10n.landingBookTitle
        : l10n.landingListingsFooterLink;
    final review = showcase.review;

    return Scaffold(
      body: SingleChildScrollView(
        controller: _scroll,
        // One group for screen readers, so a step of the scroll moves the group instead of
        // every item in it: on the web, each of those is an element of its own to lay out again.
        child: Semantics(
          container: true,
          explicitChildNodes: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // Each section on its own layer: scrolling then only moves them. Without that, every
            // step of the scroll would draw the whole page again.
            children: [
              for (final section in [
                LandingHeader(
                  branding: branding,
                  actionLabel: canBook
                      ? l10n.landingBookWithUs
                      : l10n.landingGetTheApp,
                  onAction: lead,
                ),
                LandingHero(
                  branding: branding,
                  foundedYear: foundedYear,
                  reviews: summarizeReviews(listings),
                  // The trips below have photos too, should the tours not load.
                  photos: featuredPhotos(
                    newest?.hasError ?? false ? listings : tours,
                  ),
                  nextDeparture: showListings
                      ? ref.watch(nextDepartureProvider).value
                      : null,
                  primaryLabel: l10n.landingGetTheApp,
                  onPrimary: () => _scrollTo(_installKey),
                  secondaryLabel: showTrips
                      ? l10n.landingSeeTheTrips
                      : l10n.landingMeetUs,
                  onSecondary: () =>
                      _scrollTo(showTrips ? _tripsKey : _aboutKey),
                ),
                if (_belowTheFold) ...[
                  if (showTrips)
                    KeyedSubtree(
                      key: _tripsKey,
                      child: TripsSection(
                        listings: listings,
                        photos: showcase.photos,
                        linkLabel: leadLabel,
                        onLink: lead,
                      ),
                    ),
                  KeyedSubtree(
                    key: _aboutKey,
                    child: AboutSection(
                      branding: branding,
                      features: features,
                      linkLabel: leadLabel,
                      onLink: lead,
                    ),
                  ),
                  if (review != null) ReviewQuoteSection(review: review),
                  if (canBook)
                    KeyedSubtree(
                      key: _bookKey,
                      child: BookWithUsSection(
                        agencyName: branding.displayName,
                        contacts: contacts,
                      ),
                    ),
                  KeyedSubtree(
                    key: _installKey,
                    child: InstallSection(
                      agencyName: branding.displayName,
                      photo: showcase.photos.isEmpty
                          ? null
                          : showcase.photos.first.url,
                    ),
                  ),
                  LandingFooter(
                    agencyName: branding.displayName,
                    foundedYear: foundedYear,
                    contacts: config?.contacts,
                  ),
                ],
              ])
                RepaintBoundary(child: section),
            ],
          ),
        ),
      ),
    );
  }
}
