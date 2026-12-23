import 'package:dgte_degrees/features/catalog/data/booking_question.dart';
import 'package:dgte_degrees/features/catalog/data/itinerary.dart';
import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/listing_option.dart';
import 'package:dgte_degrees/features/catalog/data/listing_profile.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:flutter/foundation.dart';

/// A listing's whole page (docs/API.md, `GET listings/{slug}`): what a list shows of it (the
/// [summary]) and the rest.
@immutable
class Listing {
  const Listing({
    required this.summary,
    required this.description,
    required this.profile,
    required this.options,
    required this.media,
    required this.reviews,
    required this.bookingQuestions,
    required this.itinerary,
  });

  factory Listing.fromJson(Map<String, Object?> json) {
    final summary = ListingSummary.fromJson(json);
    final itinerary = json['itinerary'] as Map<String, Object?>?;
    return Listing(
      summary: summary,
      description: json['description'] as String?,
      profile: ListingProfile.of(
        summary.type,
        json['profile'] as Map<String, Object?>?,
      ),
      options: _list(json['options'], ListingOption.fromJson),
      media: _list(json['media'], ListingMedia.fromJson),
      reviews: _list(json['reviews'], ListingReview.fromJson),
      bookingQuestions: _list(
        json['booking_questions'],
        BookingQuestion.fromJson,
      ),
      itinerary: itinerary == null ? null : Itinerary.fromJson(itinerary),
    );
  }

  final ListingSummary summary;
  final String? description;
  final ListingProfile? profile;

  /// What can be booked, cheapest first.
  final List<ListingOption> options;

  /// Pictures, videos and documents, in the agency's order.
  final List<ListingMedia> media;

  /// The ten most recent.
  final List<ListingReview> reviews;
  final List<BookingQuestion> bookingQuestions;

  /// Set on tours only.
  final Itinerary? itinerary;

  /// Whether any of its options is counted this way.
  bool has(OptionAvailability kind) =>
      options.any((option) => option.availability == kind);
}

List<T> _list<T>(Object? json, T Function(Map<String, Object?> json) item) => [
  for (final entry in json as List<Object?>? ?? const <Object?>[])
    item(entry! as Map<String, Object?>),
];
