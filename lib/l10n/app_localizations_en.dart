// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabNotifications => 'Alerts';

  @override
  String get tabAccount => 'Account';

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
      'It was made without the key its agency\'s service asks for. Start it with flutter run and the --dart-define values in README.md.';

  @override
  String get landingGetTheApp => 'Get the app';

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
    return 'The $agencyName app is coming soon to Android. Turn your “one day” into a departure date.';
  }

  @override
  String landingCopyright(String year, String agencyName) {
    return '© $year $agencyName';
  }

  @override
  String get landingPrivacyLink => 'Privacy policy';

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
  String landingHeroEyebrow(String year) {
    return 'Since $year · Made for the journey';
  }

  @override
  String get landingHeroTitle => 'See the world';

  @override
  String get landingHeroAccent => 'your way.';

  @override
  String landingHeroBody(String agencyName) {
    return 'Beautiful places, brilliant people, and one easy way to book them. $agencyName is bringing its tours, hotel stays and visa services to an app.';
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
  String listingTooManyNights(int most) {
    return 'Pick $most nights or fewer to see what is left.';
  }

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

  @override
  String get exploreTitle => 'Explore the world';

  @override
  String get firebaseUnavailable =>
      'That didn\'t work. Please try again shortly.';

  @override
  String get firebaseWrongPassword => 'That password isn\'t right.';

  @override
  String get firebaseEmailInUse => 'That email already has an account.';

  @override
  String get firebaseInvalidEmail => 'That email address doesn\'t look right.';

  @override
  String get firebaseTooManyRequests =>
      'Too many tries. Wait a few minutes, then try again.';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldPassword => 'Password';

  @override
  String get fieldNewPassword => 'New password';

  @override
  String get fieldCurrentPassword => 'Current password';

  @override
  String get fieldNewEmail => 'New email';

  @override
  String get fieldFirstName => 'First name';

  @override
  String get fieldMiddleName => 'Middle name (optional)';

  @override
  String get fieldLastName => 'Last name';

  @override
  String get fieldContactNumber => 'Mobile number (optional)';

  @override
  String get emailRequired => 'Enter your email';

  @override
  String get emailMalformed => 'Enter an email like name@example.com';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get passwordRule =>
      'Use at least 12 characters, with capital and small letters, a number and a symbol';

  @override
  String get firstNameRequired => 'Enter your first name';

  @override
  String get lastNameRequired => 'Enter your last name';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get signInHeading => 'Welcome back';

  @override
  String get signInAction => 'Sign in';

  @override
  String get signInForgot => 'Forgot password?';

  @override
  String get signInGoogle => 'Continue with Google';

  @override
  String get signInOr => 'or';

  @override
  String get signInNew => 'New here?';

  @override
  String get signUpLink => 'Create an account';

  @override
  String get signUpHeading => 'Create your account';

  @override
  String get signUpAction => 'Create account';

  @override
  String get forgotTitle => 'Forgot your password?';

  @override
  String get forgotIntro =>
      'Enter the email you signed up with. We\'ll send a link to choose a new password.';

  @override
  String get sendLink => 'Send the link';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get checkInbox => 'Check your inbox';

  @override
  String get moveAsk => 'Ask to move here';

  @override
  String get moveCard => 'Your request to move here';

  @override
  String get moveTitle => 'Moving here';

  @override
  String movePending(String agency) {
    return 'Waiting for $agency';
  }

  @override
  String movePendingBody(String agency) {
    return 'They decide whether your account can move to $agency, and you\'ll get an email either way. Your bookings and payments with them stay with them.';
  }

  @override
  String get moveCheckAgain => 'Check again';

  @override
  String get moveWithdraw => 'Withdraw request';

  @override
  String moveDeclined(String agency) {
    return '$agency said no';
  }

  @override
  String get moveDeclinedBody =>
      'They kept your account. You can still use their app.';

  @override
  String moveDeclinedReason(String reason) {
    return 'Their reason: $reason';
  }

  @override
  String get moveCancelled => 'Request withdrawn';

  @override
  String moveCancelledBody(String agency) {
    return 'Your account stays with $agency.';
  }

  @override
  String get moveReleased => 'You can sign in now';

  @override
  String get moveReleasedBody =>
      'Your request has been decided. Sign in here with the same details to finish.';

  @override
  String get moveUnknown => 'Your request is being handled';

  @override
  String get moveNone => 'No request to move';

  @override
  String get done => 'Done';

  @override
  String get accountHeading => 'Your account';

  @override
  String get accountGuest =>
      'Sign in to manage your details and see where you are signed in.';

  @override
  String get accountDetails => 'Personal details';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountDevices => 'Devices';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceSystem => 'Same as your phone';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get verifyTitle => 'Confirm your email';

  @override
  String verifyBody(String email) {
    return 'Open the link we sent to $email.';
  }

  @override
  String get verifyResend => 'Send it again';

  @override
  String get save => 'Save';

  @override
  String get profileSaved => 'Details saved';

  @override
  String get passwordChange => 'Change password';

  @override
  String get passwordSetLink => 'No password yet? Get a link to set one';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String emailChangeIntro(String email) {
    return 'You sign in with $email. We\'ll send a link to the new address, and the change happens once you open it.';
  }

  @override
  String emailChangeSent(String email, String current) {
    return 'Open the link we sent to $email. Until then you keep signing in with $current.';
  }

  @override
  String get deviceCurrent => 'This device';

  @override
  String deviceLastUsed(String time) {
    return 'Last used $time';
  }

  @override
  String deviceSignedInOn(String time) {
    return 'Signed in $time';
  }

  @override
  String get devicesSignOutOthers => 'Sign out other devices';

  @override
  String devicesSignedOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return 'Signed out $_temp0';
  }

  @override
  String get deleteTitle => 'Delete your account?';

  @override
  String deleteBody(String email) {
    return 'You\'ll be signed out on every device. You can\'t sign up again with $email unless the agency restores or clears this account.';
  }

  @override
  String get deleteKeep => 'Keep account';

  @override
  String get deleteConfirm => 'Delete for good';

  @override
  String get listingMap => 'Map of the stops';

  @override
  String get listingMapCredits => '© OpenStreetMap contributors';

  @override
  String get bookAction => 'Book';

  @override
  String get stayArrive => 'Check in';

  @override
  String get stayLeave => 'Check out';

  @override
  String stayNights(int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String get bookAdd => 'Add';

  @override
  String get bookNights => 'Pick your nights';

  @override
  String get bookNightsRequired => 'Pick your nights first';

  @override
  String get bookNothingPicked => 'Choose at least one option';

  @override
  String bookTooManyOptions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'One booking takes up to $count options',
    );
    return '$_temp0';
  }

  @override
  String get bookNothingToBook => 'There\'s nothing to book here right now.';

  @override
  String get bookQuantity => 'How many';

  @override
  String get bookAdults => 'Adults';

  @override
  String get bookKids => 'Kids';

  @override
  String bookMore(String what) {
    return 'One more: $what';
  }

  @override
  String bookFewer(String what) {
    return 'One fewer: $what';
  }

  @override
  String bookOnlyLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count left',
      zero: 'None left',
    );
    return '$_temp0';
  }

  @override
  String bookOptional(String question) {
    return '$question (optional)';
  }

  @override
  String get bookAnswerRequired => 'Answer this question';

  @override
  String get bookAnswerNumber => 'Give a number';

  @override
  String get bookPickDate => 'Pick a date';

  @override
  String get bookYes => 'Yes';

  @override
  String get bookNo => 'No';

  @override
  String get bookTotal => 'Total';

  @override
  String get bookSend => 'Book now';

  @override
  String get bookPayNote =>
      'The agency confirms every booking. You can pay as soon as you\'ve booked.';

  @override
  String get bookPayAtAgencyNote =>
      'The agency confirms every booking. You pay at the agency.';

  @override
  String get bookUnsure =>
      'We couldn\'t tell whether this was booked. Try again without changing anything: you won\'t be booked twice. It shows under My bookings once it is there.';

  @override
  String get bookSent => 'Booked. The agency will confirm it.';

  @override
  String get bookingsTitle => 'My bookings';

  @override
  String get bookingsEmptyTitle => 'No bookings yet';

  @override
  String get bookingsEmpty =>
      'What you book shows here, with what\'s left to pay.';

  @override
  String get bookingsExplore => 'Find a trip';

  @override
  String bookingMoreListings(String name, int count) {
    return '$name and $count more';
  }

  @override
  String bookingNumber(String reference) {
    return 'Booking $reference';
  }

  @override
  String bookingMadeOn(String date) {
    return 'Booked on $date';
  }

  @override
  String get bookingPending => 'Waiting for approval';

  @override
  String get bookingApproved => 'Approved';

  @override
  String get bookingRejected => 'Declined';

  @override
  String get bookingCancelled => 'Cancelled';

  @override
  String get bookingExpired => 'Expired';

  @override
  String get bookingCheckedIn => 'Checked in';

  @override
  String get bookingCompleted => 'Completed';

  @override
  String get bookingNoShow => 'Missed';

  @override
  String get bookingUnpaid => 'Not paid';

  @override
  String get bookingPartlyPaid => 'Partly paid';

  @override
  String get bookingPaid => 'Paid';

  @override
  String get bookingRefunded => 'Refunded';

  @override
  String get bookingPartlyRefunded => 'Partly refunded';

  @override
  String bookingRejectedWhy(String reason) {
    return 'The agency declined this booking: $reason';
  }

  @override
  String get bookingRejectedNote => 'The agency declined this booking.';

  @override
  String get bookingExpiredNote =>
      'It wasn\'t paid or approved in time, so it was released.';

  @override
  String get bookingWhat => 'What you booked';

  @override
  String bookingLine(int quantity, String option) {
    return '$quantity × $option';
  }

  @override
  String bookingAdults(int adults) {
    String _temp0 = intl.Intl.pluralLogic(
      adults,
      locale: localeName,
      other: '$adults adults',
      one: '1 adult',
    );
    return '$_temp0';
  }

  @override
  String bookingAdultsAndKids(int adults, int kids) {
    String _temp0 = intl.Intl.pluralLogic(
      adults,
      locale: localeName,
      other: '$adults adults',
      one: '1 adult',
    );
    String _temp1 = intl.Intl.pluralLogic(
      kids,
      locale: localeName,
      other: '$kids kids',
      one: '1 kid',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get bookingBalance => 'Left to pay';

  @override
  String bookingHeldUntil(String time) {
    return 'Held for you until $time';
  }

  @override
  String bookingDaysLeft(int days, int hours) {
    return '$days d $hours h left';
  }

  @override
  String bookingHoursLeft(int hours, int minutes) {
    return '$hours h $minutes min left';
  }

  @override
  String bookingMinutesLeft(int minutes) {
    return '$minutes min left';
  }

  @override
  String get bookingMomentsLeft => 'Less than a minute left';

  @override
  String get bookingHoldOver =>
      'The hold is over, so this can go to someone else at any moment.';

  @override
  String get payNow => 'Pay now';

  @override
  String get payOnStripe => 'Opens Stripe\'s secure page in your browser.';

  @override
  String get payAtAgency =>
      'Pay at the agency. It shows here once they record it.';

  @override
  String get payChecking => 'Checking for your payment…';

  @override
  String get payNotYet =>
      'No payment yet. If you did pay, it can take a minute: pull down to check again.';

  @override
  String get payArrived => 'Payment received. Thank you!';

  @override
  String get payPageFailed => 'We couldn\'t open the payment page.';

  @override
  String get paymentsTitle => 'Payments';

  @override
  String get paymentsFailed => 'We couldn\'t load the payments.';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentCard => 'Card';

  @override
  String get paymentOnline => 'Card, online';

  @override
  String get paymentTransfer => 'Bank transfer';

  @override
  String get paymentOther => 'Payment';

  @override
  String get paymentPending => 'On its way';

  @override
  String get paymentFailed => 'Failed';

  @override
  String get refundsTitle => 'Refunds';

  @override
  String get refundRequested => 'Waiting for the agency';

  @override
  String get refundApproved => 'Approved';

  @override
  String get refundRejected => 'Declined';

  @override
  String get refundProcessed => 'Returned';

  @override
  String get refundFailed => 'Delayed';

  @override
  String get refundFailedNote =>
      'It couldn\'t be paid out yet. The agency still owes you this.';

  @override
  String refundDecision(String reason) {
    return 'The agency: $reason';
  }

  @override
  String get refundAsk => 'Ask for a refund';

  @override
  String get refundNote =>
      'The agency decides, and tells you how the money comes back. A full refund cancels the booking.';

  @override
  String get refundNotNow =>
      'There\'s nothing to refund on this booking right now.';

  @override
  String refundAll(String amount) {
    return 'Everything, $amount';
  }

  @override
  String get refundPart => 'Part of it';

  @override
  String get refundAmount => 'How much';

  @override
  String refundAmountRule(String most) {
    return 'Enter an amount up to $most';
  }

  @override
  String get refundReason => 'Why do you want it back?';

  @override
  String get refundReasonRequired => 'Tell the agency why';

  @override
  String get refundSend => 'Send request';

  @override
  String get refundSent => 'Request sent. The agency will decide.';

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get cancelTitle => 'Cancel this booking?';

  @override
  String get cancelBody =>
      'Your places are released straight away. This can\'t be undone.';

  @override
  String cancelPaid(String amount) {
    return 'Cancelling doesn\'t return the $amount you paid. Ask for a refund afterwards.';
  }

  @override
  String cancelPartlyPaid(String amount) {
    return 'Cancelling doesn\'t return the $amount you paid. Contact the agency about it.';
  }

  @override
  String get cancelReason => 'Reason (optional)';

  @override
  String get bookNoAnswer => 'No answer';

  @override
  String get bookClearDate => 'Clear the date';

  @override
  String get cancelKeep => 'Keep it';

  @override
  String get cancelDone => 'Booking cancelled.';

  @override
  String get accountBookings => 'My bookings';

  @override
  String get exploreTitleEnd => 'together';

  @override
  String get exploreIntro =>
      'Find a tour, a hotel stay or help with your visa, and book it here.';

  @override
  String get exploreSearch => 'Search by name or place';

  @override
  String get exploreSearchClear => 'Clear search';

  @override
  String get exploreLoved => 'Loved by travellers';

  @override
  String get exploreAll => 'All trips and services';

  @override
  String catalogDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get bookingsIntro =>
      'See what is coming up, pay, and find your travel details.';

  @override
  String get bookingsUpcoming => 'Upcoming';

  @override
  String get bookingsPast => 'Past';

  @override
  String get bookingsCancelled => 'Cancelled';

  @override
  String bookingsCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get bookingsNoneUpcoming => 'Nothing coming up';

  @override
  String get bookingsNonePast => 'No past bookings';

  @override
  String get bookingsNoneCancelled => 'No cancelled bookings';

  @override
  String bookingStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get bookingPageTitle => 'Your booking';

  @override
  String get bookingView => 'View details';

  @override
  String get bookingViewAndPay => 'View and pay';

  @override
  String get bookingHelpTitle => 'Need help with a booking?';

  @override
  String bookingHelpCall(String phone) {
    return 'Call $phone';
  }

  @override
  String get bookingHelpFailed => 'No app on this phone can open that.';

  @override
  String get bookingHelpEmail => 'Send an email';

  @override
  String saveTrip(String name) {
    return 'Save $name';
  }

  @override
  String unsaveTrip(String name) {
    return 'Remove $name from saved trips';
  }

  @override
  String savedDone(String name) {
    return '$name is in your saved trips.';
  }

  @override
  String get savedTitle => 'Saved trips';

  @override
  String get savedEmptyTitle => 'No saved trips yet';

  @override
  String get savedEmpty => 'Tap the heart on a trip to keep it here.';

  @override
  String get savedRemoved => 'Removed from saved trips.';

  @override
  String get undo => 'Undo';

  @override
  String alertsIntro(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new since you last looked.',
      one: '1 new since you last looked.',
      zero: 'You\'re all caught up.',
    );
    return '$_temp0';
  }

  @override
  String alertsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      one: '1 unread',
    );
    return '$_temp0';
  }

  @override
  String get alertsMarkAll => 'Mark all as read';

  @override
  String get alertsNew => 'New';

  @override
  String get alertsEmptyTitle => 'No alerts yet';

  @override
  String get alertsEmpty =>
      'News about your bookings, payments and account shows up here.';

  @override
  String get reviewLeave => 'Leave a review';

  @override
  String get reviewQuestion => 'How was it?';

  @override
  String reviewStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get reviewWord1 => 'Poor';

  @override
  String get reviewWord2 => 'Fair';

  @override
  String get reviewWord3 => 'Good';

  @override
  String get reviewWord4 => 'Very good';

  @override
  String get reviewWord5 => 'Excellent';

  @override
  String get reviewStarsRequired => 'Tap a star to rate it.';

  @override
  String get reviewTitleField => 'Title (optional)';

  @override
  String get reviewContentField => 'Your review (optional)';

  @override
  String get reviewNote =>
      'Your name and review show on the trip\'s page for everyone.';

  @override
  String get reviewSend => 'Post review';

  @override
  String get reviewSent => 'Thank you. Your review is on the trip\'s page.';

  @override
  String get reviewNotNow =>
      'This booking can\'t be reviewed. It has to be paid in full first.';

  @override
  String get tabHelp => 'Help';

  @override
  String get helpIntro => 'Ask the assistant, or talk to a person.';

  @override
  String get chatTitle => 'Talk to an agent';

  @override
  String get chatCardNote => 'Chat with our staff here in the app.';

  @override
  String get chatCardWaiting => 'Waiting for an agent';

  @override
  String chatCardActive(String name) {
    return 'You\'re chatting with $name.';
  }

  @override
  String get chatCardActiveNoName => 'Your chat is open.';

  @override
  String chatWith(String name) {
    return 'Chat with $name';
  }

  @override
  String get chatAskIntro =>
      'Tell us what you need. When an agent is free, they answer right here.';

  @override
  String get chatMessageField => 'How can we help?';

  @override
  String get chatMessageRequired => 'Write what you need help with.';

  @override
  String get chatStart => 'Ask for an agent';

  @override
  String get chatAddDetails => 'Add my details';

  @override
  String get chatWaitingNote =>
      'We\'ve sent your message. You can leave this screen and come back.';

  @override
  String get chatBusyNote =>
      'Our agents are busy right now. Your message is still waiting for them.';

  @override
  String get chatWithdraw => 'Cancel request';

  @override
  String get chatWithdrawn => 'Your request is cancelled.';

  @override
  String chatJoined(String name) {
    return '$name joined the chat.';
  }

  @override
  String get chatWrite => 'Write a message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatSending => 'Sending…';

  @override
  String get chatSaidByYou => 'You said';

  @override
  String get chatSaidByAgent => 'The agent said';

  @override
  String get chatEnd => 'End chat';

  @override
  String get chatEndTitle => 'End this chat?';

  @override
  String get chatEndBody =>
      'The agent can\'t answer any more after that. You can always start a new chat.';

  @override
  String get chatKeep => 'Keep chatting';

  @override
  String get chatEnded => 'This chat has ended.';

  @override
  String get chatNew => 'Start a new chat';

  @override
  String get chatSignInAgain =>
      'To chat, sign in once more. Your chat needs a fresh sign-in on this phone.';

  @override
  String get chatSignIn => 'Sign in again';

  @override
  String get chatRefused =>
      'Your message didn\'t go through. Try sending it again.';

  @override
  String get chatUnreadable => 'The messages can\'t be loaded right now.';

  @override
  String get assistantTitle => 'Ask the assistant';

  @override
  String get assistantNote =>
      'Quick answers about our trips and how booking works.';

  @override
  String get assistantAsk1 => 'What trips do you have?';

  @override
  String get assistantAsk2 => 'How do I book?';

  @override
  String get assistantAsk3 => 'How much is the deposit?';

  @override
  String get assistantHint => 'Ask a question…';

  @override
  String get assistantFinePrint =>
      'Answers come from Google\'s AI and can be wrong. Don\'t share personal details.';

  @override
  String get assistantThinking => 'The assistant is writing…';

  @override
  String get assistantSaid => 'The assistant said';

  @override
  String get assistantClear => 'Start over';

  @override
  String get assistantOffline =>
      'You\'re offline. Check your connection and ask again.';

  @override
  String get assistantBusy =>
      'The assistant is busy right now. Try again in a while, or talk to an agent.';

  @override
  String get assistantRefused =>
      'The assistant can\'t answer that one. An agent can help you.';

  @override
  String get assistantUnavailable =>
      'The assistant isn\'t available right now. An agent can help you.';

  @override
  String get assistantNoticeTitle => 'Before you ask';

  @override
  String get assistantNoticeGoogle =>
      'Google\'s AI writes the answers. Google can use what you type to improve its products, and people may read it.';

  @override
  String get assistantNoticePrivate =>
      'Don\'t type names, passport or card numbers, or anything else that is private.';

  @override
  String get assistantNoticeSent =>
      'The app sends only your questions, not your name, bookings or account.';

  @override
  String get assistantNoticeWrong =>
      'Answers can be wrong. Prices and dates on the trip\'s page are the ones that count.';

  @override
  String get assistantNoticeAdult =>
      'The assistant is only for people aged 18 or older.';

  @override
  String get assistantAccept => 'I\'m 18 or older, continue';

  @override
  String get notNow => 'Not now';

  @override
  String get chatStalled => 'New messages can\'t be loaded right now.';

  @override
  String get bookingHelpMessenger => 'Message us';

  @override
  String exploreNothingFound(String words) {
    return 'Nothing found for “$words”';
  }

  @override
  String get exploreDestinations => 'Where we go';

  @override
  String exploreTripCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips',
      one: '1 trip',
    );
    return '$_temp0';
  }

  @override
  String exploreTripsTo(String place) {
    return 'Trips to $place';
  }

  @override
  String get bookDay => 'Pick a day';

  @override
  String get bookDayRequired => 'Pick a day first';

  @override
  String get bookingSeeTrip => 'See the trip';

  @override
  String get reviewWhichRequired => 'Choose which one to review.';

  @override
  String get checkInScan => 'Scan to check in';

  @override
  String get checkInShow => 'Show my code';

  @override
  String get checkInTitle => 'Check in';

  @override
  String get checkInScanHint =>
      'Point the camera at the code on your guide\'s phone.';

  @override
  String get checkInSending => 'Checking you in…';

  @override
  String get checkInDone => 'You\'re checked in';

  @override
  String checkInDoneAt(String stop, String time) {
    return '$stop, $time';
  }

  @override
  String get checkInDoneStay => 'Enjoy your stay.';

  @override
  String get checkInFailed => 'You\'re not checked in';

  @override
  String get checkInScanAgain => 'Scan again';

  @override
  String get checkInBack => 'Back to the booking';

  @override
  String get checkInCodeLabel => 'Your check-in code';

  @override
  String get checkInShowHint =>
      'Show this code at the front desk when you arrive.';

  @override
  String get checkInCameraDenied =>
      'The app needs the camera to scan the code. If your phone doesn\'t ask, allow the camera for this app in your phone\'s settings, then try again.';

  @override
  String get checkInCameraFailed =>
      'The camera didn\'t start. Close other apps that use it, then try again.';

  @override
  String get landingAppComingSoon => 'Coming soon on';

  @override
  String get landingAppDownload => 'Download for';

  @override
  String get landingAppAlsoOn => 'Also on';

  @override
  String get landingUptodown => 'Uptodown';

  @override
  String get landingInstallHint =>
      'On your Android phone, open the downloaded file to install the app. Android asks once to allow it.';

  @override
  String get landingAndroid => 'Android';

  @override
  String get landingAppNotOutYet => 'Coming soon. The app isn\'t out yet.';

  @override
  String get landingAppComingSoonLabel => 'Android app: coming soon';

  @override
  String updateReady(String version) {
    return 'Version $version of the app is out.';
  }

  @override
  String get updateLater => 'Later';

  @override
  String get updateDownload => 'Download';

  @override
  String get updateFailed => 'The download page didn\'t open. Try again.';

  @override
  String get landingWonderMark => '';
}
