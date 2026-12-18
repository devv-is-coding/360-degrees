// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => '360 Degrees';

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabNotifications => 'Notifications';

  @override
  String get tabAccount => 'Account';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get loading => 'Loading';

  @override
  String get retry => 'Try again';

  @override
  String get errorOffline =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get readOnlyFallback =>
      'The agency is not taking changes right now. You can still look around.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get missingSettingsTitle => 'This build is missing its settings';

  @override
  String get missingSettingsBody =>
      'It doesn\'t know which agency to connect to. Start it with flutter run and the --dart-define values in README.md.';

  @override
  String get listingTypeTour => 'Tour';

  @override
  String get listingTypeHotel => 'Hotel stay';

  @override
  String get listingTypeVisa => 'Visa service';

  @override
  String get listingTypeOther => 'Listing';

  @override
  String get catalogAll => 'All';

  @override
  String get catalogTours => 'Tours';

  @override
  String get catalogHotels => 'Hotel stays';

  @override
  String get catalogVisas => 'Visa services';

  @override
  String catalogFromPrice(String price) {
    return 'from $price';
  }

  @override
  String catalogRating(String average, int count) {
    return '$average ($count)';
  }

  @override
  String catalogRatingLabel(String average, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return 'Rated $average out of 5, from $_temp0';
  }

  @override
  String get catalogEmpty => 'Nothing here yet';

  @override
  String get catalogNoMatch => 'Nothing matches these filters';

  @override
  String get catalogClearFilters => 'Clear filters';

  @override
  String get catalogSort => 'Sort';

  @override
  String get catalogSortNewest => 'Newest';

  @override
  String get catalogSortPriceLow => 'Lowest price';

  @override
  String get catalogSortPriceHigh => 'Highest price';

  @override
  String get catalogSortRating => 'Best rated';

  @override
  String get catalogSortName => 'Name';

  @override
  String get catalogSortDeparture => 'Leaving soonest';

  @override
  String get catalogFilters => 'Filters';

  @override
  String get catalogMinPrice => 'Lowest price';

  @override
  String get catalogMaxPrice => 'Highest price';

  @override
  String get catalogPriceOrder => 'Must be at least the lowest price';

  @override
  String get catalogPlace => 'Place';

  @override
  String get catalogPlaceHelp => 'A town, island or country code on the tour';

  @override
  String get catalogDeparture => 'Tours leaving between';

  @override
  String get catalogClearDates => 'Clear dates';

  @override
  String get catalogShowResults => 'Show results';

  @override
  String listingPhotoCount(int index, int count) {
    return '$index of $count';
  }

  @override
  String get listingVideo => 'Video';

  @override
  String get listingDocument => 'Document';

  @override
  String get listingLinkFailed => 'This file couldn\'t be opened.';

  @override
  String get listingAbout => 'About';

  @override
  String listingAdults(int adults) {
    String _temp0 = intl.Intl.pluralLogic(
      adults,
      locale: localeName,
      other: 'Up to $adults adults',
      one: 'Up to 1 adult',
    );
    return '$_temp0';
  }

  @override
  String listingAdultsAndKids(int adults, int kids) {
    String _temp0 = intl.Intl.pluralLogic(
      adults,
      locale: localeName,
      other: 'Up to $adults adults',
      one: 'Up to 1 adult',
    );
    String _temp1 = intl.Intl.pluralLogic(
      kids,
      locale: localeName,
      other: '$kids kids',
      one: '1 kid',
    );
    return '$_temp0 and $_temp1';
  }

  @override
  String listingBaggage(int kg) {
    return '$kg kg of baggage';
  }

  @override
  String listingMeetAt(String place) {
    return 'Meet at $place';
  }

  @override
  String listingCheckIn(String time) {
    return 'Check in from $time';
  }

  @override
  String listingCheckOut(String time) {
    return 'Check out by $time';
  }

  @override
  String listingProcessing(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ready in $days days',
      one: 'Ready in 1 day',
    );
    return '$_temp0';
  }

  @override
  String listingProcessingRange(int min, int max) {
    return 'Ready in $min–$max days';
  }

  @override
  String listingValidity(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Valid for $days days',
      one: 'Valid for 1 day',
    );
    return '$_temp0';
  }

  @override
  String get listingInclusions => 'What\'s included';

  @override
  String get listingAmenities => 'Amenities';

  @override
  String get listingRequirements => 'What you need';

  @override
  String get listingOptions => 'Options';

  @override
  String listingPerNight(String price) {
    return '$price a night';
  }

  @override
  String listingSeatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seats left',
      one: '1 seat left',
      zero: 'Sold out',
    );
    return '$_temp0';
  }

  @override
  String listingRoomsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms left',
      one: '1 room left',
      zero: 'Full on these dates',
    );
    return '$_temp0';
  }

  @override
  String listingNightsBetween(int min, int max) {
    return 'Stays of $min–$max nights only';
  }

  @override
  String listingNightsAtLeast(int min) {
    String _temp0 = intl.Intl.pluralLogic(
      min,
      locale: localeName,
      other: 'Stays of $min nights or more only',
      one: 'Stays of 1 night or more only',
    );
    return '$_temp0';
  }

  @override
  String listingNightsAtMost(int max) {
    String _temp0 = intl.Intl.pluralLogic(
      max,
      locale: localeName,
      other: 'Stays of up to $max nights only',
      one: 'Stays of 1 night only',
    );
    return '$_temp0';
  }

  @override
  String get listingCheckDates => 'Check dates';

  @override
  String listingStay(String dates, int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights nights',
      one: '1 night',
    );
    return '$dates · $_temp0';
  }

  @override
  String get listingTourLeft => 'This tour has already left.';

  @override
  String get listingAvailabilityFailed =>
      'We couldn\'t check what\'s available.';

  @override
  String get listingItinerary => 'Where you\'ll go';

  @override
  String listingStop(String place, String country) {
    return '$place, $country';
  }

  @override
  String get listingReviews => 'Reviews';

  @override
  String listingStars(int rating) {
    String _temp0 = intl.Intl.pluralLogic(
      rating,
      locale: localeName,
      other: '$rating stars',
      one: '1 star',
    );
    return '$_temp0 out of 5';
  }
}
