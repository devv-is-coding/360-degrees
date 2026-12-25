import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/catalog/data/listing_media.dart';
import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/data/listing_showcase.dart';
import 'package:dgte_degrees/features/catalog/data/listing_summary.dart';
import 'package:dgte_degrees/features/catalog/data/media_type.dart';
import 'package:dgte_degrees/features/landing/data/landing_photo.dart';
import 'package:dgte_degrees/features/landing/data/landing_showcase.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

ListingSummary _listing(String slug, {String? image, String type = 'tour'}) =>
    ListingSummary.fromJson({
      ...fixture('catalog/listing.json')! as Map<String, Object?>,
      'slug': slug,
      'image_url': image,
      'type': type,
    });

ListingMedia _photo(String url, {bool featured = false, String? about}) =>
    ListingMedia(
      url: Uri.parse(url),
      type: MediaType.image,
      description: about,
      featured: featured,
    );

ListingShowcase _only(List<ListingMedia> photos) =>
    ListingShowcase(photos: photos, reviews: const []);

ListingReview _review(
  String name,
  int rating, {
  String? content,
  String? title,
  DateTime? at,
}) => ListingReview(
  customerName: name,
  rating: rating,
  title: title,
  content: content,
  createdAt: at,
);

List<String> _urls(List<LandingPhoto> photos) => [
  for (final photo in photos) '${photo.url}',
];

void main() {
  test(
    'every listing\'s photos, the featured one first, in listing order',
    () async {
      final photos = (await collectLandingShowcase(
        [_listing('a'), _listing('b')],
        (slug) async => switch (slug) {
          'a' => _only([
            _photo('https://img/a-beach.jpg', about: 'A beach'),
            _photo('https://img/a-tower.jpg', featured: true),
          ]),
          _ => _only([_photo('https://img/b-lobby.jpg', featured: true)]),
        },
      )).photos;

      expect(_urls(photos), [
        'https://img/a-tower.jpg',
        'https://img/a-beach.jpg',
        'https://img/b-lobby.jpg',
      ]);
      expect(photos[1].description, 'A beach');
      expect(photos[1].listing.slug, 'a');
      expect(photos[2].listing.slug, 'b');
    },
  );

  test('a listing whose details fail keeps its main picture', () async {
    final photos = (await collectLandingShowcase(
      [_listing('a', image: 'https://img/a-main.jpg'), _listing('b')],
      (slug) async => slug == 'a'
          ? throw const ApiNetworkFailure('offline')
          : _only([_photo('https://img/b.jpg')]),
    )).photos;

    expect(_urls(photos), ['https://img/a-main.jpg', 'https://img/b.jpg']);
    expect(photos.first.description, isNull);
  });

  test('a listing without photos or a main picture adds nothing', () async {
    final photos = (await collectLandingShowcase([
      _listing('a'),
    ], (slug) async => _only(const []))).photos;

    expect(photos, isEmpty);
  });

  test('the same picture on two listings shows once', () async {
    final photos = (await collectLandingShowcase([
      _listing('a'),
      _listing('b'),
    ], (slug) async => _only([_photo('https://img/shared.jpg')]))).photos;

    expect(_urls(photos), ['https://img/shared.jpg']);
  });

  test('a visa gives its reviews, never a picture', () async {
    final visa = _listing('v', image: 'https://img/v.jpg', type: 'visa');
    final showcase = await collectLandingShowcase(
      [visa],
      (slug) async => ListingShowcase(
        photos: [_photo('https://img/stamp.jpg', featured: true)],
        reviews: [_review('Ana', 5, content: 'Quick and easy.')],
      ),
    );

    expect(showcase.photos, isEmpty);
    expect(showcase.review?.listing.slug, 'v');
    expect(LandingPhoto.fromListings([visa]), isEmpty);
  });

  test('before details load, listings give their main pictures', () {
    final photos = LandingPhoto.fromListings([
      _listing('a', image: 'https://img/a.jpg'),
      _listing('b'),
    ]);

    expect(_urls(photos), ['https://img/a.jpg']);
  });

  test(
    'the quoted review is the best rated, then the newest, with words',
    () async {
      final showcase = await collectLandingShowcase(
        [_listing('a'), _listing('b')],
        (slug) async => ListingShowcase(
          photos: const [],
          reviews: switch (slug) {
            'a' => [
              _review(
                'Ana',
                4,
                content: 'Good trip.',
                at: DateTime.utc(2026, 12),
              ),
              _review('Ben', 5, at: DateTime.utc(2026, 12, 5)),
            ],
            _ => [
              _review(
                'Cy',
                5,
                content: 'Loved it.',
                at: DateTime.utc(2026, 10),
              ),
              _review('Di', 5, title: 'Wonderful', at: DateTime.utc(2026, 11)),
            ],
          },
        ),
      );

      expect(showcase.review?.review.customerName, 'Di');
      expect(showcase.review?.listing.slug, 'b');
    },
  );

  test('no review of four stars or more with words means no quote', () async {
    final showcase = await collectLandingShowcase(
      [_listing('a')],
      (slug) async => ListingShowcase(
        photos: const [],
        reviews: [
          _review('Ana', 3, content: 'It was fine.'),
          _review('Ben', 5, content: '   ', title: ''),
        ],
      ),
    );

    expect(showcase.review, isNull);
  });

  test('a listing whose details fail gives no review', () async {
    final showcase = await collectLandingShowcase([
      _listing('a'),
    ], (slug) async => throw const ApiNetworkFailure('offline'));

    expect(showcase.review, isNull);
  });
}
