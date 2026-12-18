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
  String get landingGetTheApp => 'Get the app';

  @override
  String get landingStoreComingSoon => 'Coming soon on';

  @override
  String get landingGooglePlay => 'Google Play';

  @override
  String get landingAppStore => 'App Store';

  @override
  String landingStoreNotOutYet(String store) {
    return '$store: coming soon. The app isn\'t out yet.';
  }

  @override
  String landingStoreComingSoonLabel(String store) {
    return '$store: coming soon';
  }

  @override
  String get landingBenefitBrowseTitle => 'Browse every trip';

  @override
  String get landingBenefitBrowseBody =>
      'Tours, hotel stays and visa services, with prices up front.';

  @override
  String get landingBenefitBookTitle => 'Book in minutes';

  @override
  String get landingBenefitBookBody =>
      'Pick your dates and guests, and book straight from the app.';

  @override
  String get landingBenefitPayTitle => 'Pay your way';

  @override
  String get landingBenefitPayCardBody =>
      'Pay securely by card, or settle the balance at the agency.';

  @override
  String get landingBenefitPayAgencyBody =>
      'See what you owe in the app and settle it at the agency.';

  @override
  String get landingBenefitChatTitle => 'Talk to the agency';

  @override
  String get landingBenefitChatBody =>
      'Chat with a travel agent about your plans, right in the app.';

  @override
  String get landingBenefitCheckInTitle => 'Check in with a QR code';

  @override
  String get landingBenefitCheckInBody =>
      'Show your booking code at the hotel, or scan in at a tour stop.';

  @override
  String get landingListingsFooterLink => 'See when it lands';

  @override
  String landingRatingLabel(String average, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return 'Rated $average out of 5 from $_temp0';
  }

  @override
  String get listingTypeTour => 'Tour';

  @override
  String get listingTypeHotel => 'Hotel stay';

  @override
  String get listingTypeVisa => 'Visa service';

  @override
  String get listingTypeOther => 'Listing';

  @override
  String get landingBookWithUs => 'Book with us';

  @override
  String get landingBookTitle => 'Book with us now';

  @override
  String get landingBookMessenger => 'Message us on Messenger';

  @override
  String get landingBookAddressLabel => 'Office';

  @override
  String get landingBookHoursLabel => 'Opening hours';

  @override
  String landingBookBody(String agencyName) {
    return 'The app isn\'t out yet, but you can book any trip with $agencyName today. Message us, call or visit the office.';
  }

  @override
  String get landingInstallTitle => 'The world is';

  @override
  String landingInstallBody(String agencyName) {
    return 'The $agencyName app is coming soon to Android and iPhone. Turn your “one day” into a departure date.';
  }

  @override
  String landingCopyright(String year, String agencyName) {
    return '© $year $agencyName';
  }

  @override
  String landingEmailLabel(String email) {
    return 'Email $email';
  }

  @override
  String landingPhoneLabel(String phone) {
    return 'Call $phone';
  }

  @override
  String landingLogoLabel(String agencyName) {
    return '$agencyName logo';
  }

  @override
  String get landingStoreGetItOn => 'Get it on';

  @override
  String landingHeroEyebrow(String year) {
    return 'Since $year · Made for the journey';
  }

  @override
  String get landingHeroTitle => 'See the world';

  @override
  String get landingHeroAccent => 'your way.';

  @override
  String landingHeroBody(String agencyName) {
    return 'Beautiful places, brilliant people, and one easy way to book them. $agencyName, your travel agency in Dumaguete City, is bringing its tours, hotel stays and visa services to an app.';
  }

  @override
  String get landingSeeTheTrips => 'See the trips';

  @override
  String get landingMeetUs => 'Meet the agency';

  @override
  String landingReviewsFrom(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'from $count reviews',
      one: 'from 1 review',
    );
    return '$_temp0';
  }

  @override
  String get landingNextDeparture => 'Next departure';

  @override
  String get landingMemoriesTitle => 'Make more memories';

  @override
  String get landingMemoriesBody => 'One trip at a time';

  @override
  String get landingWonder => 'of wonder';

  @override
  String get landingTripsEyebrow => 'Go where you feel most alive';

  @override
  String get landingTripsTitle => 'There\'s a whole';

  @override
  String get landingTripsAccent => 'world out there.';

  @override
  String get landingTripsIntro =>
      'From your first flight to your fiftieth, we make it easier to find the places that stay with you.';

  @override
  String get landingAboutEyebrow => 'A better way to get away';

  @override
  String get landingAboutTitle => 'Travel more';

  @override
  String get landingAboutAccent => 'meaningfully.';

  @override
  String get landingAboutBody =>
      'The best trips aren\'t just about where you go. They\'re about how you feel when you get there: looked after, inspired, and fully in the moment. Soon, all of it fits in your pocket.';

  @override
  String landingQuoteReviewed(String listing) {
    return 'Reviewed $listing';
  }

  @override
  String landingQuoteStars(int rating) {
    return 'Rated $rating out of 5';
  }

  @override
  String get landingInstallEyebrow => 'Your next chapter starts here';

  @override
  String get landingInstallAccent => 'waiting.';

  @override
  String get landingPhoneScreenTitle => 'Where will you go next?';

  @override
  String get landingPhoneScreenButton => 'Start exploring';

  @override
  String landingFooterTagline(String year) {
    return 'Go further. Feel more. Since $year.';
  }

  @override
  String get landingServiceTours => 'Tours';

  @override
  String get landingServiceToursKicker => 'For the curious';

  @override
  String get landingServiceToursBody =>
      'Trips with set dates and prices up front, booked in the app.';

  @override
  String get landingServiceHotels => 'Hotel stays';

  @override
  String get landingServiceHotelsKicker => 'For slow mornings';

  @override
  String get landingServiceHotelsBody =>
      'Rooms by the night, chosen by the agency, booked in the app.';

  @override
  String get landingServiceVisas => 'Visa services';

  @override
  String get landingServiceVisasKicker => 'For trips abroad';

  @override
  String get landingServiceVisasBody =>
      'Help with your visa papers, from the agency that books your trip.';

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
