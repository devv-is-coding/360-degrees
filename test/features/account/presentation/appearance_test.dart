import 'package:dgte_degrees/app/router/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../support/account_replies.dart';
import '../../../support/fake_api.dart';
import '../../../support/memory_theme_mode_store.dart';
import '../../../support/pump_app.dart';

void main() {
  late FakeApi api;
  late MemoryThemeModeStore store;

  setUp(() {
    api = FakeApi()
      ..on('GET', 'listings', [listingsPage([])])
      ..on('GET', 'me', [meReply()])
      ..on('POST', 'auth/logout', [const FakeReply.text(204, '')]);
    store = MemoryThemeModeStore();
  });

  Future<void> open(
    WidgetTester tester, {
    String? token,
    ThemeMode saved = ThemeMode.system,
    Size size = const Size(400, 1200),
    double textScale = 1,
  }) async {
    final container = await pumpApp(
      tester,
      api,
      token: token,
      themeModes: store,
      savedThemeMode: saved,
      size: size,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go('/account');
    await tester.pumpAndSettle();
  }

  Brightness shown(WidgetTester tester) =>
      Theme.of(tester.element(find.text('Appearance').first)).brightness;

  Future<void> choose(WidgetTester tester, String choice) async {
    await tester.ensureVisible(find.text('Appearance'));
    await tester.tap(find.text('Appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(RadioListTile<ThemeMode>, choice));
    await tester.pumpAndSettle();
  }

  testWidgets('a guest turns dark mode on and off again', (tester) async {
    await open(tester);
    expect(shown(tester), Brightness.light);
    expect(find.text('Same as your phone'), findsOneWidget);

    await choose(tester, 'Dark');
    expect(shown(tester), Brightness.dark);
    expect(find.text('Dark'), findsOneWidget, reason: 'the sheet closed');
    expect(store.mode, ThemeMode.dark);

    await choose(tester, 'Light');
    expect(shown(tester), Brightness.light);
    expect(store.mode, ThemeMode.light);
  });

  testWidgets('light stays light on a phone in dark mode', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await open(tester);
    expect(shown(tester), Brightness.dark);

    await choose(tester, 'Light');
    expect(shown(tester), Brightness.light);

    await choose(tester, 'Same as your phone');
    expect(shown(tester), Brightness.dark);
  });

  testWidgets('starts in the mode chosen last time', (tester) async {
    await open(tester, saved: ThemeMode.dark);
    expect(shown(tester), Brightness.dark);
    expect(find.text('Dark'), findsOneWidget);
  });

  testWidgets('the choice belongs to the phone: signing out keeps it', (
    tester,
  ) async {
    await open(tester, token: 't1');
    await choose(tester, 'Dark');

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    expect(find.text('Your account'), findsOneWidget);
    expect(shown(tester), Brightness.dark);
  });

  testWidgets('still changes when it cannot be saved', (tester) async {
    store = MemoryThemeModeStore(fails: true);
    await open(tester);

    await choose(tester, 'Dark');

    expect(tester.takeException(), isNull);
    expect(shown(tester), Brightness.dark);
  });

  testWidgets(
    'the current choice is read out, and fits a small phone with large text',
    (tester) async {
      await open(
        tester,
        saved: ThemeMode.dark,
        size: const Size(320, 560),
        textScale: 2,
      );
      await tester.ensureVisible(find.text('Appearance'));
      await tester.tap(find.text('Appearance'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final dark = find.widgetWithText(RadioListTile<ThemeMode>, 'Dark');
      await tester.ensureVisible(dark);
      expect(tester.getSemantics(dark), isSemantics(isChecked: true));
    },
  );
}
