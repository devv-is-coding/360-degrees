import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/features/catalog/data/featured_photos.dart';
import 'package:dgte_degrees/features/landing/data/newest_tours_provider.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/test_container.dart';

void main() {
  Map<String, Object?> tour(String? photo) => {
    ...fixture('catalog/listing.json')! as Map<String, Object?>,
    'type': 'tour',
    'slug': 'tour-$photo',
    'image_url': photo == null ? null : 'https://img.example.com/$photo.jpg',
  };

  Future<List<Uri>> photosOf(FakeApi api) async {
    final container = testContainer(
      overrides: [
        appEnvironmentProvider.overrideWithValue(
          AppEnvironment.fromValues(
            agencyDomain: 'dumaguete.devv-travels.world',
            isRelease: true,
          ),
        ),
        tokenStoreProvider.overrideWithValue(MemoryTokenStore()),
      ],
    );
    container.read(dioProvider).httpClientAdapter = api;
    return featuredPhotos(await container.read(newestToursProvider.future));
  }

  FakeApi apiWith(List<Map<String, Object?>> tours) =>
      FakeApi()..on('GET', 'listings', [
        FakeReply.json(200, {
          'data': tours,
          'links': {'next': null},
          'meta': {'total': tours.length},
        }),
      ]);

  test('gives the newest tours\' photos, each once, six at most', () async {
    final api = apiWith([
      for (final photo in ['a', null, 'b', 'a', 'c', 'd', 'e', 'f', 'g'])
        tour(photo),
    ]);

    expect(await photosOf(api), [
      for (final photo in ['a', 'b', 'c', 'd', 'e', 'f'])
        Uri.parse('https://img.example.com/$photo.jpg'),
    ]);
    expect(api.requestsTo('GET', 'listings').single.queryParameters, {
      'type': 'tour',
      'sort': 'newest',
    });
  });

  test('gives none without tours', () async {
    expect(await photosOf(apiWith([])), isEmpty);
  });
}
