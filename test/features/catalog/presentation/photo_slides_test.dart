import 'dart:ui' as ui;

import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:dgte_degrees/features/catalog/presentation/photo_slides.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/localized_app.dart';

void main() {
  final photos = [
    for (final name in ['a', 'b', 'c'])
      Uri.parse('https://img.example.com/$name.jpg'),
  ];

  /// Has the pictures ready, as if they had arrived. Any other fails to load.
  Future<void> arrive(WidgetTester tester, List<Uri> urls) async {
    final picture = (await tester.runAsync(createTestImage))!;
    addTearDown(imageCache.clear);
    for (final url in urls) {
      final key = await ListingPhoto.image(
        url,
        width: 400,
        pixelRatio: 1,
      ).obtainKey(ImageConfiguration.empty);
      imageCache.putIfAbsent(
        key,
        () => OneFrameImageStreamCompleter(
          SynchronousFuture(ImageInfo(image: picture.clone())),
        ),
      );
    }
  }

  Future<void> show(
    WidgetTester tester,
    List<Uri> photos, {
    bool still = false,
    bool hidden = false,
    bool opening = false,
  }) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      localizedApp(
        MediaQuery(
          data: MediaQueryData(
            size: const Size(400, 800),
            disableAnimations: still,
          ),
          child: TickerMode(
            enabled: !hidden,
            child: PhotoSlides(
              photos: photos,
              placeholderFirst: opening,
              placeholder: const ColoredBox(color: ui.Color(0xFF000000)),
            ),
          ),
        ),
      ),
    );
  }

  /// The picture on top, once any change is over.
  Future<String> showing(WidgetTester tester) async {
    await tester.pumpAndSettle();
    final url = tester.widget<ListingPhoto>(find.byType(ListingPhoto)).url!;
    return url.pathSegments.last;
  }

  testWidgets('shows the next picture every 4 seconds, then starts again', (
    tester,
  ) async {
    await arrive(tester, photos);
    await show(tester, photos);
    expect(await showing(tester), 'a.jpg');

    await tester.pump(const Duration(milliseconds: 3000));
    expect(await showing(tester), 'a.jpg');
    await tester.pump(const Duration(milliseconds: 1000));
    expect(await showing(tester), 'b.jpg');
    await tester.pump(const Duration(seconds: 4));
    expect(await showing(tester), 'c.jpg');
    await tester.pump(const Duration(seconds: 4));
    expect(await showing(tester), 'a.jpg');
  });

  testWidgets('the picture before stays whole under the one fading in', (
    tester,
  ) async {
    await arrive(tester, photos);
    await show(tester, photos);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final fades = tester
        .widgetList<FadeTransition>(
          find.descendant(
            of: find.byType(PhotoSlides),
            matching: find.byType(FadeTransition),
          ),
        )
        .map((fade) => fade.opacity.value)
        .toList();
    expect(fades.first, 1);
    expect(fades.last, inExclusiveRange(0, 1));
  });

  testWidgets('a picture that cannot load is passed over', (tester) async {
    await arrive(tester, [photos.first, photos.last]);
    await show(tester, photos);
    await tester.pump(const Duration(seconds: 4));
    expect(await showing(tester), 'c.jpg');
  });

  testWidgets('without a connection the first one stays', (tester) async {
    await arrive(tester, [photos.first]);
    await show(tester, photos);
    await tester.pump(const Duration(seconds: 9));
    expect(await showing(tester), 'a.jpg');
  });

  testWidgets('it rests when out of sight, and goes on after', (tester) async {
    await arrive(tester, photos);
    await show(tester, photos, hidden: true);
    await tester.pump(const Duration(seconds: 9));
    expect(await showing(tester), 'a.jpg');

    await show(tester, photos);
    await tester.pump(const Duration(seconds: 4));
    expect(await showing(tester), 'b.jpg');
  });

  testWidgets('it stays still for who asks the phone for less motion', (
    tester,
  ) async {
    await arrive(tester, photos);
    await show(tester, photos, still: true);
    await tester.pump(const Duration(seconds: 9));
    expect(await showing(tester), 'a.jpg');
  });

  testWidgets('one picture, or none, just shows', (tester) async {
    await arrive(tester, photos);
    await show(tester, [photos.first]);
    await tester.pump(const Duration(seconds: 9));
    expect(await showing(tester), 'a.jpg');

    await show(tester, []);
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });

  group('with the placeholder first', () {
    /// The picture on top, once any change is over; null for the placeholder.
    Future<String?> onTop(WidgetTester tester) async {
      await tester.pumpAndSettle();
      return tester
          .widget<ListingPhoto>(find.byType(ListingPhoto))
          .url
          ?.pathSegments
          .last;
    }

    testWidgets('it goes once the first picture is ready, then each has 4 '
        'seconds', (tester) async {
      await arrive(tester, photos);
      await show(tester, photos, opening: true);
      expect(await onTop(tester), 'a.jpg');
      for (final next in ['b.jpg', 'c.jpg', 'a.jpg']) {
        await tester.pump(PhotoSlides.stay);
        expect(await onTop(tester), next);
      }
    });

    testWidgets('it stays while the first picture is on its way', (
      tester,
    ) async {
      await show(tester, photos, opening: true);
      await tester.pump();
      expect(await onTop(tester), isNull);
    });

    testWidgets('one picture follows it and stays', (tester) async {
      await arrive(tester, photos);
      await show(tester, [photos.first], opening: true);
      expect(await onTop(tester), 'a.jpg');
      await tester.pump(PhotoSlides.stay * 2);
      expect(await onTop(tester), 'a.jpg');
    });

    testWidgets('it stays when no picture can load, or with less motion', (
      tester,
    ) async {
      await show(tester, photos, opening: true);
      await tester.pump(PhotoSlides.stay * 2);
      expect(await onTop(tester), isNull);

      await arrive(tester, photos);
      await show(tester, photos, opening: true, still: true);
      await tester.pump(PhotoSlides.stay * 2);
      expect(await onTop(tester), isNull);
    });
  });

  testWidgets('the same pictures given again do not start it over', (
    tester,
  ) async {
    await arrive(tester, photos);
    await show(tester, photos);
    await tester.pump(PhotoSlides.stay);
    expect(await showing(tester), 'b.jpg');
    await show(tester, [...photos]);
    expect(await showing(tester), 'b.jpg');
  });
}
