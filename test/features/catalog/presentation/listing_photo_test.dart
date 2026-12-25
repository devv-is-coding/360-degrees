import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_placeholder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/localized_app.dart';

void main() {
  final url = Uri.parse('https://img.example/a.jpg');

  for (final type in ListingType.values) {
    final hasPicture = type != ListingType.visa;

    testWidgets(
      'a ${type.name} ${hasPicture ? 'loads its' : 'has no'} picture',
      (tester) async {
        await tester.pumpWidget(
          localizedApp(
            SizedBox.square(
              dimension: 100,
              child: ListingPhoto(url: url, type: type),
            ),
          ),
        );

        expect(find.byType(Image), hasPicture ? findsOneWidget : findsNothing);
        expect(find.byType(ListingPlaceholder), findsOneWidget);
      },
    );
  }

  testWidgets('a tour without a picture shows its colour', (tester) async {
    await tester.pumpWidget(
      localizedApp(const ListingPhoto(url: null, type: ListingType.tour)),
    );

    expect(find.byType(Image), findsNothing);
    expect(find.byType(ListingPlaceholder), findsOneWidget);
  });
}
