import 'package:dgte_degrees/app/bootstrap/missing_settings_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('says the build is missing its settings and how to start it', (
    tester,
  ) async {
    await tester.pumpWidget(const MissingSettingsApp());

    expect(find.text('This build is missing its settings'), findsOneWidget);
    expect(find.textContaining('flutter run'), findsOneWidget);
  });

  testWidgets('shows the detail when given one', (tester) async {
    await tester.pumpWidget(
      const MissingSettingsApp(detail: 'CUSTOMER_API_KEY is not set'),
    );

    expect(find.text('CUSTOMER_API_KEY is not set'), findsOneWidget);
  });

  testWidgets('long text at a large text size scrolls instead of overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(MissingSettingsApp(detail: 'x' * 600));

    expect(tester.takeException(), isNull);
  });
}
