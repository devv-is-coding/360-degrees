import 'package:dgte_degrees/features/app_update/data/app_release.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/fake_api.dart';
import '../../../support/pump_app.dart';
import '../../../support/real_fonts.dart';

final _release = AppRelease(
  version: '1.1.0',
  url: Uri.parse('https://downloads.example.com/360.apk'),
);

void main() {
  late List<Uri> opened;

  Future<void> open(
    WidgetTester tester, {
    AppRelease? release,
    bool linksOpen = true,
    Size size = const Size(400, 900),
    double textScale = 1,
  }) async {
    opened = [];
    await pumpApp(
      tester,
      FakeApi()
        ..on('GET', 'listings', [listingsPage([])])
        ..on('GET', 'destinations', [
          const FakeReply.json(200, {'data': <Object?>[]}),
        ]),
      newerRelease: release,
      opened: opened,
      linksOpen: linksOpen,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
  }

  final notice = find.text('Version 1.1.0 of the app is out.');

  testWidgets('says a new version is out, and leads to it', (tester) async {
    await open(tester, release: _release);
    expect(notice, findsOneWidget);
    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();
    expect(opened, [_release.url]);
  });

  testWidgets('"Later" hides it, on every tab', (tester) async {
    await open(tester, release: _release);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
    await tester.tap(find.text('Account').last);
    await tester.pumpAndSettle();
    expect(notice, findsNothing);
  });

  testWidgets('says so when the page does not open', (tester) async {
    await open(tester, release: _release, linksOpen: false);
    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();
    expect(find.textContaining("didn't open"), findsOneWidget);
  });

  testWidgets('says nothing when there is none', (tester) async {
    await open(tester);
    expect(find.text('Download'), findsNothing);
  });

  testWidgets('fits a small phone at double text size', (tester) async {
    await tester.runAsync(loadAppFonts);
    await open(
      tester,
      release: _release,
      size: const Size(320, 568),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(notice, findsOneWidget);
  });
}
