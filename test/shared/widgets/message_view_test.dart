import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/localized_app.dart';

void main() {
  testWidgets('shows its words and runs its action', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      localizedApp(
        MessageView(
          icon: Icons.cloud_off_outlined,
          title: 'No connection',
          message: 'Check your internet and try again.',
          actionLabel: 'Try again',
          onAction: () => taps++,
        ),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Check your internet and try again.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    expect(taps, 1);
  });

  testWidgets('without an action there is no button', (tester) async {
    await tester.pumpWidget(
      localizedApp(
        const MessageView(icon: Icons.search, message: 'Nothing here.'),
      ),
    );

    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets('a long message scrolls on a small phone at 200% text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(
      localizedApp(
        MessageView(
          icon: Icons.search,
          title: 'A long title that needs more than one line',
          message: 'The agency is being set up. ' * 12,
          actionLabel: 'Try again',
          onAction: () {},
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('Try again'), 200);
    expect(find.text('Try again').hitTestable(), findsOneWidget);
  });
}
