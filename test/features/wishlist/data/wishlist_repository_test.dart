import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/wishlist/data/wishlist_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/wishlist_replies.dart';

void main() {
  late FakeApi api;
  late WishlistRepository repository;

  setUp(() {
    api = FakeApi();
    repository = WishlistRepository(
      ApiClient(
        Dio(BaseOptions(baseUrl: 'https://agency.example/api/v1/'))
          ..httpClientAdapter = api,
      ),
    );
  });

  test('gives the saved listings in the order of the API', () async {
    api.on('GET', 'wishlist', [
      wishlistReply(['b', 'a']),
    ]);
    final saved = await repository.saved();
    expect(saved.map((listing) => listing.slug), ['b', 'a']);
    expect(saved.first.fromPrice!.amountMinor, 129900);
  });

  test('saves a listing by its slug', () async {
    api.on('POST', 'wishlist', [savedReply('a')]);
    await repository.save('a');
    expect(api.requestsTo('POST', 'wishlist').single.data, {'listing': 'a'});
  });

  test('a listing no longer on sale cannot be saved', () async {
    api.on('POST', 'wishlist', [refusalReply(404, 'not_found', 'Gone.')]);
    await expectLater(repository.save('a'), throwsA(isA<ApiRefusal>()));
  });

  test('takes one off by its slug, whatever is in it', () async {
    api.on('DELETE', 'wishlist/a%20b', [const FakeReply.text(204, '')]);
    await repository.remove('a b');
    expect(api.requestsTo('DELETE', 'wishlist/a%20b'), hasLength(1));
  });
}
