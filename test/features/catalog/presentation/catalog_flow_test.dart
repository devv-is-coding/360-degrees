import 'package:dgte_degrees/features/catalog/presentation/listing_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_api.dart';
import '../../../support/fixtures.dart';
import '../../../support/pump_app.dart';

void main() {
  testWidgets('a guest narrows the list, opens a tour, and comes back to it', (
    tester,
  ) async {
    Map<String, Object?> listing(String name) =>
        fixture('catalog/$name.json')! as Map<String, Object?>;
    final tour = {
      ...listing('tour'),
      'departs_on': '2027-03-01',
      'returns_on': '2027-03-12',
    };
    final slug = tour['slug']! as String;
    final api = FakeApi()
      ..answer(
        'GET',
        'listings',
        (request) => listingsPage([
          tour,
          if (request.queryParameters['type'] == null) listing('hotel'),
        ]),
      )
      ..on('GET', 'listings/$slug', [
        FakeReply.json(200, {'data': tour}),
      ])
      ..on('GET', 'listings/$slug/availability', [
        const FakeReply.json(200, {'data': <Object?>[]}),
      ]);
    await pumpApp(tester, api, size: const Size(400, 3000));
    await tester.pumpAndSettle();
    // It opens on the tours alone.
    expect(find.text(listing('hotel')['name']! as String), findsNothing);
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.text(listing('hotel')['name']! as String), findsOneWidget);

    await tester.tap(find.text('Tours'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Place'), 'Tokyo');
    await tester.tap(find.text('Show results'));
    await tester.pumpAndSettle();
    expect(
      api.requestsTo('GET', 'listings').last.queryParameters,
      allOf(containsPair('type', 'tour'), containsPair('locality', 'Tokyo')),
    );
    expect(find.text(listing('hotel')['name']! as String), findsNothing);

    await tester.tap(find.text(tour['name']! as String));
    await tester.pumpAndSettle();
    expect(find.text("Where you'll go"), findsOneWidget);
    expect(find.byType(ListingMap), findsOneWidget);

    final asked = api.requestsTo('GET', 'listings').length;
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // Still narrowed down, without asking again.
    expect(find.text(tour['name']! as String), findsOneWidget);
    expect(find.text(listing('hotel')['name']! as String), findsNothing);
    expect(api.requestsTo('GET', 'listings'), hasLength(asked));
  });
}
