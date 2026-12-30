import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// Bottom navigation tab: browse tours, hotel stays and visa services.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get tabExplore;

  /// Bottom navigation tab: the customer's bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get tabBookings;

  /// Bottom navigation tab: news from the agency.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get tabNotifications;

  /// Bottom navigation tab: the customer's account and settings.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get tabAccount;

  /// Screen reader label of the progress indicator while something loads.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// Button that repeats a request that failed.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// Shown when the app cannot reach the agency at all.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get errorOffline;

  /// Shown when the agency is read-only but sent no notice of its own.
  ///
  /// In en, this message translates to:
  /// **'The agency is not taking changes right now. You can still look around.'**
  String get readOnlyFallback;

  /// Shown when the agency's answer could not be read.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnexpected;

  /// Title shown when the app was built or started without the settings that say which agency to connect to (a developer mistake, not something customers see).
  ///
  /// In en, this message translates to:
  /// **'This build is missing its settings'**
  String get missingSettingsTitle;

  /// Explains the missing-settings screen to the developer and how to start the app properly. 'flutter run' and '--dart-define' are commands: do not translate them.
  ///
  /// In en, this message translates to:
  /// **'It was made without the key its agency\'s service asks for. Start it with flutter run and the --dart-define values in README.md.'**
  String get missingSettingsBody;

  /// Top bar button on the web landing page: scrolls to the section about installing the app.
  ///
  /// In en, this message translates to:
  /// **'Get the app'**
  String get landingGetTheApp;

  /// Title of the app benefit: browsing the catalogue.
  ///
  /// In en, this message translates to:
  /// **'Browse every trip'**
  String get landingBenefitBrowseTitle;

  /// Body of the browsing benefit.
  ///
  /// In en, this message translates to:
  /// **'Tours, hotel stays and visa services, with prices up front.'**
  String get landingBenefitBrowseBody;

  /// Title of the app benefit: booking.
  ///
  /// In en, this message translates to:
  /// **'Book in minutes'**
  String get landingBenefitBookTitle;

  /// Body of the booking benefit.
  ///
  /// In en, this message translates to:
  /// **'Pick your dates and guests, and book straight from the app.'**
  String get landingBenefitBookBody;

  /// Title of the app benefit: paying.
  ///
  /// In en, this message translates to:
  /// **'Pay your way'**
  String get landingBenefitPayTitle;

  /// Body of the paying benefit when the agency takes card payments.
  ///
  /// In en, this message translates to:
  /// **'Pay securely by card, or settle the balance at the agency.'**
  String get landingBenefitPayCardBody;

  /// Body of the paying benefit when the agency does not take card payments.
  ///
  /// In en, this message translates to:
  /// **'See what you owe in the app and settle it at the agency.'**
  String get landingBenefitPayAgencyBody;

  /// Title of the app benefit: chatting with a travel agent.
  ///
  /// In en, this message translates to:
  /// **'Talk to the agency'**
  String get landingBenefitChatTitle;

  /// Body of the chat benefit.
  ///
  /// In en, this message translates to:
  /// **'Chat with a travel agent about your plans, right in the app.'**
  String get landingBenefitChatBody;

  /// Title of the app benefit: QR check-in.
  ///
  /// In en, this message translates to:
  /// **'Check in with a QR code'**
  String get landingBenefitCheckInTitle;

  /// Body of the QR check-in benefit.
  ///
  /// In en, this message translates to:
  /// **'Show your booking code at the hotel, or scan in at a tour stop.'**
  String get landingBenefitCheckInBody;

  /// Link that scrolls to the install section.
  ///
  /// In en, this message translates to:
  /// **'See when it lands'**
  String get landingListingsFooterLink;

  /// Screen reader label of a listing's rating.
  ///
  /// In en, this message translates to:
  /// **'Rated {average} out of 5 from {count, plural, =1{1 review} other{{count} reviews}}'**
  String landingRatingLabel(String average, int count);

  /// A listing type.
  ///
  /// In en, this message translates to:
  /// **'Tour'**
  String get listingTypeTour;

  /// A listing type.
  ///
  /// In en, this message translates to:
  /// **'Hotel stay'**
  String get listingTypeHotel;

  /// A listing type.
  ///
  /// In en, this message translates to:
  /// **'Visa service'**
  String get listingTypeVisa;

  /// A listing whose type the app does not know.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get listingTypeOther;

  /// Header button that scrolls to the section with the agency's contacts.
  ///
  /// In en, this message translates to:
  /// **'Book with us'**
  String get landingBookWithUs;

  /// Title of the section with the agency's contacts, and links to it.
  ///
  /// In en, this message translates to:
  /// **'Book with us now'**
  String get landingBookTitle;

  /// Button that opens the agency's Facebook Messenger chat.
  ///
  /// In en, this message translates to:
  /// **'Message us on Messenger'**
  String get landingBookMessenger;

  /// Label before the agency's office address.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get landingBookAddressLabel;

  /// Label before the agency's opening hours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get landingBookHoursLabel;

  /// Body of the section with the agency's contacts.
  ///
  /// In en, this message translates to:
  /// **'The app isn\'t out yet, but you can book any trip with {agencyName} today. Message us, call or visit the office.'**
  String landingBookBody(String agencyName);

  /// First line of the install heading, before landingInstallAccent.
  ///
  /// In en, this message translates to:
  /// **'The world is'**
  String get landingInstallTitle;

  /// Paragraph of the install section.
  ///
  /// In en, this message translates to:
  /// **'The {agencyName} app is coming soon to Android. Turn your “one day” into a departure date.'**
  String landingInstallBody(String agencyName);

  /// Footer copyright line.
  ///
  /// In en, this message translates to:
  /// **'© {year} {agencyName}'**
  String landingCopyright(String year, String agencyName);

  /// Footer link to the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get landingPrivacyLink;

  /// Screen reader label of the agency's email link.
  ///
  /// In en, this message translates to:
  /// **'Email {email}'**
  String landingEmailLabel(String email);

  /// Screen reader label of the agency's phone link.
  ///
  /// In en, this message translates to:
  /// **'Call {phone}'**
  String landingPhoneLabel(String phone);

  /// Screen reader label of the agency's logo.
  ///
  /// In en, this message translates to:
  /// **'{agencyName} logo'**
  String landingLogoLabel(String agencyName);

  /// Small line above the landing page headline. {year} is the year the agency opened.
  ///
  /// In en, this message translates to:
  /// **'Since {year} · Made for the journey'**
  String landingHeroEyebrow(String year);

  /// First line of the landing page headline, before landingHeroAccent.
  ///
  /// In en, this message translates to:
  /// **'See the world'**
  String get landingHeroTitle;

  /// Second line of the landing page headline, set in the accent typeface.
  ///
  /// In en, this message translates to:
  /// **'your way.'**
  String get landingHeroAccent;

  /// Paragraph under the landing page headline. It advertises the mobile app. An agency can name its town here (agencies/README.md).
  ///
  /// In en, this message translates to:
  /// **'Beautiful places, brilliant people, and one easy way to book them. {agencyName} is bringing its tours, hotel stays and visa services to an app.'**
  String landingHeroBody(String agencyName);

  /// Hero button that scrolls to the newest trips.
  ///
  /// In en, this message translates to:
  /// **'See the trips'**
  String get landingSeeTheTrips;

  /// Hero button that scrolls to the section about the agency, when there are no trips to show.
  ///
  /// In en, this message translates to:
  /// **'Meet the agency'**
  String get landingMeetUs;

  /// After the average rating in the hero, e.g. "4.8 from 12 reviews". Real reviews only.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{from 1 review} other{from {count} reviews}}'**
  String landingReviewsFrom(int count);

  /// Label of the hero card naming the trip that leaves soonest.
  ///
  /// In en, this message translates to:
  /// **'Next departure'**
  String get landingNextDeparture;

  /// Title of a small decorative card in the hero.
  ///
  /// In en, this message translates to:
  /// **'Make more memories'**
  String get landingMemoriesTitle;

  /// Line under landingMemoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'One trip at a time'**
  String get landingMemoriesBody;

  /// Decorative words under "360°" in the hero.
  ///
  /// In en, this message translates to:
  /// **'of wonder'**
  String get landingWonder;

  /// Small line above the trips heading.
  ///
  /// In en, this message translates to:
  /// **'Go where you feel most alive'**
  String get landingTripsEyebrow;

  /// First line of the trips heading, before landingTripsAccent.
  ///
  /// In en, this message translates to:
  /// **'There\'s a whole'**
  String get landingTripsTitle;

  /// Second line of the trips heading, in the accent typeface.
  ///
  /// In en, this message translates to:
  /// **'world out there.'**
  String get landingTripsAccent;

  /// Paragraph beside the trips heading, when real trips show.
  ///
  /// In en, this message translates to:
  /// **'From your first flight to your fiftieth, we make it easier to find the places that stay with you.'**
  String get landingTripsIntro;

  /// Small line above the about heading.
  ///
  /// In en, this message translates to:
  /// **'A better way to get away'**
  String get landingAboutEyebrow;

  /// First line of the about heading, before landingAboutAccent.
  ///
  /// In en, this message translates to:
  /// **'Travel more'**
  String get landingAboutTitle;

  /// Second line of the about heading, in the accent typeface.
  ///
  /// In en, this message translates to:
  /// **'meaningfully.'**
  String get landingAboutAccent;

  /// Paragraph of the about section, before the list of what the app does.
  ///
  /// In en, this message translates to:
  /// **'The best trips aren\'t just about where you go. They\'re about how you feel when you get there: looked after, inspired, and fully in the moment. Soon, all of it fits in your pocket.'**
  String get landingAboutBody;

  /// Under a customer review: the trip it is about.
  ///
  /// In en, this message translates to:
  /// **'Reviewed {listing}'**
  String landingQuoteReviewed(String listing);

  /// Screen reader label of a review's stars.
  ///
  /// In en, this message translates to:
  /// **'Rated {rating} out of 5'**
  String landingQuoteStars(int rating);

  /// Small line above the install heading.
  ///
  /// In en, this message translates to:
  /// **'Your next chapter starts here'**
  String get landingInstallEyebrow;

  /// Second line of the install heading, in the accent typeface.
  ///
  /// In en, this message translates to:
  /// **'waiting.'**
  String get landingInstallAccent;

  /// Footer tagline. {year} is the year the agency opened.
  ///
  /// In en, this message translates to:
  /// **'Go further. Feel more. Since {year}.'**
  String landingFooterTagline(String year);

  /// Landing page trips card: the agency's tours
  ///
  /// In en, this message translates to:
  /// **'Tours'**
  String get landingServiceTours;

  /// Landing page trips card: the line above Tours
  ///
  /// In en, this message translates to:
  /// **'For the curious'**
  String get landingServiceToursKicker;

  /// Landing page trips card: what tours are
  ///
  /// In en, this message translates to:
  /// **'Trips with set dates and prices up front, booked in the app.'**
  String get landingServiceToursBody;

  /// Landing page trips card: the agency's hotel stays
  ///
  /// In en, this message translates to:
  /// **'Hotel stays'**
  String get landingServiceHotels;

  /// Landing page trips card: the line above Hotel stays
  ///
  /// In en, this message translates to:
  /// **'For slow mornings'**
  String get landingServiceHotelsKicker;

  /// Landing page trips card: what hotel stays are
  ///
  /// In en, this message translates to:
  /// **'Rooms by the night, chosen by the agency, booked in the app.'**
  String get landingServiceHotelsBody;

  /// Landing page trips card: the agency's visa services
  ///
  /// In en, this message translates to:
  /// **'Visa services'**
  String get landingServiceVisas;

  /// Landing page trips card: the line above Visa services
  ///
  /// In en, this message translates to:
  /// **'For trips abroad'**
  String get landingServiceVisasKicker;

  /// Landing page trips card: what visa services are
  ///
  /// In en, this message translates to:
  /// **'Help with your visa papers, from the agency that books your trip.'**
  String get landingServiceVisasBody;

  /// Explore: the type chip that shows every type
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get catalogAll;

  /// Explore: the type chip for tours
  ///
  /// In en, this message translates to:
  /// **'Tours'**
  String get catalogTours;

  /// Explore: the type chip for hotels
  ///
  /// In en, this message translates to:
  /// **'Hotel stays'**
  String get catalogHotels;

  /// Explore: the type chip for visas
  ///
  /// In en, this message translates to:
  /// **'Visa services'**
  String get catalogVisas;

  /// A listing's cheapest price
  ///
  /// In en, this message translates to:
  /// **'from {price}'**
  String catalogFromPrice(String price);

  /// A listing's average rating and number of reviews
  ///
  /// In en, this message translates to:
  /// **'{average} ({count})'**
  String catalogRating(String average, int count);

  /// What a screen reader says for a rating
  ///
  /// In en, this message translates to:
  /// **'Rated {average} out of 5, from {count, plural, =1{1 review} other{{count} reviews}}'**
  String catalogRatingLabel(String average, int count);

  /// Explore: the agency has no listings
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get catalogEmpty;

  /// Explore: no listing matches the filters
  ///
  /// In en, this message translates to:
  /// **'Nothing matches these filters'**
  String get catalogNoMatch;

  /// Button that removes every filter
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get catalogClearFilters;

  /// Button that opens the orders to sort by
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get catalogSort;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get catalogSortNewest;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get catalogSortPriceLow;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Highest price'**
  String get catalogSortPriceHigh;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Best rated'**
  String get catalogSortRating;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get catalogSortName;

  /// Sort order
  ///
  /// In en, this message translates to:
  /// **'Leaving soonest'**
  String get catalogSortDeparture;

  /// Button that opens the filters, and their title
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get catalogFilters;

  /// Filter field
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get catalogMinPrice;

  /// Filter field
  ///
  /// In en, this message translates to:
  /// **'Highest price'**
  String get catalogMaxPrice;

  /// Error under the highest price
  ///
  /// In en, this message translates to:
  /// **'Must be at least the lowest price'**
  String get catalogPriceOrder;

  /// Filter field: part of a tour stop's name
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get catalogPlace;

  /// Help under the place filter
  ///
  /// In en, this message translates to:
  /// **'A town, island or country code on the tour'**
  String get catalogPlaceHelp;

  /// Button that picks departure dates
  ///
  /// In en, this message translates to:
  /// **'Tours leaving between'**
  String get catalogDeparture;

  /// Button that removes the departure dates
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get catalogClearDates;

  /// Button that applies the filters
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get catalogShowResults;

  /// Which photo shows
  ///
  /// In en, this message translates to:
  /// **'{index} of {count}'**
  String listingPhotoCount(int index, int count);

  /// A listing's video with no description
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get listingVideo;

  /// A listing's document with no description
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get listingDocument;

  /// Shown when a video or document does not open
  ///
  /// In en, this message translates to:
  /// **'This file couldn\'t be opened.'**
  String get listingLinkFailed;

  /// Title above a listing's description
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get listingAbout;

  /// How many adults it takes
  ///
  /// In en, this message translates to:
  /// **'{adults, plural, =1{Up to 1 adult} other{Up to {adults} adults}}'**
  String listingAdults(int adults);

  /// How many adults and kids it takes
  ///
  /// In en, this message translates to:
  /// **'{adults, plural, =1{Up to 1 adult} other{Up to {adults} adults}} and {kids, plural, =1{1 kid} other{{kids} kids}}'**
  String listingAdultsAndKids(int adults, int kids);

  /// A tour's baggage allowance
  ///
  /// In en, this message translates to:
  /// **'{kg} kg of baggage'**
  String listingBaggage(int kg);

  /// A tour's meeting point
  ///
  /// In en, this message translates to:
  /// **'Meet at {place}'**
  String listingMeetAt(String place);

  /// A hotel's check-in time
  ///
  /// In en, this message translates to:
  /// **'Check in from {time}'**
  String listingCheckIn(String time);

  /// A hotel's check-out time
  ///
  /// In en, this message translates to:
  /// **'Check out by {time}'**
  String listingCheckOut(String time);

  /// How long a visa takes
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Ready in 1 day} other{Ready in {days} days}}'**
  String listingProcessing(int days);

  /// How long a visa takes
  ///
  /// In en, this message translates to:
  /// **'Ready in {min}–{max} days'**
  String listingProcessingRange(int min, int max);

  /// How long a visa is valid
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Valid for 1 day} other{Valid for {days} days}}'**
  String listingValidity(int days);

  /// Title above what a tour includes
  ///
  /// In en, this message translates to:
  /// **'What\'s included'**
  String get listingInclusions;

  /// Title above a hotel's amenities
  ///
  /// In en, this message translates to:
  /// **'Amenities'**
  String get listingAmenities;

  /// Title above a visa's requirements
  ///
  /// In en, this message translates to:
  /// **'What you need'**
  String get listingRequirements;

  /// Title above what can be booked
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get listingOptions;

  /// A room's price
  ///
  /// In en, this message translates to:
  /// **'{price} a night'**
  String listingPerNight(String price);

  /// What is left on a tour
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Sold out} =1{1 seat left} other{{count} seats left}}'**
  String listingSeatsLeft(int count);

  /// What is left in a hotel
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Full on these dates} =1{1 room left} other{{count} rooms left}}'**
  String listingRoomsLeft(int count);

  /// How long a stay may be
  ///
  /// In en, this message translates to:
  /// **'Stays of {min}–{max} nights only'**
  String listingNightsBetween(int min, int max);

  /// How long a stay must be
  ///
  /// In en, this message translates to:
  /// **'{min, plural, =1{Stays of 1 night or more only} other{Stays of {min} nights or more only}}'**
  String listingNightsAtLeast(int min);

  /// How long a stay may be
  ///
  /// In en, this message translates to:
  /// **'{max, plural, =1{Stays of 1 night only} other{Stays of up to {max} nights only}}'**
  String listingNightsAtMost(int max);

  /// Button that picks the nights of a stay
  ///
  /// In en, this message translates to:
  /// **'Check dates'**
  String get listingCheckDates;

  /// Shown when the nights typed are more than can be checked at once
  ///
  /// In en, this message translates to:
  /// **'Pick {most} nights or fewer to see what is left.'**
  String listingTooManyNights(int most);

  /// The nights picked
  ///
  /// In en, this message translates to:
  /// **'{dates} · {nights, plural, =1{1 night} other{{nights} nights}}'**
  String listingStay(String dates, int nights);

  /// Shown on a tour whose departure has passed
  ///
  /// In en, this message translates to:
  /// **'This tour has already left.'**
  String get listingTourLeft;

  /// Shown when availability did not load
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t check what\'s available.'**
  String get listingAvailabilityFailed;

  /// Title above a tour's stops
  ///
  /// In en, this message translates to:
  /// **'Where you\'ll go'**
  String get listingItinerary;

  /// A tour stop with its country code
  ///
  /// In en, this message translates to:
  /// **'{place}, {country}'**
  String listingStop(String place, String country);

  /// Title above a listing's reviews
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get listingReviews;

  /// What a screen reader says for a review's stars
  ///
  /// In en, this message translates to:
  /// **'{rating, plural, =1{1 star} other{{rating} stars}} out of 5'**
  String listingStars(int rating);

  /// First part of the heading on Explore; exploreTitleEnd follows in another colour
  ///
  /// In en, this message translates to:
  /// **'Explore the world'**
  String get exploreTitle;

  /// Google sign-in or changing the email failed for a reason the customer cannot act on
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Please try again shortly.'**
  String get firebaseUnavailable;

  /// The password given to change the email is wrong
  ///
  /// In en, this message translates to:
  /// **'That password isn\'t right.'**
  String get firebaseWrongPassword;

  /// The new email is taken
  ///
  /// In en, this message translates to:
  /// **'That email already has an account.'**
  String get firebaseEmailInUse;

  /// The new email was refused
  ///
  /// In en, this message translates to:
  /// **'That email address doesn\'t look right.'**
  String get firebaseInvalidEmail;

  /// Firebase asks to slow down
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Wait a few minutes, then try again.'**
  String get firebaseTooManyRequests;

  /// Label of an email field
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// Label of a password field
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get fieldPassword;

  /// Label of the new password field
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get fieldNewPassword;

  /// Label of the current password field
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get fieldCurrentPassword;

  /// Label of the new email field
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get fieldNewEmail;

  /// Label of the first name field
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get fieldFirstName;

  /// Label of the middle name field
  ///
  /// In en, this message translates to:
  /// **'Middle name (optional)'**
  String get fieldMiddleName;

  /// Label of the last name field
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get fieldLastName;

  /// Label of the contact number field
  ///
  /// In en, this message translates to:
  /// **'Mobile number (optional)'**
  String get fieldContactNumber;

  /// Shown under an empty email field
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailRequired;

  /// Shown under an email field without a real address
  ///
  /// In en, this message translates to:
  /// **'Enter an email like name@example.com'**
  String get emailMalformed;

  /// Shown under an empty password field
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordRequired;

  /// What a new password needs: shown under the field, and as its error
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters, with capital and small letters, a number and a symbol'**
  String get passwordRule;

  /// Shown under an empty first name field
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get firstNameRequired;

  /// Shown under an empty last name field
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get lastNameRequired;

  /// Button that shows the password typed
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get passwordShow;

  /// Button that hides the password typed
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordHide;

  /// Heading of the sign-in screen
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signInHeading;

  /// Button that signs in
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInAction;

  /// Link to the forgot password screen
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get signInForgot;

  /// Button that signs in with Google
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInGoogle;

  /// Between two lines, between the email form and Continue with Google
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get signInOr;

  /// Before the link to sign up
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get signInNew;

  /// Link to the sign-up screen
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpLink;

  /// Heading of the sign-up screen
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signUpHeading;

  /// Button that signs up
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUpAction;

  /// Title of the forgot password screen
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotTitle;

  /// Above the email field on the forgot password screen
  ///
  /// In en, this message translates to:
  /// **'Enter the email you signed up with. We\'ll send a link to choose a new password.'**
  String get forgotIntro;

  /// Button that sends an email with a link
  ///
  /// In en, this message translates to:
  /// **'Send the link'**
  String get sendLink;

  /// Button that returns to sign-in
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// Title once a link has been sent
  ///
  /// In en, this message translates to:
  /// **'Check your inbox'**
  String get checkInbox;

  /// Button that asks to move the account from another agency
  ///
  /// In en, this message translates to:
  /// **'Ask to move here'**
  String get moveAsk;

  /// Link on the sign-in screen to a request to move that is waiting
  ///
  /// In en, this message translates to:
  /// **'Your request to move here'**
  String get moveCard;

  /// Title of the screen that follows a request to move
  ///
  /// In en, this message translates to:
  /// **'Moving here'**
  String get moveTitle;

  /// Title while the other agency decides
  ///
  /// In en, this message translates to:
  /// **'Waiting for {agency}'**
  String movePending(String agency);

  /// Explains a waiting request to move
  ///
  /// In en, this message translates to:
  /// **'They decide whether your account can move to {agency}, and you\'ll get an email either way. Your bookings and payments with them stay with them.'**
  String movePendingBody(String agency);

  /// Button that reads the request again
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get moveCheckAgain;

  /// Button that cancels the request to move
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get moveWithdraw;

  /// Title of a declined request
  ///
  /// In en, this message translates to:
  /// **'{agency} said no'**
  String moveDeclined(String agency);

  /// Shown when a declined request has no reason
  ///
  /// In en, this message translates to:
  /// **'They kept your account. You can still use their app.'**
  String get moveDeclinedBody;

  /// The reason a request was declined
  ///
  /// In en, this message translates to:
  /// **'Their reason: {reason}'**
  String moveDeclinedReason(String reason);

  /// Title of a withdrawn request
  ///
  /// In en, this message translates to:
  /// **'Request withdrawn'**
  String get moveCancelled;

  /// Below the title of a withdrawn request
  ///
  /// In en, this message translates to:
  /// **'Your account stays with {agency}.'**
  String moveCancelledBody(String agency);

  /// Title once the account may move
  ///
  /// In en, this message translates to:
  /// **'You can sign in now'**
  String get moveReleased;

  /// Below the title once the account may move
  ///
  /// In en, this message translates to:
  /// **'Your request has been decided. Sign in here with the same details to finish.'**
  String get moveReleasedBody;

  /// Title for a status the app does not know
  ///
  /// In en, this message translates to:
  /// **'Your request is being handled'**
  String get moveUnknown;

  /// Shown when there is no request
  ///
  /// In en, this message translates to:
  /// **'No request to move'**
  String get moveNone;

  /// Button that closes a finished step
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Heading of the account tab for a guest
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get accountHeading;

  /// Shown to a guest on the account tab
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your details and see where you are signed in.'**
  String get accountGuest;

  /// Row and title of the profile screen
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get accountDetails;

  /// Row and title of the change email screen
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get accountEmail;

  /// Row and title of the change password screen
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPassword;

  /// Row and title of the devices screen
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get accountDevices;

  /// Row on the account tab, and title of the sheet, where the customer picks light or dark colours
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// The app is light or dark as the phone is
  ///
  /// In en, this message translates to:
  /// **'Same as your phone'**
  String get appearanceSystem;

  /// The app is always light
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// The app is always dark
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// Button that signs out
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// Button that deletes the account
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// Title of the notice about an unconfirmed email
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get verifyTitle;

  /// Body of that notice
  ///
  /// In en, this message translates to:
  /// **'Open the link we sent to {email}.'**
  String verifyBody(String email);

  /// Button that sends the link again
  ///
  /// In en, this message translates to:
  /// **'Send it again'**
  String get verifyResend;

  /// Button that saves a form
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Shown once the details are saved
  ///
  /// In en, this message translates to:
  /// **'Details saved'**
  String get profileSaved;

  /// Button that changes the password
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get passwordChange;

  /// Button for a customer who signs in with Google, where a password is asked for
  ///
  /// In en, this message translates to:
  /// **'No password yet? Get a link to set one'**
  String get passwordSetLink;

  /// Shown once the password changed
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get passwordChanged;

  /// Above the change email form
  ///
  /// In en, this message translates to:
  /// **'You sign in with {email}. We\'ll send a link to the new address, and the change happens once you open it.'**
  String emailChangeIntro(String email);

  /// Once the link to a new email is sent
  ///
  /// In en, this message translates to:
  /// **'Open the link we sent to {email}. Until then you keep signing in with {current}.'**
  String emailChangeSent(String email, String current);

  /// Marks the device in use
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get deviceCurrent;

  /// When a device was last used
  ///
  /// In en, this message translates to:
  /// **'Last used {time}'**
  String deviceLastUsed(String time);

  /// When a device signed in, if it was not used since
  ///
  /// In en, this message translates to:
  /// **'Signed in {time}'**
  String deviceSignedInOn(String time);

  /// Button that signs out every other device
  ///
  /// In en, this message translates to:
  /// **'Sign out other devices'**
  String get devicesSignOutOthers;

  /// Once other devices are signed out
  ///
  /// In en, this message translates to:
  /// **'Signed out {count, plural, =1{1 device} other{{count} devices}}'**
  String devicesSignedOut(int count);

  /// Title of the question before deleting
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteTitle;

  /// What deleting the account means
  ///
  /// In en, this message translates to:
  /// **'You\'ll be signed out on every device. You can\'t sign up again with {email} unless the agency restores or clears this account.'**
  String deleteBody(String email);

  /// Button that cancels deleting
  ///
  /// In en, this message translates to:
  /// **'Keep account'**
  String get deleteKeep;

  /// Button that deletes the account
  ///
  /// In en, this message translates to:
  /// **'Delete for good'**
  String get deleteConfirm;

  /// What a screen reader says for a tour's map
  ///
  /// In en, this message translates to:
  /// **'Map of the stops'**
  String get listingMap;

  /// The credit OpenStreetMap asks for on its map; don't translate the name
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get listingMapCredits;

  /// Button on a listing's page that opens the booking form, and that form's title
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookAction;

  /// Above the day a stay starts
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get stayArrive;

  /// Above the day a stay ends
  ///
  /// In en, this message translates to:
  /// **'Check out'**
  String get stayLeave;

  /// How long a stay is, between its two days
  ///
  /// In en, this message translates to:
  /// **'{nights, plural, =1{1 night} other{{nights} nights}}'**
  String stayNights(int nights);

  /// Button that puts the first of an option in the booking
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get bookAdd;

  /// Button that opens the calendar on the booking form
  ///
  /// In en, this message translates to:
  /// **'Pick your nights'**
  String get bookNights;

  /// Shown when a stay is booked without its nights
  ///
  /// In en, this message translates to:
  /// **'Pick your nights first'**
  String get bookNightsRequired;

  /// Shown when the booking form is sent with nothing chosen
  ///
  /// In en, this message translates to:
  /// **'Choose at least one option'**
  String get bookNothingPicked;

  /// Shown when more options are chosen than one booking takes
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{One booking takes up to {count} options}}'**
  String bookTooManyOptions(int count);

  /// Shown in place of the booking form when the listing has no options to book
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing to book here right now.'**
  String get bookNothingToBook;

  /// Label of the counter for how many of an option to book
  ///
  /// In en, this message translates to:
  /// **'How many'**
  String get bookQuantity;

  /// Label of the counter for adults
  ///
  /// In en, this message translates to:
  /// **'Adults'**
  String get bookAdults;

  /// Label of the counter for kids
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get bookKids;

  /// Screen reader label of a counter's plus button
  ///
  /// In en, this message translates to:
  /// **'One more: {what}'**
  String bookMore(String what);

  /// Screen reader label of a counter's minus button
  ///
  /// In en, this message translates to:
  /// **'One fewer: {what}'**
  String bookFewer(String what);

  /// Shown at an option when more are chosen than are left
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None left} other{Only {count} left}}'**
  String bookOnlyLeft(int count);

  /// Label of a booking question that may be left empty
  ///
  /// In en, this message translates to:
  /// **'{question} (optional)'**
  String bookOptional(String question);

  /// Shown under a required booking question left empty
  ///
  /// In en, this message translates to:
  /// **'Answer this question'**
  String get bookAnswerRequired;

  /// Shown under a booking question that takes a number, when it is not one
  ///
  /// In en, this message translates to:
  /// **'Give a number'**
  String get bookAnswerNumber;

  /// Button that answers a booking question with a date
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get bookPickDate;

  /// Answer to a yes or no booking question
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get bookYes;

  /// Answer to a yes or no booking question
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get bookNo;

  /// Label of a total amount
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get bookTotal;

  /// Button that sends the booking
  ///
  /// In en, this message translates to:
  /// **'Book now'**
  String get bookSend;

  /// Under the booking form, when the agency takes card payments
  ///
  /// In en, this message translates to:
  /// **'The agency confirms every booking. You can pay as soon as you\'ve booked.'**
  String get bookPayNote;

  /// Under the booking form, when the agency takes no card payments
  ///
  /// In en, this message translates to:
  /// **'The agency confirms every booking. You pay at the agency.'**
  String get bookPayAtAgencyNote;

  /// Shown when it is not known whether a booking went through
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t tell whether this was booked. Try again without changing anything: you won\'t be booked twice. It shows under My bookings once it is there.'**
  String get bookUnsure;

  /// Shown briefly after booking
  ///
  /// In en, this message translates to:
  /// **'Booked. The agency will confirm it.'**
  String get bookSent;

  /// Heading of the bookings tab
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get bookingsTitle;

  /// Title of the bookings tab while there are none
  ///
  /// In en, this message translates to:
  /// **'No bookings yet'**
  String get bookingsEmptyTitle;

  /// Under the title of the bookings tab while there are none
  ///
  /// In en, this message translates to:
  /// **'What you book shows here, with what\'s left to pay.'**
  String get bookingsEmpty;

  /// Button on the empty bookings tab that opens Explore
  ///
  /// In en, this message translates to:
  /// **'Find a trip'**
  String get bookingsExplore;

  /// A booking of several listings: the first one's name and how many others
  ///
  /// In en, this message translates to:
  /// **'{name} and {count} more'**
  String bookingMoreListings(String name, int count);

  /// A booking's reference, shown under its name
  ///
  /// In en, this message translates to:
  /// **'Booking {reference}'**
  String bookingNumber(String reference);

  /// When a booking was made
  ///
  /// In en, this message translates to:
  /// **'Booked on {date}'**
  String bookingMadeOn(String date);

  /// Status of a booking the agency has not decided on
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get bookingPending;

  /// Status of a booking the agency has approved
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get bookingApproved;

  /// Status of a booking the agency turned down
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get bookingRejected;

  /// Status of a cancelled booking
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get bookingCancelled;

  /// Status of a booking nobody paid or approved in time
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get bookingExpired;

  /// Status of a trip or stay that has started
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get bookingCheckedIn;

  /// Status of a trip or stay that is over
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get bookingCompleted;

  /// Status of a trip or stay the customer did not come to
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get bookingNoShow;

  /// Payment status of a booking
  ///
  /// In en, this message translates to:
  /// **'Not paid'**
  String get bookingUnpaid;

  /// Payment status of a booking
  ///
  /// In en, this message translates to:
  /// **'Partly paid'**
  String get bookingPartlyPaid;

  /// Payment status of a booking, and the label of the amount paid
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get bookingPaid;

  /// Payment status of a booking, and the label of the amount returned
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get bookingRefunded;

  /// Payment status of a booking
  ///
  /// In en, this message translates to:
  /// **'Partly refunded'**
  String get bookingPartlyRefunded;

  /// Why a booking was turned down, in the agency's words
  ///
  /// In en, this message translates to:
  /// **'The agency declined this booking: {reason}'**
  String bookingRejectedWhy(String reason);

  /// Shown on a booking turned down without a reason
  ///
  /// In en, this message translates to:
  /// **'The agency declined this booking.'**
  String get bookingRejectedNote;

  /// Shown on an expired booking
  ///
  /// In en, this message translates to:
  /// **'It wasn\'t paid or approved in time, so it was released.'**
  String get bookingExpiredNote;

  /// Title above a booking's options
  ///
  /// In en, this message translates to:
  /// **'What you booked'**
  String get bookingWhat;

  /// How many of an option were booked
  ///
  /// In en, this message translates to:
  /// **'{quantity} × {option}'**
  String bookingLine(int quantity, String option);

  /// Guests on a booking
  ///
  /// In en, this message translates to:
  /// **'{adults, plural, =1{1 adult} other{{adults} adults}}'**
  String bookingAdults(int adults);

  /// Guests on a booking
  ///
  /// In en, this message translates to:
  /// **'{adults, plural, =1{1 adult} other{{adults} adults}}, {kids, plural, =1{1 kid} other{{kids} kids}}'**
  String bookingAdultsAndKids(int adults, int kids);

  /// Label of the amount still owed on a booking
  ///
  /// In en, this message translates to:
  /// **'Left to pay'**
  String get bookingBalance;

  /// The deadline to pay a booking or have it approved
  ///
  /// In en, this message translates to:
  /// **'Held for you until {time}'**
  String bookingHeldUntil(String time);

  /// Time left to pay, a day or more
  ///
  /// In en, this message translates to:
  /// **'{days} d {hours} h left'**
  String bookingDaysLeft(int days, int hours);

  /// Time left to pay, an hour or more
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min left'**
  String bookingHoursLeft(int hours, int minutes);

  /// Time left to pay, under an hour
  ///
  /// In en, this message translates to:
  /// **'{minutes} min left'**
  String bookingMinutesLeft(int minutes);

  /// Time left to pay, under a minute
  ///
  /// In en, this message translates to:
  /// **'Less than a minute left'**
  String get bookingMomentsLeft;

  /// Shown when the time to pay has run out but the booking has not been released yet
  ///
  /// In en, this message translates to:
  /// **'The hold is over, so this can go to someone else at any moment.'**
  String get bookingHoldOver;

  /// Button that opens Stripe's payment page
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// Under the pay button
  ///
  /// In en, this message translates to:
  /// **'Opens Stripe\'s secure page in your browser.'**
  String get payOnStripe;

  /// Shown in place of the pay button when the agency takes no card payments
  ///
  /// In en, this message translates to:
  /// **'Pay at the agency. It shows here once they record it.'**
  String get payAtAgency;

  /// Shown after coming back from the payment page
  ///
  /// In en, this message translates to:
  /// **'Checking for your payment…'**
  String get payChecking;

  /// Shown when no payment arrived shortly after coming back from the payment page
  ///
  /// In en, this message translates to:
  /// **'No payment yet. If you did pay, it can take a minute: pull down to check again.'**
  String get payNotYet;

  /// Shown when a payment arrived
  ///
  /// In en, this message translates to:
  /// **'Payment received. Thank you!'**
  String get payArrived;

  /// Shown when Stripe's page did not open
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t open the payment page.'**
  String get payPageFailed;

  /// Title above a booking's payments
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get paymentsTitle;

  /// Shown when a booking's payments did not load
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the payments.'**
  String get paymentsFailed;

  /// How a payment was made
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentCash;

  /// How a payment was made
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paymentCard;

  /// How a payment was made: through Stripe
  ///
  /// In en, this message translates to:
  /// **'Card, online'**
  String get paymentOnline;

  /// How a payment was made
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get paymentTransfer;

  /// A payment made in a way the app does not know
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentOther;

  /// Status of a payment
  ///
  /// In en, this message translates to:
  /// **'On its way'**
  String get paymentPending;

  /// Status of a payment
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get paymentFailed;

  /// Title above a booking's refund requests
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get refundsTitle;

  /// Status of a refund request
  ///
  /// In en, this message translates to:
  /// **'Waiting for the agency'**
  String get refundRequested;

  /// Status of a refund request
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get refundApproved;

  /// Status of a refund request
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get refundRejected;

  /// Status of a refund that was paid out
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get refundProcessed;

  /// Status of a refund that could not be paid out yet
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get refundFailed;

  /// Under a refund that could not be paid out yet
  ///
  /// In en, this message translates to:
  /// **'It couldn\'t be paid out yet. The agency still owes you this.'**
  String get refundFailedNote;

  /// What the agency said about a refund request
  ///
  /// In en, this message translates to:
  /// **'The agency: {reason}'**
  String refundDecision(String reason);

  /// Button that opens the refund form, and that form's title
  ///
  /// In en, this message translates to:
  /// **'Ask for a refund'**
  String get refundAsk;

  /// On the refund form
  ///
  /// In en, this message translates to:
  /// **'The agency decides, and tells you how the money comes back. A full refund cancels the booking.'**
  String get refundNote;

  /// Shown in place of the refund form when the booking cannot be refunded
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing to refund on this booking right now.'**
  String get refundNotNow;

  /// Choice on the refund form: all that can be asked back
  ///
  /// In en, this message translates to:
  /// **'Everything, {amount}'**
  String refundAll(String amount);

  /// Choice on the refund form
  ///
  /// In en, this message translates to:
  /// **'Part of it'**
  String get refundPart;

  /// Label of the amount field on the refund form
  ///
  /// In en, this message translates to:
  /// **'How much'**
  String get refundAmount;

  /// Shown under the amount field when it is empty or too much
  ///
  /// In en, this message translates to:
  /// **'Enter an amount up to {most}'**
  String refundAmountRule(String most);

  /// Label of the reason field on the refund form
  ///
  /// In en, this message translates to:
  /// **'Why do you want it back?'**
  String get refundReason;

  /// Shown under an empty reason field
  ///
  /// In en, this message translates to:
  /// **'Tell the agency why'**
  String get refundReasonRequired;

  /// Button that sends the refund request
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get refundSend;

  /// Shown briefly after asking for a refund
  ///
  /// In en, this message translates to:
  /// **'Request sent. The agency will decide.'**
  String get refundSent;

  /// Button that cancels a booking
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// Title of the dialog that asks before cancelling
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get cancelTitle;

  /// In the dialog that asks before cancelling
  ///
  /// In en, this message translates to:
  /// **'Your places are released straight away. This can\'t be undone.'**
  String get cancelBody;

  /// In the dialog that asks before cancelling a booking paid in full
  ///
  /// In en, this message translates to:
  /// **'Cancelling doesn\'t return the {amount} you paid. Ask for a refund afterwards.'**
  String cancelPaid(String amount);

  /// In the dialog that asks before cancelling a partly paid booking
  ///
  /// In en, this message translates to:
  /// **'Cancelling doesn\'t return the {amount} you paid. Contact the agency about it.'**
  String cancelPartlyPaid(String amount);

  /// Label of the reason field when cancelling
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get cancelReason;

  /// Takes back the choice made for an optional booking question
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get bookNoAnswer;

  /// Tooltip of the button that takes back the date given for an optional booking question
  ///
  /// In en, this message translates to:
  /// **'Clear the date'**
  String get bookClearDate;

  /// Button that closes the cancel dialog
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get cancelKeep;

  /// Shown briefly after cancelling
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled.'**
  String get cancelDone;

  /// Row in the account tab that opens the customer's bookings, when there is no bookings tab
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get accountBookings;

  /// Last word of the heading on Explore, after exploreTitle
  ///
  /// In en, this message translates to:
  /// **'together'**
  String get exploreTitleEnd;

  /// Under the heading on Explore
  ///
  /// In en, this message translates to:
  /// **'Find a tour, a hotel stay or help with your visa, and book it here.'**
  String get exploreIntro;

  /// Hint in the search field on Explore: a listing's name, or a place a tour stops at
  ///
  /// In en, this message translates to:
  /// **'Search by name or place'**
  String get exploreSearch;

  /// Tooltip of the button that empties the search field on Explore
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get exploreSearchClear;

  /// Heading of the row of listings with good reviews
  ///
  /// In en, this message translates to:
  /// **'Loved by travellers'**
  String get exploreLoved;

  /// Heading of the list on Explore while every type shows
  ///
  /// In en, this message translates to:
  /// **'All trips and services'**
  String get exploreAll;

  /// How long a tour takes, on its card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String catalogDays(int count);

  /// Under the heading on the bookings tab
  ///
  /// In en, this message translates to:
  /// **'See what is coming up, pay, and find your travel details.'**
  String get bookingsIntro;

  /// Shows the bookings still to come
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get bookingsUpcoming;

  /// Shows the bookings that are over
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get bookingsPast;

  /// Shows the bookings that were cancelled, rejected or expired
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get bookingsCancelled;

  /// A group of bookings and how many are in it, once all are loaded
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String bookingsCount(String label, int count);

  /// Shown under Upcoming when there are only other bookings
  ///
  /// In en, this message translates to:
  /// **'Nothing coming up'**
  String get bookingsNoneUpcoming;

  /// Shown under Past when it is empty
  ///
  /// In en, this message translates to:
  /// **'No past bookings'**
  String get bookingsNonePast;

  /// Shown under Cancelled when it is empty
  ///
  /// In en, this message translates to:
  /// **'No cancelled bookings'**
  String get bookingsNoneCancelled;

  /// How soon a booked stay starts
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Today} =1{Tomorrow} other{In {days} days}}'**
  String bookingStartsIn(int days);

  /// Title bar of one booking's page
  ///
  /// In en, this message translates to:
  /// **'Your booking'**
  String get bookingPageTitle;

  /// Button on a booking card
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get bookingView;

  /// Button on a booking card with something left to pay
  ///
  /// In en, this message translates to:
  /// **'View and pay'**
  String get bookingViewAndPay;

  /// Title of the card with the ways to reach the agency
  ///
  /// In en, this message translates to:
  /// **'Need help with a booking?'**
  String get bookingHelpTitle;

  /// Button that calls the agency
  ///
  /// In en, this message translates to:
  /// **'Call {phone}'**
  String bookingHelpCall(String phone);

  /// Tapping to call or email the agency did nothing
  ///
  /// In en, this message translates to:
  /// **'No app on this phone can open that.'**
  String get bookingHelpFailed;

  /// Button that writes to the agency
  ///
  /// In en, this message translates to:
  /// **'Send an email'**
  String get bookingHelpEmail;

  /// Label of the heart of a trip that is not saved
  ///
  /// In en, this message translates to:
  /// **'Save {name}'**
  String saveTrip(String name);

  /// Label of the heart of a saved trip
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from saved trips'**
  String unsaveTrip(String name);

  /// Shown after a guest who tapped a heart has signed in
  ///
  /// In en, this message translates to:
  /// **'{name} is in your saved trips.'**
  String savedDone(String name);

  /// Row and title of the list of saved trips
  ///
  /// In en, this message translates to:
  /// **'Saved trips'**
  String get savedTitle;

  /// Shown when no trip is saved
  ///
  /// In en, this message translates to:
  /// **'No saved trips yet'**
  String get savedEmptyTitle;

  /// Shown under savedEmptyTitle
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a trip to keep it here.'**
  String get savedEmpty;

  /// Shown after a trip was taken off the list of saved trips
  ///
  /// In en, this message translates to:
  /// **'Removed from saved trips.'**
  String get savedRemoved;

  /// Button that takes back what was just done
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Under the heading of the Alerts tab: how many alerts are unread
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{You\'re all caught up.} =1{1 new since you last looked.} other{{count} new since you last looked.}}'**
  String alertsIntro(int count);

  /// Read out with the Alerts tab, for the number on its icon
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unread} other{{count} unread}}'**
  String alertsUnread(int count);

  /// Button on the Alerts tab
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get alertsMarkAll;

  /// Read out with an unread alert, for its dot
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get alertsNew;

  /// Shown when there is no news
  ///
  /// In en, this message translates to:
  /// **'No alerts yet'**
  String get alertsEmptyTitle;

  /// Shown under alertsEmptyTitle
  ///
  /// In en, this message translates to:
  /// **'News about your bookings, payments and account shows up here.'**
  String get alertsEmpty;

  /// Button on a booking that can be reviewed, and title of the form
  ///
  /// In en, this message translates to:
  /// **'Leave a review'**
  String get reviewLeave;

  /// Question above the stars
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get reviewQuestion;

  /// Label of one star of five
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String reviewStars(int count);

  /// What one star means
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get reviewWord1;

  /// What two stars mean
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get reviewWord2;

  /// What three stars mean
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get reviewWord3;

  /// What four stars mean
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get reviewWord4;

  /// What five stars mean
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get reviewWord5;

  /// Shown when the form is sent without stars
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate it.'**
  String get reviewStarsRequired;

  /// Field for a review's title
  ///
  /// In en, this message translates to:
  /// **'Title (optional)'**
  String get reviewTitleField;

  /// Field for a review's words
  ///
  /// In en, this message translates to:
  /// **'Your review (optional)'**
  String get reviewContentField;

  /// Under the review form
  ///
  /// In en, this message translates to:
  /// **'Your name and review show on the trip\'s page for everyone.'**
  String get reviewNote;

  /// Button that sends the review
  ///
  /// In en, this message translates to:
  /// **'Post review'**
  String get reviewSend;

  /// Shown once the review was sent
  ///
  /// In en, this message translates to:
  /// **'Thank you. Your review is on the trip\'s page.'**
  String get reviewSent;

  /// Shown instead of the form
  ///
  /// In en, this message translates to:
  /// **'This booking can\'t be reviewed. It has to be paid in full first.'**
  String get reviewNotNow;

  /// Navigation tab and heading: the assistant and agents
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get tabHelp;

  /// Under the heading of the Help tab
  ///
  /// In en, this message translates to:
  /// **'Ask the assistant, or talk to a person.'**
  String get helpIntro;

  /// Card on the Help tab, button, and title of the chat screen
  ///
  /// In en, this message translates to:
  /// **'Talk to an agent'**
  String get chatTitle;

  /// On the card, when there is no chat
  ///
  /// In en, this message translates to:
  /// **'Chat with our staff here in the app.'**
  String get chatCardNote;

  /// On the card, and heading while nobody took the chat
  ///
  /// In en, this message translates to:
  /// **'Waiting for an agent'**
  String get chatCardWaiting;

  /// On the card during a chat
  ///
  /// In en, this message translates to:
  /// **'You\'re chatting with {name}.'**
  String chatCardActive(String name);

  /// On the card during a chat whose agent has no name
  ///
  /// In en, this message translates to:
  /// **'Your chat is open.'**
  String get chatCardActiveNoName;

  /// Title of the chat screen once an agent took it
  ///
  /// In en, this message translates to:
  /// **'Chat with {name}'**
  String chatWith(String name);

  /// Above the form that asks for a chat
  ///
  /// In en, this message translates to:
  /// **'Tell us what you need. When an agent is free, they answer right here.'**
  String get chatAskIntro;

  /// Field for the first message
  ///
  /// In en, this message translates to:
  /// **'How can we help?'**
  String get chatMessageField;

  /// The first message is empty
  ///
  /// In en, this message translates to:
  /// **'Write what you need help with.'**
  String get chatMessageRequired;

  /// Button that asks for a chat
  ///
  /// In en, this message translates to:
  /// **'Ask for an agent'**
  String get chatStart;

  /// Button shown when the profile lacks a name or number
  ///
  /// In en, this message translates to:
  /// **'Add my details'**
  String get chatAddDetails;

  /// While nobody took the chat
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent your message. You can leave this screen and come back.'**
  String get chatWaitingNote;

  /// After ten minutes without an agent
  ///
  /// In en, this message translates to:
  /// **'Our agents are busy right now. Your message is still waiting for them.'**
  String get chatBusyNote;

  /// Button that withdraws the chat
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get chatWithdraw;

  /// Shown once the chat is withdrawn
  ///
  /// In en, this message translates to:
  /// **'Your request is cancelled.'**
  String get chatWithdrawn;

  /// At the start of the messages
  ///
  /// In en, this message translates to:
  /// **'{name} joined the chat.'**
  String chatJoined(String name);

  /// Hint of the message field
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get chatWrite;

  /// Label of the send button
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// Under a message still on its way
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get chatSending;

  /// Read out before a message of the customer
  ///
  /// In en, this message translates to:
  /// **'You said'**
  String get chatSaidByYou;

  /// Read out before a message of the agent
  ///
  /// In en, this message translates to:
  /// **'The agent said'**
  String get chatSaidByAgent;

  /// Button that ends the chat
  ///
  /// In en, this message translates to:
  /// **'End chat'**
  String get chatEnd;

  /// Title of the question before ending it
  ///
  /// In en, this message translates to:
  /// **'End this chat?'**
  String get chatEndTitle;

  /// Body of the question before ending it
  ///
  /// In en, this message translates to:
  /// **'The agent can\'t answer any more after that. You can always start a new chat.'**
  String get chatEndBody;

  /// Button that keeps the chat
  ///
  /// In en, this message translates to:
  /// **'Keep chatting'**
  String get chatKeep;

  /// In the place of the message field
  ///
  /// In en, this message translates to:
  /// **'This chat has ended.'**
  String get chatEnded;

  /// Button after a chat ended
  ///
  /// In en, this message translates to:
  /// **'Start a new chat'**
  String get chatNew;

  /// The Firebase session is missing
  ///
  /// In en, this message translates to:
  /// **'To chat, sign in once more. Your chat needs a fresh sign-in on this phone.'**
  String get chatSignInAgain;

  /// Button that signs out and opens sign-in
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get chatSignIn;

  /// Sending was refused
  ///
  /// In en, this message translates to:
  /// **'Your message didn\'t go through. Try sending it again.'**
  String get chatRefused;

  /// The messages could not be read
  ///
  /// In en, this message translates to:
  /// **'The messages can\'t be loaded right now.'**
  String get chatUnreadable;

  /// Heading of the assistant on the Help tab
  ///
  /// In en, this message translates to:
  /// **'Ask the assistant'**
  String get assistantTitle;

  /// Under assistantTitle
  ///
  /// In en, this message translates to:
  /// **'Quick answers about our trips and how booking works.'**
  String get assistantNote;

  /// Suggested question
  ///
  /// In en, this message translates to:
  /// **'What trips do you have?'**
  String get assistantAsk1;

  /// Suggested question
  ///
  /// In en, this message translates to:
  /// **'How do I book?'**
  String get assistantAsk2;

  /// Suggested question
  ///
  /// In en, this message translates to:
  /// **'How much is the deposit?'**
  String get assistantAsk3;

  /// Hint of the question field
  ///
  /// In en, this message translates to:
  /// **'Ask a question…'**
  String get assistantHint;

  /// Always under the question field
  ///
  /// In en, this message translates to:
  /// **'Answers come from Google\'s AI and can be wrong. Don\'t share personal details.'**
  String get assistantFinePrint;

  /// Read out while the answer is awaited
  ///
  /// In en, this message translates to:
  /// **'The assistant is writing…'**
  String get assistantThinking;

  /// Read out before an answer
  ///
  /// In en, this message translates to:
  /// **'The assistant said'**
  String get assistantSaid;

  /// Button that clears the questions and answers
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get assistantClear;

  /// The assistant could not be reached
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and ask again.'**
  String get assistantOffline;

  /// Out of free answers
  ///
  /// In en, this message translates to:
  /// **'The assistant is busy right now. Try again in a while, or talk to an agent.'**
  String get assistantBusy;

  /// The model declined
  ///
  /// In en, this message translates to:
  /// **'The assistant can\'t answer that one. An agent can help you.'**
  String get assistantRefused;

  /// The assistant does not work
  ///
  /// In en, this message translates to:
  /// **'The assistant isn\'t available right now. An agent can help you.'**
  String get assistantUnavailable;

  /// Title of the notice before the first question
  ///
  /// In en, this message translates to:
  /// **'Before you ask'**
  String get assistantNoticeTitle;

  /// In the notice
  ///
  /// In en, this message translates to:
  /// **'Google\'s AI writes the answers. Google can use what you type to improve its products, and people may read it.'**
  String get assistantNoticeGoogle;

  /// In the notice
  ///
  /// In en, this message translates to:
  /// **'Don\'t type names, passport or card numbers, or anything else that is private.'**
  String get assistantNoticePrivate;

  /// In the notice
  ///
  /// In en, this message translates to:
  /// **'The app sends only your questions, not your name, bookings or account.'**
  String get assistantNoticeSent;

  /// In the notice
  ///
  /// In en, this message translates to:
  /// **'Answers can be wrong. Prices and dates on the trip\'s page are the ones that count.'**
  String get assistantNoticeWrong;

  /// In the notice
  ///
  /// In en, this message translates to:
  /// **'The assistant is only for people aged 18 or older.'**
  String get assistantNoticeAdult;

  /// Button that accepts the notice
  ///
  /// In en, this message translates to:
  /// **'I\'m 18 or older, continue'**
  String get assistantAccept;

  /// Button that closes a question without doing anything
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// Above the messages when listening for new ones failed
  ///
  /// In en, this message translates to:
  /// **'New messages can\'t be loaded right now.'**
  String get chatStalled;

  /// Button that opens the agency's Messenger chat
  ///
  /// In en, this message translates to:
  /// **'Message us'**
  String get bookingHelpMessenger;

  /// Shown on Explore when a search finds no listing
  ///
  /// In en, this message translates to:
  /// **'Nothing found for “{words}”'**
  String exploreNothingFound(String words);

  /// Heading over the row of places the tours stop at
  ///
  /// In en, this message translates to:
  /// **'Where we go'**
  String get exploreDestinations;

  /// How many tours stop at a place, under its name
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 trip} other{{count} trips}}'**
  String exploreTripCount(int count);

  /// Heading over the tours that stop at a place
  ///
  /// In en, this message translates to:
  /// **'Trips to {place}'**
  String exploreTripsTo(String place);

  /// Button that opens the calendar for a package booked for one day
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get bookDay;

  /// Shown when a package is sent without its day
  ///
  /// In en, this message translates to:
  /// **'Pick a day first'**
  String get bookDayRequired;

  /// Button on a booking that opens the page of what was booked
  ///
  /// In en, this message translates to:
  /// **'See the trip'**
  String get bookingSeeTrip;

  /// Shown when a booking for several listings is reviewed without choosing one
  ///
  /// In en, this message translates to:
  /// **'Choose which one to review.'**
  String get reviewWhichRequired;

  /// Button on a booking that opens the camera to scan a tour stop's QR code
  ///
  /// In en, this message translates to:
  /// **'Scan to check in'**
  String get checkInScan;

  /// Button on a booking that shows its QR code for a hotel's front desk
  ///
  /// In en, this message translates to:
  /// **'Show my code'**
  String get checkInShow;

  /// Title bar of the check-in screens
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkInTitle;

  /// Under the camera while it looks for a code
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the code on your guide\'s phone.'**
  String get checkInScanHint;

  /// While the scanned code is sent
  ///
  /// In en, this message translates to:
  /// **'Checking you in…'**
  String get checkInSending;

  /// Title once checking in worked
  ///
  /// In en, this message translates to:
  /// **'You\'re checked in'**
  String get checkInDone;

  /// Where and when the customer checked in on a tour
  ///
  /// In en, this message translates to:
  /// **'{stop}, {time}'**
  String checkInDoneAt(String stop, String time);

  /// Once a hotel has checked the customer in
  ///
  /// In en, this message translates to:
  /// **'Enjoy your stay.'**
  String get checkInDoneStay;

  /// Title when checking in did not work; the reason is under it
  ///
  /// In en, this message translates to:
  /// **'You\'re not checked in'**
  String get checkInFailed;

  /// Button that opens the camera for another code
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get checkInScanAgain;

  /// Button that leaves check-in
  ///
  /// In en, this message translates to:
  /// **'Back to the booking'**
  String get checkInBack;

  /// Read by a screen reader for the QR code
  ///
  /// In en, this message translates to:
  /// **'Your check-in code'**
  String get checkInCodeLabel;

  /// Under the QR code of a booking
  ///
  /// In en, this message translates to:
  /// **'Show this code at the front desk when you arrive.'**
  String get checkInShowHint;

  /// When the customer has not allowed the camera
  ///
  /// In en, this message translates to:
  /// **'The app needs the camera to scan the code. If your phone doesn\'t ask, allow the camera for this app in your phone\'s settings, then try again.'**
  String get checkInCameraDenied;

  /// When the camera cannot start
  ///
  /// In en, this message translates to:
  /// **'The camera didn\'t start. Close other apps that use it, then try again.'**
  String get checkInCameraFailed;

  /// Small line above 'Android' on the landing page's app button, while the app is not out yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon on'**
  String get landingAppComingSoon;

  /// Small line above 'Android' on the landing page's app button, once the app can be downloaded.
  ///
  /// In en, this message translates to:
  /// **'Download for'**
  String get landingAppDownload;

  /// Small line above 'Uptodown' on the landing page's second app button.
  ///
  /// In en, this message translates to:
  /// **'Also on'**
  String get landingAppAlsoOn;

  /// The name of an app store. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'Uptodown'**
  String get landingUptodown;

  /// Under the landing page's app button, once the app can be downloaded: how to install it.
  ///
  /// In en, this message translates to:
  /// **'On your Android phone, open the downloaded file to install the app. Android asks once to allow it.'**
  String get landingInstallHint;

  /// The phone system the app is for. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'Android'**
  String get landingAndroid;

  /// Shown when a visitor taps the app button before the app is out.
  ///
  /// In en, this message translates to:
  /// **'Coming soon. The app isn\'t out yet.'**
  String get landingAppNotOutYet;

  /// Screen reader label of the app button while the app is not out yet.
  ///
  /// In en, this message translates to:
  /// **'Android app: coming soon'**
  String get landingAppComingSoonLabel;

  /// Notice over the tabs when a newer version can be downloaded
  ///
  /// In en, this message translates to:
  /// **'Version {version} of the app is out.'**
  String updateReady(String version);

  /// Button that hides the new version notice until the next start
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// Button that opens the page of the new version
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get updateDownload;

  /// When the page of the new version cannot be opened
  ///
  /// In en, this message translates to:
  /// **'The download page didn\'t open. Try again.'**
  String get updateFailed;

  /// Big decorative words above landingWonder in the hero, e.g. "360°". Empty shows neither: an agency gives its own (agencies/README.md).
  ///
  /// In en, this message translates to:
  /// **''**
  String get landingWonderMark;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
