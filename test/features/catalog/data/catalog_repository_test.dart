import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/catalog/data/catalog_repository_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/data/newest_of_each_type_provider.dart';
import 'package:dgte_degrees/features/catalog/data/night_stock.dart';
import 'package:dgte_degrees/features/catalog/data/option_availability.dart';
import 'package:dgte_degrees/features/catalog/data/option_stock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';
import '../../../support/test_container.dart';

Map<String, Object?> _page(List<Map<String, Object?>> items) => {
  'data': items,
  'links': {'first': null, 'last': null, 'prev': null, 'next': null},
  'meta': {'current_page': 1, 'per_page': 3, 'total': items.length},
};

Map<String, Object?> _listing(String slug) => {
  ...fixture('catalog/listing.json')! as Map<String, Object?>,
  'slug': slug,
};

void main() {
  late FakeApi api;

  ProviderContainer start() {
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
    return container;
  }

  setUp(() => api = FakeApi());

  /// Answers `GET listings` with one listing of the asked type, named after it, unless
  /// [replies] says otherwise for that type.
  void answerByType([Map<String, FakeReply> replies = const {}]) =>
      api.answer('GET', 'listings', (request) {
        final type = '${request.queryParameters['type']}';
        return replies[type] ??
            FakeReply.json(
              200,
              _page([
                {..._listing(type), 'type': type},
              ]),
            );
      });

  test(
    'newest of each type asks for the newest tour, hotel and visa',
    () async {
      answerByType();
      final container = start();

      await container.read(catalogRepositoryProvider).newestOfEachType();

      final requests = api.requestsTo('GET', 'listings');
      expect(requests.map((r) => r.queryParameters['type']).toSet(), {
        'tour',
        'hotel',
        'visa',
      });
      for (final request in requests) {
        expect(request.queryParameters['sort'], 'newest');
        expect('${request.queryParameters['per_page']}', '1');
      }
    },
  );

  test('newest of each type returns a tour, a hotel, then a visa', () async {
    answerByType();
    final container = start();

    final listings = await container.read(newestOfEachTypeProvider.future);

    expect(listings.map((l) => l.slug), ['tour', 'hotel', 'visa']);
  });

  test('a type without listings is left out', () async {
    answerByType({'hotel': FakeReply.json(200, _page([]))});
    final container = start();

    final listings = await container.read(newestOfEachTypeProvider.future);

    expect(listings.map((l) => l.slug), ['tour', 'visa']);
  });

  test('a type whose request fails is left out', () async {
    answerByType({'visa': const FakeReply.connectionError()});
    final container = start();

    final listings = await container.read(newestOfEachTypeProvider.future);

    expect(listings.map((l) => l.slug), ['tour', 'hotel']);
  });

  test('when every type fails, the failure passes on', () async {
    api.on('GET', 'listings', [const FakeReply.connectionError()]);
    final container = start();

    await expectLater(
      container.read(newestOfEachTypeProvider.future),
      throwsA(
        anyOf(
          isA<ApiNetworkFailure>(),
          isA<ProviderException>().having(
            (e) => e.exception,
            'exception',
            isA<ApiNetworkFailure>(),
          ),
        ),
      ),
    );
  });

  test("showcase returns the listing's images in the agency's order", () async {
    api.on('GET', 'listings/apo-island', [
      FakeReply.json(200, {
        'data': {
          ..._listing('apo-island'),
          'media': [
            {
              'url': 'https://img.example.com/turtle.jpg',
              'type': 'image',
              'description': 'A sea turtle over the reef',
              'featured': true,
            },
            {
              'url': 'https://img.example.com/briefing.mp4',
              'type': 'video',
              'description': null,
              'featured': false,
            },
            {
              'url': 'https://img.example.com/boat.jpg',
              'type': 'image',
              'description': null,
              'featured': false,
            },
          ],
          'reviews': <Object?>[],
        },
      }),
    ]);
    final container = start();

    final photos =
        (await container.read(catalogRepositoryProvider).showcase('apo-island'))
            .photos;

    expect(photos.map((m) => '${m.url}'), [
      'https://img.example.com/turtle.jpg',
      'https://img.example.com/boat.jpg',
    ]);
    expect(photos.first.description, 'A sea turtle over the reef');
    expect(photos.first.featured, isTrue);
    expect(photos.last.description, isNull);
  });

  test('an unknown media type is left out of the showcase photos', () async {
    api.on('GET', 'listings/apo-island', [
      FakeReply.json(200, {
        'data': {
          ..._listing('apo-island'),
          'media': [
            {
              'url': 'https://img.example.com/x.glb',
              'type': '3d_model',
              'description': null,
              'featured': false,
            },
          ],
          'reviews': <Object?>[],
        },
      }),
    ]);
    final container = start();

    final showcase = await container
        .read(catalogRepositoryProvider)
        .showcase('apo-island');

    expect(showcase.photos, isEmpty);
  });

  test('showcase returns the reviews, title and words optional', () async {
    api.on('GET', 'listings/apo-island', [
      FakeReply.json(200, {
        'data': {
          ..._listing('apo-island'),
          'media': <Object?>[],
          'reviews': [
            {
              'customer_name': 'Ana Cruz',
              'rating': 5,
              'title': 'Turtles everywhere',
              'content': 'We swam with three turtles.',
              'created_at': '2026-11-02T08:15:00+00:00',
            },
            {
              'customer_name': 'Ben Reyes',
              'rating': 4,
              'title': null,
              'content': null,
              'created_at': null,
            },
          ],
        },
      }),
    ]);
    final container = start();

    final reviews =
        (await container.read(catalogRepositoryProvider).showcase('apo-island'))
            .reviews;

    expect(reviews, hasLength(2));
    expect(reviews.first.customerName, 'Ana Cruz');
    expect(reviews.first.rating, 5);
    expect(reviews.first.title, 'Turtles everywhere');
    expect(reviews.first.content, 'We swam with three turtles.');
    expect(reviews.first.createdAt, DateTime.utc(2026, 11, 2, 8, 15));
    expect(reviews.last.title, isNull);
    expect(reviews.last.content, isNull);
    expect(reviews.last.createdAt, isNull);
  });

  test('listings sends the query and reads a page', () async {
    api.on('GET', 'listings', [
      FakeReply.json(200, {
        ..._page([_listing('a')]),
        'links': {
          'next': 'https://dumaguete.devv-travels.world/api/v1/listings?page=2',
        },
      }),
    ]);
    final container = start();

    final page = await container
        .read(catalogRepositoryProvider)
        .listings(const ListingQuery(type: ListingType.hotel));

    expect(page.items.single.slug, 'a');
    expect(page.next?.queryParameters['page'], '2');
    final request = api.requestsTo('GET', 'listings').single;
    expect(request.queryParameters, {'type': 'hotel', 'sort': 'newest'});
    expect(request.headers['accept'], 'application/json');
  });

  test('destinations reads the places the tours stop at', () async {
    api.on('GET', 'destinations', [
      FakeReply.json(200, {
        'data': [
          fixture('catalog/destination.json'),
          {
            'name': 'Siquijor',
            'country_code': null,
            'image_url': null,
            'trips': 1,
          },
        ],
      }),
    ]);

    final places = await start().read(catalogRepositoryProvider).destinations();

    expect(places.first.name, 'Apo Island Marine Sanctuary');
    expect(places.first.countryCode, 'PH');
    expect(places.first.imageUrl, isNotNull);
    expect(places.first.trips, 2);
    expect(places.last.imageUrl, isNull);
  });

  test('nextDeparture asks for the soonest tour from today', () async {
    api.on('GET', 'listings', [
      FakeReply.json(200, _page([_listing('soon')])),
    ]);
    final container = start();

    final next = await container
        .read(catalogRepositoryProvider)
        .nextDeparture(CalendarDate.parse('2026-12-18'));

    expect(next?.slug, 'soon');
    expect(api.requestsTo('GET', 'listings').single.queryParameters, {
      'type': 'tour',
      'sort': 'departure',
      'from': '2026-12-18',
      'per_page': 1,
    });
  });

  test('nextDeparture is null when no tour leaves', () async {
    api.on('GET', 'listings', [FakeReply.json(200, _page([]))]);
    final container = start();

    expect(
      await container
          .read(catalogRepositoryProvider)
          .nextDeparture(CalendarDate.parse('2026-12-18')),
      isNull,
    );
  });

  test('listing reads one listing by its slug', () async {
    api.on('GET', 'listings/hotel-palwa', [
      FakeReply.json(200, {'data': fixture('catalog/hotel.json')}),
    ]);
    final container = start();

    final listing = await container
        .read(catalogRepositoryProvider)
        .listing('hotel-palwa');

    expect(listing.summary.name, 'Hotel Palwa Dumaguete');
  });

  test('availability reads seats, nights and unlimited options', () async {
    // The example of docs/API.md.
    api.on('GET', 'listings/apo-island/availability', [
      const FakeReply.json(200, {
        'data': [
          {
            'option_id': 31,
            'availability': 'nightly',
            'available': null,
            'nights': [
              {'date': '2027-01-10', 'available': 4},
            ],
          },
          {
            'option_id': 32,
            'availability': 'capacity',
            'available': 12,
            'nights': null,
          },
          {
            'option_id': 33,
            'availability': 'unlimited',
            'available': null,
            'nights': null,
          },
        ],
      }),
    ]);
    final container = start();

    final [nightly, seats, unlimited] = await container
        .read(catalogRepositoryProvider)
        .availability(
          'apo-island',
          from: CalendarDate.parse('2027-01-10'),
          to: CalendarDate.parse('2027-01-11'),
        );

    expect(nightly.nights!.single.date, CalendarDate.parse('2027-01-10'));
    expect(nightly.left, 4);
    expect(seats.left, 12);
    expect(unlimited.left, isNull);
    expect(
      api
          .requestsTo('GET', 'listings/apo-island/availability')
          .single
          .queryParameters,
      {'from': '2027-01-10', 'to': '2027-01-11'},
    );
  });

  test('a stay has only as many rooms as its fullest night', () {
    OptionStock stock(List<int> nights) => OptionStock(
      optionId: 1,
      availability: OptionAvailability.nightly,
      available: null,
      nights: [
        for (final (i, left) in nights.indexed)
          NightStock(
            date: CalendarDate.parse('2027-01-10').addDays(i),
            available: left,
          ),
      ],
    );

    expect(stock([5, 2, 4]).left, 2);
    expect(stock([5, 0]).left, 0);
    expect(stock([]).left, isNull);
  });
}
