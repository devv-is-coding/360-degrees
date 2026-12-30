import 'dart:io';

import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/newest_of_each_type_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/explore_hero.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_slides.dart';
import 'package:dgte_degrees/features/landing/data/app_download_provider.dart';
import 'package:dgte_degrees/features/landing/data/built_in_contacts_provider.dart';
import 'package:dgte_degrees/features/landing/data/landing_contacts.dart';
import 'package:dgte_degrees/features/landing/data/landing_photo.dart';
import 'package:dgte_degrees/features/landing/data/landing_review.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase_provider.dart';
import 'package:dgte_degrees/features/landing/data/newest_tours_provider.dart';
import 'package:dgte_degrees/features/landing/data/next_departure_provider.dart';
import 'package:dgte_degrees/features/landing/data/uptodown_page_provider.dart';
import 'package:dgte_degrees/features/landing/presentation/about_section.dart';
import 'package:dgte_degrees/features/landing/presentation/book_with_us_section.dart';
import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:dgte_degrees/features/landing/presentation/hover_underline.dart';
import 'package:dgte_degrees/features/landing/presentation/install_section.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_app.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_footer.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_header.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_hero.dart';
import 'package:dgte_degrees/features/landing/presentation/landing_layout.dart';
import 'package:dgte_degrees/features/landing/presentation/logo_orbit.dart';
import 'package:dgte_degrees/features/landing/presentation/phone_mockup.dart';
import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:dgte_degrees/features/landing/presentation/trip_card.dart';
import 'package:dgte_degrees/features/landing/presentation/trips_section.dart';
import 'package:dgte_degrees/l10n/agency_texts_en.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/app_config_fixture.dart';
import '../../../support/fixtures.dart';

ListingSummary _listing(
  String slug, {
  String? name,
  Map<String, Object?> changes = const {},
}) => ListingSummary.fromJson({
  ...fixture('catalog/listing.json')! as Map<String, Object?>,
  'slug': slug,
  'name': name ?? 'Trip $slug',
  'image_url': null,
  // No dates unless a test sets them, so no listing is the next departure by chance.
  'departs_on': null,
  'returns_on': null,
  ...changes,
});

AppConfig _config([Map<String, Object?> changes = const {}]) =>
    AppConfig.fromJson(appConfigDataWith(changes));

AppConfig _configWithoutContacts() => _config({
  'features': _allFeatures,
  'contacts': {'email': null, 'phone': null},
});

const _allFeatures = [
  'catalog',
  'bookings',
  'stripe_payments',
  'chat',
  'qr_check_in',
];

/// A date [days] from today, as the API writes dates.
String _inDays(int days) {
  final day = DateTime.now().add(Duration(days: days));
  String two(int n) => n.toString().padLeft(2, '0');
  return '${day.year}-${two(day.month)}-${two(day.day)}';
}

/// Finds a two-line heading by its first line.
Finder _heading(String firstLine) =>
    find.textContaining(firstLine, findRichText: true);

void main() {
  late bool listingsRead;
  late List<Uri> launched;

  setUp(() {
    listingsRead = false;
    launched = [];
  });

  Future<void> pumpLanding(
    WidgetTester tester, {
    Future<AppConfig> Function()? config,
    Future<List<ListingSummary>> Function()? listings,
    Future<LandingShowcase> Function(List<ListingSummary> listings)? showcase,
    ListingSummary? departure,
    Future<List<ListingSummary>> Function()? tours,
    Uri? download,
    Uri? uptodown,
    LandingContacts builtInContacts = const LandingContacts(),
    Size size = const Size(1440, 7000),
    bool motion = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // The rings echo for ever, so the page never settles while motion is allowed: by default
    // the tests ask for reduced motion, as some visitors do.
    if (!motion) {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWith(
            (ref) =>
                (config ?? () async => _config({'features': _allFeatures}))(),
          ),
          newestOfEachTypeProvider.overrideWith((ref) {
            listingsRead = true;
            return (listings ?? () async => <ListingSummary>[])();
          }),
          // By default each listing has only its main picture and no reviews, as before its
          // page loads.
          landingShowcaseProvider.overrideWith((ref) async {
            final shown = await ref.watch(newestOfEachTypeProvider.future);
            return (showcase ?? (l) async => LandingShowcase.fromListings(l))(
              shown,
            );
          }),
          nextDepartureProvider.overrideWith((ref) async => departure),
          newestToursProvider.overrideWith(
            (ref) => (tours ?? () async => <ListingSummary>[])(),
          ),
          appDownloadProvider.overrideWithValue(download),
          uptodownPageProvider.overrideWithValue(uptodown),
          builtInContactsProvider.overrideWithValue(builtInContacts),
          linkLauncherProvider.overrideWithValue((uri) async {
            launched.add(uri);
            return true;
          }),
        ],
        child: const LandingApp(),
      ),
    );
    if (motion) {
      // Let the data load, then a few frames of the echo.
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    } else {
      await tester.pumpAndSettle();
    }
  }

  Finder headerButton(String label) => find.descendant(
    of: find.byType(LandingHeader),
    matching: find.widgetWithText(FilledButton, label),
  );

  Finder heroButton(String label) => find.descendant(
    of: find.byType(LandingHero),
    matching: find.widgetWithText(FilledButton, label),
  );

  Finder bookTitle() => find.descendant(
    of: find.byType(BookWithUsSection),
    matching: find.text('Book with us now'),
  );

  testWidgets('shows display name from app-config', (tester) async {
    await pumpLanding(tester);

    expect(find.text('Dumaguete Tours'), findsWidgets);
    expect(
      find.text(AgencyTextsEn().landingHeroBody('Dumaguete Tours')),
      findsOneWidget,
    );
    expect(_heading('See the world'), findsOneWidget);
  });

  testWidgets('app-config failure shows the built-in branding and copy', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async =>
          throw const ApiUnexpected(status: 500, message: 'Server Error'),
    );

    expect(find.text(currentAgency.name), findsWidgets);
    expect(_heading('See the world'), findsOneWidget);
    expect(find.text('Browse every trip'), findsOneWidget);
    expect(find.text('Book in minutes'), findsOneWidget);
    expect(
      find.text('See what you owe in the app and settle it at the agency.'),
      findsOneWidget,
    );
    expect(find.text('Talk to the agency'), findsNothing);
    // No pictures from the API: the three cards stay, as coloured boxes.
    expect(find.byType(TripCard), findsNWidgets(3));
    expect(find.byType(ListingPhoto), findsNothing);
    expect(listingsRead, isFalse);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme!.colorScheme.primary, currentAgency.primaryColor);
  });

  testWidgets(
    'a card for each kind the agency sells, on a real photo but for visas',
    (tester) async {
      final tour = _listing('a');
      final hotel = _listing('b', changes: {'type': 'hotel'});
      final visa = _listing('c', changes: {'type': 'visa'});
      LandingPhoto photo(ListingSummary listing) => LandingPhoto(
        url: Uri.parse('https://img.example.com/${listing.slug}.jpg'),
        description: null,
        listing: listing,
      );
      await pumpLanding(
        tester,
        listings: () async => [tour, hotel, visa],
        showcase: (_) async => LandingShowcase(
          photos: [photo(tour), photo(hotel), photo(visa)],
          review: null,
        ),
      );

      Finder card(String title) =>
          find.ancestor(of: find.text(title), matching: find.byType(TripCard));
      for (final (title, slug) in [('Tours', 'a'), ('Hotel stays', 'b')]) {
        expect(card(title), findsOneWidget);
        final image = tester.widget<ListingPhoto>(
          find.descendant(of: card(title), matching: find.byType(ListingPhoto)),
        );
        expect('${image.url}', 'https://img.example.com/$slug.jpg');
      }
      expect(card('Visa services'), findsOneWidget);
      expect(
        find.descendant(
          of: card('Visa services'),
          matching: find.byType(ListingPhoto),
        ),
        findsNothing,
      );
      // The cards name the kinds; no listing price stands for a whole kind.
      expect(find.text('from ₱1,299.00'), findsNothing);
    },
  );

  testWidgets('a kind with no picture is a coloured box', (tester) async {
    await pumpLanding(
      tester,
      listings: () async => [
        _listing('a', changes: {'image_url': 'https://img.example.com/a.jpg'}),
        // A listing without a picture; and no hotel at all.
        _listing('c', changes: {'type': 'visa'}),
      ],
    );

    expect(find.byType(TripCard), findsNWidgets(3));
    expect(find.text('Tours'), findsOneWidget);
    expect(find.text('Hotel stays'), findsOneWidget);
    expect(find.text('Visa services'), findsOneWidget);
    expect(_networkImages(tester).toSet(), {'https://img.example.com/a.jpg'});
  });

  testWidgets('a card whose photo fails to load keeps its colour only', (
    tester,
  ) async {
    // Every network image fails in widget tests.
    await pumpLanding(
      tester,
      listings: () async => [
        _listing('a', changes: {'image_url': 'https://img.example.com/a.jpg'}),
      ],
    );

    final card = find.byType(TripCard).first;
    expect(
      find.descendant(of: card, matching: find.byType(ListingPhoto)),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: card,
        matching: find.byIcon(Icons.landscape_outlined),
      ),
      findsNothing,
    );
  });

  testWidgets('the hero shows the real average rating of the listings', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      listings: () async => [
        _listing('a'),
        _listing(
          'b',
          changes: {
            'rating': {'average': 3.5, 'count': 4},
          },
        ),
      ],
    );

    // (4.5 × 12 + 3.5 × 4) / 16 = 4.25
    expect(find.text('4.3'), findsOneWidget);
    expect(find.text('from 16 reviews'), findsOneWidget);
  });

  testWidgets('without reviews the hero shows no rating', (tester) async {
    await pumpLanding(
      tester,
      listings: () async => [
        _listing(
          'a',
          changes: {
            'rating': {'average': null, 'count': 0},
          },
        ),
      ],
    );

    expect(find.textContaining('review'), findsNothing);
    expect(find.byIcon(Icons.star_rounded), findsNothing);
  });

  testWidgets('listings failure leaves the three cards as coloured boxes', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      listings: () async => throw const ApiNetworkFailure('offline'),
    );

    expect(find.byType(TripCard), findsNWidgets(3));
    expect(find.byType(ListingPhoto), findsNothing);
    expect(_heading('The world is'), findsOneWidget);
  });

  testWidgets('empty listings leave the three cards as coloured boxes', (
    tester,
  ) async {
    await pumpLanding(tester, listings: () async => []);

    expect(find.byType(TripCard), findsNWidgets(3));
    expect(find.byType(ListingPhoto), findsNothing);
    expect(find.text('See the trips'), findsOneWidget);
  });

  testWidgets(
    'missing catalog feature hides listings and makes no listings request',
    (tester) async {
      await pumpLanding(
        tester,
        config: () async => _config({
          'features': ['bookings'],
        }),
        listings: () async => [_listing('a')],
      );

      expect(find.byType(TripsSection), findsNothing);
      expect(find.text('Meet the agency'), findsOneWidget);
      expect(find.text('See the trips'), findsNothing);
      expect(find.text('Browse every trip'), findsNothing);
      expect(listingsRead, isFalse);
    },
  );

  testWidgets('benefits follow the plan', (tester) async {
    await pumpLanding(tester);

    expect(find.text('Talk to the agency'), findsOneWidget);
    expect(find.text('Check in with a QR code'), findsOneWidget);
    expect(
      find.text('Pay securely by card, or settle the balance at the agency.'),
      findsOneWidget,
    );
  });

  testWidgets('the next departure card names the trip that leaves next', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      listings: () async => [_listing('newest')],
      departure: _listing('soon', changes: {'departs_on': '2027-03-10'}),
    );

    expect(find.text('Next departure'), findsOneWidget);
    expect(find.text('Trip soon'), findsOneWidget);
    expect(find.text('10 Mar 2027'), findsOneWidget);
  });

  testWidgets('no upcoming departure means no departure card', (tester) async {
    await pumpLanding(tester, listings: () async => [_listing('a')]);

    expect(find.text('Next departure'), findsNothing);
  });

  testWidgets('each trip card shows its listing first photo', (tester) async {
    final a = _listing('a');
    final b = _listing('b', changes: {'type': 'hotel'});
    LandingPhoto photo(String name, ListingSummary listing) => LandingPhoto(
      url: Uri.parse('https://img.example.com/$name.jpg'),
      description: null,
      listing: listing,
    );
    await pumpLanding(
      tester,
      listings: () async => [a, b],
      showcase: (_) async => LandingShowcase(
        photos: [photo('a1', a), photo('a2', a), photo('b1', b)],
        review: null,
      ),
    );

    expect(_networkImages(tester).toSet(), {
      'https://img.example.com/a1.jpg',
      'https://img.example.com/b1.jpg',
    });
  });

  testWidgets('photos that fail to load fall back to the main pictures', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      listings: () async => [
        _listing('a', changes: {'image_url': 'https://img.example.com/a.jpg'}),
      ],
      showcase: (_) async => throw const ApiNetworkFailure('offline'),
    );

    expect(_networkImages(tester).toSet(), {'https://img.example.com/a.jpg'});
  });

  testWidgets('a real review is quoted with who wrote it and its stars', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final a = _listing('a');
    await pumpLanding(
      tester,
      listings: () async => [a],
      showcase: (_) async => LandingShowcase(
        photos: const [],
        review: LandingReview(
          listing: a,
          review: ListingReview(
            customerName: 'Ana Cruz',
            rating: 5,
            title: null,
            content: 'We swam with three turtles.',
            createdAt: DateTime.utc(2026, 11, 2),
          ),
        ),
      ),
    );

    expect(find.text('“We swam with three turtles.”'), findsOneWidget);
    expect(find.text('Ana Cruz'), findsOneWidget);
    expect(find.text('Reviewed Trip a'), findsOneWidget);
    expect(find.bySemanticsLabel('Rated 5 out of 5'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('without a review there is no quote', (tester) async {
    await pumpLanding(tester, listings: () async => [_listing('a')]);

    expect(find.byIcon(Icons.format_quote_rounded), findsNothing);
  });

  testWidgets('the founding year shows, with no years badge', (tester) async {
    await pumpLanding(tester);

    expect(find.text('SINCE 2004 · MADE FOR THE JOURNEY'), findsOneWidget);
    expect(find.textContaining('years of going places'), findsNothing);
    expect(find.text('${DateTime.now().year - 2004}'), findsNothing);
  });

  testWidgets(
    'the app is coming soon, for Android only, and no store is named',
    (tester) async {
      await pumpLanding(tester);

      expect(find.text('Coming soon on'), findsWidgets);
      final badge = find.ancestor(
        of: find.text('Android').first,
        matching: find.byType(OutlinedButton),
      );
      expect(tester.widget<OutlinedButton>(badge).onPressed, isNull);
      for (final name in ['Google Play', 'App Store', 'iPhone']) {
        expect(find.textContaining(name), findsNothing);
      }
      expect(launched, isEmpty);
    },
  );

  testWidgets('tapping a coming soon badge says it is not out yet', (
    tester,
  ) async {
    await pumpLanding(tester);

    await tester.tap(find.text('Android').first);
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text("Coming soon. The app isn't out yet."), findsOneWidget);
    expect(launched, isEmpty);
  });

  testWidgets('the hero, trip cards and install rings echo', (tester) async {
    await pumpLanding(tester, listings: () async => [_listing('a')]);

    Finder ringsIn(Type section) => find.descendant(
      of: find.byType(section),
      matching: find.byType(EchoRings),
    );
    expect(ringsIn(LogoOrbit), findsOneWidget);
    expect(ringsIn(TripCard), findsNWidgets(3));
    expect(ringsIn(InstallSection), findsNWidgets(2));
  });

  testWidgets('with motion allowed the rings keep moving', (tester) async {
    await pumpLanding(tester, motion: true);

    // Once the sections on screen have eased in, only the rings still move.
    await tester.pump(const Duration(seconds: 2));
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.binding.delayed(const Duration(milliseconds: 100));
    expect(tester.binding.hasScheduledFrame, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the sections below the hero ease in as they are scrolled to', (
    tester,
  ) async {
    final a = _listing('a');
    await pumpLanding(
      tester,
      motion: true,
      size: const Size(1280, 800),
      listings: () async => [a],
      showcase: (_) async => LandingShowcase(
        photos: const [],
        review: LandingReview(
          listing: a,
          review: const ListingReview(
            customerName: 'Ana Cruz',
            rating: 5,
            title: null,
            content: 'We swam with three turtles.',
            createdAt: null,
          ),
        ),
      ),
    );

    double opacityOf(Finder inside) => tester
        .widget<FadeTransition>(
          find
              .descendant(
                of: find
                    .ancestor(of: inside, matching: find.byType(ScrollReveal))
                    .first,
                matching: find.byType(FadeTransition),
              )
              .first,
        )
        .opacity
        .value;
    final sections = [
      _heading("There's a whole"),
      find.text('Tours'),
      _heading('Travel more'),
      find.text('Ana Cruz'),
      bookTitle(),
      _heading('The world is'),
    ];
    // The hero is there from the start.
    expect(
      find.ancestor(
        of: _heading('See the world'),
        matching: find.byType(ScrollReveal),
      ),
      findsNothing,
    );
    for (final section in sections.skip(1)) {
      expect(opacityOf(section), 0);
    }
    for (final section in sections) {
      await tester.ensureVisible(section);
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(opacityOf(section), 1);
    }
  });

  /// Scrolls [target] to the middle of the window and lets it finish easing in.
  Future<void> show(WidgetTester tester, Finder target) async {
    await Scrollable.ensureVisible(tester.element(target), alignment: 0.5);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
  }

  /// Moves a mouse over [target] and lets the hover effect finish.
  Future<void> hover(WidgetTester tester, Finder target) async {
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(target));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('the about link has no underline until it is hovered', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _configWithoutContacts(),
      motion: true,
      size: const Size(1280, 800),
    );
    final link = find.text(AgencyTextsEn().landingListingsFooterLink);
    double underline() => tester
        .widget<HoverUnderline>(
          find.ancestor(of: link, matching: find.byType(HoverUnderline)),
        )
        .drawn;
    await show(tester, link);
    expect(underline(), 0);

    await hover(tester, link);

    expect(underline(), 1);
  });

  testWidgets('hovering see the trips fills only its circle', (tester) async {
    await pumpLanding(tester, motion: true, size: const Size(1280, 800));
    final label = find.text('See the trips');
    Color? circle() =>
        (tester
                    .widget<DecoratedBox>(
                      find
                          .ancestor(
                            of: find.byIcon(Icons.south).first,
                            matching: find.byType(DecoratedBox),
                          )
                          .first,
                    )
                    .decoration
                as BoxDecoration)
            .color;
    await show(tester, label);
    final primary = Theme.of(tester.element(label)).colorScheme.primary;
    expect(circle(), isNot(primary));

    await hover(tester, label);

    expect(circle(), primary);
    final button = tester.widget<TextButton>(
      find.ancestor(of: label, matching: find.byType(TextButton)),
    );
    expect(
      button.style!.overlayColor!.resolve({WidgetState.hovered}),
      Colors.transparent,
    );
  });

  testWidgets('a hovered trip card lifts and its photo zooms', (tester) async {
    await pumpLanding(
      tester,
      motion: true,
      size: const Size(1280, 800),
      listings: () async => [
        _listing('a', changes: {'image_url': 'https://img.example.com/a.jpg'}),
      ],
    );
    final title = find.text('Tours');
    await show(tester, title);
    final photo = find.descendant(
      of: find.byType(TripCard).first,
      matching: find.byType(ListingPhoto),
    );
    final restingTop = tester.getTopLeft(title).dy;
    final restingWidth = tester.getRect(photo).width;

    await hover(tester, title);

    expect(tester.getTopLeft(title).dy, closeTo(restingTop - 8, 0.1));
    expect(tester.getRect(photo).width, greaterThan(restingWidth));
  });

  testWidgets('with reduce motion a hovered card stays put', (tester) async {
    await pumpLanding(tester, size: const Size(1280, 800));
    final title = find.text('Tours');
    await show(tester, title);
    final resting = tester.getTopLeft(title).dy;

    await hover(tester, title);

    expect(tester.getTopLeft(title).dy, resting);
  });

  testWidgets('clicking anywhere on a trip card follows its arrow', (
    tester,
  ) async {
    await pumpLanding(tester, size: const Size(1280, 800));
    final title = find.text('Hotel stays');
    await tester.ensureVisible(title);
    await tester.pumpAndSettle();

    await tester.tap(title);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(bookTitle()).dy, inInclusiveRange(0, 800));
  });

  testWidgets('the mouse wheel glides, or jumps with reduce motion', (
    tester,
  ) async {
    Future<double> afterOneNotch({required bool motion}) async {
      await tester.pumpWidget(const SizedBox());
      await pumpLanding(tester, motion: motion, size: const Size(1280, 800));
      final pointer = TestPointer(1, PointerDeviceKind.mouse)
        ..hover(const Offset(640, 400));
      await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      return tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .pixels;
    }

    expect(await afterOneNotch(motion: true), inExclusiveRange(0, 120));
    expect(await afterOneNotch(motion: false), 120);
  });

  testWidgets('with reduce motion the page is still', (tester) async {
    await pumpLanding(tester);

    await tester.binding.delayed(const Duration(seconds: 1));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('the first frame draws only the top of the page', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWith((ref) async => _config()),
          newestOfEachTypeProvider.overrideWith((ref) async => []),
          landingShowcaseProvider.overrideWith(
            (ref) async => const LandingShowcase(photos: [], review: null),
          ),
          nextDepartureProvider.overrideWith((ref) async => null),
        ],
        child: const LandingApp(),
      ),
    );
    expect(find.byType(LandingHero), findsOneWidget);
    expect(find.byType(InstallSection), findsNothing);

    await tester.pump();
    expect(find.byType(InstallSection), findsOneWidget);
  });

  testWidgets('the phone header keeps its button on the logo row', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _configWithoutContacts(),
      size: const Size(390, 3000),
    );

    final logo = tester.getCenter(find.byType(AgencyLogo).first);
    final button = tester.getCenter(headerButton('Get the app'));
    expect((button.dy - logo.dy).abs(), lessThan(8));
  });

  testWidgets('the hero speaks in the agency\'s own words', (tester) async {
    await pumpLanding(
      tester,
      config: () async =>
          throw const ApiUnexpected(status: 500, message: 'Server Error'),
    );

    expect(
      find.text(AgencyTextsEn().landingHeroBody(currentAgency.name)),
      findsOneWidget,
    );
  });

  testWidgets('the badge opens the download once there is one', (tester) async {
    final app = Uri.parse('https://downloads.example.com/360-degrees.apk');
    await pumpLanding(tester, download: app);

    expect(find.text('Download for'), findsWidgets);
    await tester.tap(find.text('Android').first);
    expect(launched, [app]);
  });

  testWidgets('the app is also on Uptodown, when it is there', (tester) async {
    final app = Uri.parse('https://downloads.example.com/360-degrees.apk');
    final page = Uri.parse('https://sample.en.uptodown.com/android');
    await pumpLanding(tester, download: app);
    expect(find.text('Uptodown'), findsNothing);
    await tester.pumpWidget(const SizedBox());

    await pumpLanding(tester, download: app, uptodown: page);
    final button = find.text('Uptodown');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    expect(launched, [page]);
  });

  testWidgets('a download says how to install it; without one nothing does', (
    tester,
  ) async {
    final hint = find.textContaining('open the downloaded file');
    await pumpLanding(tester);
    expect(hint, findsNothing);
    await tester.pumpWidget(const SizedBox());

    await pumpLanding(
      tester,
      download: Uri.parse('https://downloads.example.com/360-degrees.apk'),
    );
    expect(
      find.descendant(of: find.byType(InstallSection), matching: hint),
      findsOneWidget,
    );
  });

  testWidgets('once the app is out, the page never says it is still to come', (
    tester,
  ) async {
    final page = currentAgency.downloadPage;
    if (page == null) return;
    final early = RegExp(
      r"\bsoon\b|isn't out|when it lands|is bringing",
      caseSensitive: false,
    );

    // With and without ways to reach the agency: some words show only in one of them.
    await pumpLanding(tester, download: Uri.parse(page));
    expect(find.textContaining(early), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await pumpLanding(
      tester,
      config: () async => _configWithoutContacts(),
      download: Uri.parse(page),
    );
    expect(find.textContaining(early), findsNothing);
    for (final file in ['web/index.html', 'web/manifest.json']) {
      expect(File(file).readAsStringSync(), isNot(contains('oming soon')));
    }
  });

  testWidgets('null logo shows the built-in logo', (tester) async {
    await pumpLanding(
      tester,
      config: () async => _config({
        'branding': {
          ...appConfigData()['branding']! as Map<String, Object?>,
          'logo_url': null,
        },
      }),
    );

    // Decoded at its shown size, the asset sits inside a ResizeImage.
    bool isAsset(ImageProvider<Object> image, String asset) => switch (image) {
      AssetImage(:final assetName) => assetName == asset,
      ResizeImage(:final imageProvider) => isAsset(imageProvider, asset),
      _ => false,
    };
    Finder images(String asset) =>
        find.byWidgetPredicate((w) => w is Image && isAsset(w.image, asset));
    // Small in the header; large in the hero, the about section and on the phone.
    expect(images(currentAgency.logo), findsOneWidget);
    expect(images(currentAgency.largeLogo), findsNWidgets(3));
  });

  group('the hero picture', () {
    final photos = [
      for (final name in ['a', 'b'])
        Uri.parse('https://img.example.com/$name.jpg'),
    ];
    final tours = [
      for (final photo in photos)
        _listing(
          'tour-${photo.pathSegments.last}',
          changes: {'type': 'tour', 'image_url': '$photo'},
        ),
    ];
    final slides = find.descendant(
      of: find.byType(LogoOrbit),
      matching: find.byType(PhotoSlides),
    );
    final logo = find.descendant(
      of: find.byType(LogoOrbit),
      matching: find.byType(AgencyLogo),
    );

    testWidgets('opens on the logo, then shows the trips in its circle', (
      tester,
    ) async {
      await pumpLanding(tester, tours: () async => tours);

      expect(logo, findsOneWidget);
      final shown = tester.widget<PhotoSlides>(slides);
      expect(shown.photos, photos);
      expect(shown.placeholderFirst, isTrue);
      expect(
        find.ancestor(of: slides, matching: find.byType(ClipOval)),
        findsOneWidget,
      );
      // Tall enough for the circle also once a wide picture is cut to it.
      expect(
        tester.getSize(slides).width,
        closeTo(tester.getSize(logo).width * 1.5, 0.01),
      );
      expect(tester.getSize(slides).height, tester.getSize(logo).height);
      expect(tester.getCenter(slides), tester.getCenter(logo));
    });

    testWidgets('shows the photos of the trips below when the tours fail to '
        'load', (tester) async {
      await pumpLanding(
        tester,
        listings: () async => [tours.first],
        tours: () async => throw const ApiNetworkFailure('offline'),
      );

      expect(tester.widget<PhotoSlides>(slides).photos, [photos.first]);
    });

    testWidgets('is only the logo when no photo loads', (tester) async {
      await pumpLanding(
        tester,
        tours: () async => throw const ApiNetworkFailure('offline'),
      );

      expect(logo, findsOneWidget);
      expect(slides, findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('asks for no photos when the plan has no catalogue', (
      tester,
    ) async {
      var asked = false;
      await pumpLanding(
        tester,
        config: () async => _config({
          'features': ['bookings'],
        }),
        tours: () async {
          asked = true;
          return tours;
        },
      );

      expect(asked, isFalse);
      expect(slides, findsNothing);
    });
  });

  group('the phone', () {
    final tour = _listing(
      'caves',
      name: 'Mabinay Caves Adventure',
      changes: {
        'type': 'tour',
        'image_url': 'https://img.example.com/caves.jpg',
      },
    );
    Finder onPhone(Finder finder) =>
        find.descendant(of: find.byType(PhoneMockup), matching: finder);

    testWidgets('shows the app\'s own Explore with the agency\'s tours', (
      tester,
    ) async {
      await pumpLanding(
        tester,
        tours: () async => [tour, _listing('b'), _listing('c')],
      );

      expect(onPhone(find.byType(ExploreHero)), findsOneWidget);
      expect(onPhone(find.text('Dumaguete Tours')), findsOneWidget);
      expect(onPhone(find.text('Mabinay Caves Adventure')), findsOneWidget);
      expect(onPhone(find.byType(NavigationBar)), findsOneWidget);
      expect(onPhone(find.text('Bookings')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('has no tab the plan leaves out', (tester) async {
      await pumpLanding(
        tester,
        config: () async => _config({
          'features': ['catalog'],
        }),
        tours: () async => [tour],
      );

      expect(onPhone(find.text('Explore')), findsOneWidget);
      expect(onPhone(find.text('Bookings')), findsNothing);
    });

    testWidgets('shows the logo, as the app opens, without tours', (
      tester,
    ) async {
      await pumpLanding(tester);

      expect(onPhone(find.byType(AgencyLogo)), findsOneWidget);
      expect(onPhone(find.byType(ExploreHero)), findsNothing);
    });

    testWidgets('is only to look at', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpLanding(tester, tours: () async => [tour]);

      expect(find.bySemanticsLabel('Mabinay Caves Adventure'), findsNothing);
      expect(onPhone(find.byType(TextField)).hitTestable(), findsNothing);
      semantics.dispose();
    });
  });

  testWidgets('contacts show as links', (tester) async {
    await pumpLanding(tester);

    expect(find.text('+63 35 123 4567'), findsOneWidget);
    await tester.tap(find.text('hello@example.com'));
    expect(launched, [Uri.parse('mailto:hello@example.com')]);
  });

  testWidgets('screen readers can activate the contact links', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpLanding(tester);

    for (final label in ['Email hello@example.com', 'Call +63 35 123 4567']) {
      // In the footer, and as a button in "Book with us now".
      final nodes = find.bySemanticsLabel(label);
      expect(nodes, findsWidgets);
      for (var i = 0; i < nodes.evaluate().length; i++) {
        final node = tester.getSemantics(nodes.at(i));
        expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      }
    }
    semantics.dispose();
  });

  testWidgets('the footer opens the privacy policy, with or without contacts', (
    tester,
  ) async {
    await pumpLanding(tester, config: () async => _configWithoutContacts());

    await tester.tap(find.widgetWithText(TextButton, 'Privacy policy'));
    expect(launched, [Uri.parse('${currentAgency.landingAddress}/privacy')]);
  });

  testWidgets('null contacts hide their rows', (tester) async {
    await pumpLanding(
      tester,
      config: () async => _config({
        'contacts': {'email': null, 'phone': null},
      }),
    );
    expect(find.text('hello@example.com'), findsNothing);
    expect(find.text('+63 35 123 4567'), findsNothing);
  });

  testWidgets('book with us shows the built-in details app-config lacks', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _configWithoutContacts(),
      builtInContacts: LandingContacts(
        messenger: Uri.parse('https://m.me/example'),
        address: 'Rizal Boulevard, Dumaguete City',
        hours: 'Mon–Sat, 8 AM – 5 PM',
      ),
    );

    expect(bookTitle(), findsOneWidget);
    expect(find.text('Rizal Boulevard, Dumaguete City'), findsOneWidget);
    expect(find.text('Mon–Sat, 8 AM – 5 PM'), findsOneWidget);
    await tester.tap(find.text('Message us on Messenger'));
    expect(launched, [Uri.parse('https://m.me/example')]);
  });

  testWidgets('book with us uses the details app-config sends', (tester) async {
    await pumpLanding(tester);

    expect(bookTitle(), findsOneWidget);
    expect(find.text('12 Rizal Boulevard, Dumaguete'), findsOneWidget);
    expect(find.text('Mon to Sat, 8 AM to 6 PM'), findsOneWidget);
    await tester.tap(find.text('Message us on Messenger'));
    expect(launched, [Uri.parse('https://m.me/dumaguete-tours')]);
  });

  testWidgets('the year the agency opened comes from app-config', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _config({
        'agency': {
          ...appConfigData()['agency']! as Map<String, Object?>,
          'opened_year': 2009,
        },
      }),
    );

    expect(find.text('SINCE 2009 · MADE FOR THE JOURNEY'), findsOneWidget);
    expect(find.textContaining('${currentAgency.openedYear}'), findsNothing);
  });

  testWidgets('without a year set, the page keeps the one on the logo', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _config({
        'agency': {
          ...appConfigData()['agency']! as Map<String, Object?>,
          'opened_year': null,
        },
      }),
    );

    expect(
      find.text('SINCE ${currentAgency.openedYear} · MADE FOR THE JOURNEY'),
      findsOneWidget,
    );
  });

  testWidgets('book with us uses the app-config phone and email', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      config: () async => _config({
        'contacts': {'email': 'hello@example.com', 'phone': '+63 35 123 4567'},
      }),
    );

    expect(bookTitle(), findsOneWidget);
    expect(find.text('Message us on Messenger'), findsNothing);
    await tester.tap(
      find.widgetWithText(OutlinedButton, 'Call +63 35 123 4567'),
    );
    expect(launched, [Uri.parse('tel:+63351234567')]);
  });

  testWidgets('book with us hides without any contact details', (tester) async {
    await pumpLanding(tester, config: () async => _configWithoutContacts());

    expect(find.byType(BookWithUsSection), findsNothing);
    expect(headerButton('Get the app'), findsOneWidget);
    expect(
      find.text(AgencyTextsEn().landingListingsFooterLink),
      findsOneWidget,
    );
  });

  testWidgets('the header and the about link lead to book with us', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      listings: () async => [_listing('a')],
      size: const Size(1280, 800),
    );
    expect(tester.getTopLeft(bookTitle()).dy, greaterThan(800));
    expect(find.widgetWithText(TextButton, 'Book with us now'), findsOneWidget);
    expect(find.text(AgencyTextsEn().landingListingsFooterLink), findsNothing);

    await tester.tap(headerButton('Book with us'));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(bookTitle()).dy, inInclusiveRange(0, 800));
  });

  testWidgets('a trip card arrow leads to book with us', (tester) async {
    await pumpLanding(
      tester,
      listings: () async => [_listing('a')],
      size: const Size(1280, 800),
    );
    expect(find.byTooltip('Book with us now'), findsNWidgets(3));
    final arrow = find.byTooltip('Book with us now').first;

    await tester.ensureVisible(arrow);
    await tester.pumpAndSettle();
    await tester.tap(arrow);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(bookTitle()).dy, inInclusiveRange(0, 800));
  });

  for (final (name, button) in [('header', 'header'), ('hero', 'hero')]) {
    testWidgets('the $name get the app button scrolls to install', (
      tester,
    ) async {
      await pumpLanding(
        tester,
        config: () async => _configWithoutContacts(),
        size: const Size(1280, 800),
      );
      final install = _heading('The world is');
      expect(tester.getTopLeft(install).dy, greaterThan(800));

      final target = button == 'header'
          ? headerButton('Get the app')
          : heroButton('Get the app');
      // The hero's button can sit below an 800 px window: scroll it into view first, as a
      // visitor would.
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(install).dy, greaterThan(800));
      await tester.tap(target);
      await tester.pumpAndSettle();

      expect(tester.getTopLeft(install).dy, inInclusiveRange(0, 800));
    });
  }

  testWidgets('see the trips scrolls to the trips', (tester) async {
    await pumpLanding(
      tester,
      listings: () async => [_listing('a')],
      size: const Size(1280, 1000),
    );
    final trips = _heading("There's a whole");
    final button = find.text('See the trips');
    expect(tester.getBottomLeft(button).dy, lessThan(1000));
    expect(tester.getTopLeft(trips).dy, greaterThan(1000));

    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(trips).dy, inInclusiveRange(0, 1000));
  });

  for (final size in const [Size(320, 640), Size(800, 900), Size(1280, 800)]) {
    testWidgets('no overflow at ${size.width.toInt()}x${size.height.toInt()} '
        'with text scale 2', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final listings = [
        for (final slug in ['a', 'b', 'c'])
          _listing(
            slug,
            name: 'Long name ' * 6,
            changes: {
              'image_url': 'https://img.example.com/$slug.jpg',
              'departs_on': _inDays(5),
              'summary': 'Word ' * 40,
            },
          ),
      ];

      await pumpLanding(
        tester,
        size: size,
        listings: () async => listings,
        builtInContacts: LandingContacts(
          messenger: Uri.parse('https://m.me/example'),
          address: 'Rizal Boulevard, Dumaguete City',
          hours: 'Mon–Sat, 8 AM – 5 PM',
        ),
        showcase: (shown) async => LandingShowcase(
          photos: LandingPhoto.fromListings(shown),
          review: LandingReview(
            listing: shown.first,
            review: ListingReview(
              customerName: 'A very long customer name ' * 3,
              rating: 5,
              title: null,
              content: 'Words of praise ' * 30,
              createdAt: null,
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('long listing name and summary ellipsize without overflow', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      size: const Size(390, 7000),
      listings: () async => [
        _listing('a', name: 'Long ' * 60, changes: {'summary': 'Word ' * 200}),
      ],
    );

    expect(tester.takeException(), isNull);
  });

  // Scrolling moves the sections; drawing them all again on every step made the page stutter
  // on slow computers and phones.
  testWidgets('scrolling draws no section again', (tester) async {
    await pumpLanding(
      tester,
      size: const Size(1440, 900),
      listings: () async => [_listing('a')],
    );
    final layers = {
      for (final section in [
        LandingHeader,
        LandingHero,
        TripsSection,
        AboutSection,
        InstallSection,
        LandingFooter,
      ])
        section: tester.renderObject<RenderRepaintBoundary>(
          find
              .ancestor(
                of: find.byType(section),
                matching: find.descendant(
                  of: find.byType(SingleChildScrollView),
                  matching: find.byType(RepaintBoundary),
                ),
              )
              .first,
        )..debugResetMetrics(),
    };

    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    for (var step = 0; step < 5; step++) {
      position.jumpTo(position.pixels + 60);
      await tester.pump();
    }

    expect(position.pixels, 300);
    for (final MapEntry(key: section, value: layer) in layers.entries) {
      expect(layer.debugSymmetricPaintCount, 0, reason: '$section');
    }
  });

  // The web gives every item a screen reader can reach its own element: placed one by one, all
  // of them were laid out again on every step of the scroll.
  testWidgets('scrolling moves the page for screen readers in one piece', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpLanding(tester, size: const Size(1440, 900));
    final scrollable = find.byType(Scrollable).first;

    SemanticsNode scroller() => find.semantics.scrollable().evaluate().single;

    expect(scroller().childrenCount, 1);
    tester.state<ScrollableState>(scrollable).position.jumpTo(300);
    await tester.pump();

    expect(scroller().childrenCount, 1);
    // Everything is still there to read.
    expect(find.semantics.byLabel(RegExp('See the world')), findsAny);
    expect(find.semantics.byLabel(RegExp('Browse every trip')), findsAny);
    semantics.dispose();
  });

  testWidgets('wide layout keeps content within the maximum width', (
    tester,
  ) async {
    await pumpLanding(
      tester,
      size: const Size(2400, 7000),
      listings: () async => [_listing('a')],
    );

    final heading = tester.getRect(_heading("There's a whole"));
    const contentLeft = (2400 - LandingLayout.maxContentWidth) / 2;
    expect(heading.left, greaterThanOrEqualTo(contentLeft));
    expect(heading.right, lessThanOrEqualTo(2400 - contentLeft));
  });
}

/// The web addresses of every catalogue photo on the page (not the logo), sorted.
List<String> _networkImages(WidgetTester tester) {
  String? urlOf(ImageProvider<Object> image) => switch (image) {
    NetworkImage(:final url) => url,
    ResizeImage(:final imageProvider) => urlOf(imageProvider),
    _ => null,
  };
  return [
    for (final image in tester.widgetList<Image>(
      find.descendant(
        of: find.byType(ListingPhoto),
        matching: find.byType(Image),
      ),
    ))
      ?urlOf(image.image),
  ]..sort();
}
