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

  /// The app's short name, shown in the task switcher until the agency's own display name is loaded.
  ///
  /// In en, this message translates to:
  /// **'360 Degrees'**
  String get appTitle;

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
  /// **'Notifications'**
  String get tabNotifications;

  /// Bottom navigation tab: the customer's account and settings.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get tabAccount;

  /// Title of the sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// Shown on a screen that is not built yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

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
  /// **'It doesn\'t know which agency to connect to. Start it with flutter run and the --dart-define values in README.md.'**
  String get missingSettingsBody;

  /// Top bar button on the web landing page: scrolls to the section about installing the app.
  ///
  /// In en, this message translates to:
  /// **'Get the app'**
  String get landingGetTheApp;

  /// Small line above a store name on a store button, while the app is not in that store yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon on'**
  String get landingStoreComingSoon;

  /// The Android app store's name. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get landingGooglePlay;

  /// The iPhone app store's name, as it reads after 'Coming soon on'.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get landingAppStore;

  /// Shown when a visitor taps a store button whose app is not out yet. {store} is Google Play or App Store.
  ///
  /// In en, this message translates to:
  /// **'{store}: coming soon. The app isn\'t out yet.'**
  String landingStoreNotOutYet(String store);

  /// Screen reader label of a store button while the app is not in that store yet.
  ///
  /// In en, this message translates to:
  /// **'{store}: coming soon'**
  String landingStoreComingSoonLabel(String store);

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
  /// **'The {agencyName} app is coming soon to Android and iPhone. Turn your “one day” into a departure date.'**
  String landingInstallBody(String agencyName);

  /// Footer copyright line.
  ///
  /// In en, this message translates to:
  /// **'© {year} {agencyName}'**
  String landingCopyright(String year, String agencyName);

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

  /// Small line above a store name on a store button, once the app is in that store.
  ///
  /// In en, this message translates to:
  /// **'Get it on'**
  String get landingStoreGetItOn;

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

  /// Paragraph under the landing page headline. It advertises the mobile app.
  ///
  /// In en, this message translates to:
  /// **'Beautiful places, brilliant people, and one easy way to book them. {agencyName}, your travel agency in Dumaguete City, is bringing its tours, hotel stays and visa services to an app.'**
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

  /// Text on the drawing of the app on a phone.
  ///
  /// In en, this message translates to:
  /// **'Where will you go next?'**
  String get landingPhoneScreenTitle;

  /// Button text on the drawing of the app on a phone (not a real button).
  ///
  /// In en, this message translates to:
  /// **'Start exploring'**
  String get landingPhoneScreenButton;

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
