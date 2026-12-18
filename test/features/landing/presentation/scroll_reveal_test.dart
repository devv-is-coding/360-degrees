import 'package:dgte_degrees/features/landing/presentation/scroll_reveal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late ScrollController controller;

  /// A 600 px window on a page whose revealed box starts [above] px down, [below] px from
  /// the end.
  Future<void> pumpPage(
    WidgetTester tester, {
    double above = 1000,
    double below = 1000,
    bool reduceMotion = false,
    Duration delay = Duration.zero,
  }) async {
    controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(800, 600),
            disableAnimations: reduceMotion,
          ),
          child: SingleChildScrollView(
            controller: controller,
            child: Column(
              children: [
                SizedBox(height: above),
                ScrollReveal(
                  delay: delay,
                  child: const SizedBox(height: 50, child: Text('Hello')),
                ),
                SizedBox(height: below),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  double opacity(WidgetTester tester) {
    final fades = tester.widgetList<FadeTransition>(
      find.descendant(
        of: find.byType(ScrollReveal),
        matching: find.byType(FadeTransition),
      ),
    );
    return fades.isEmpty ? 1 : fades.single.opacity.value;
  }

  testWidgets('waits out of sight, then eases in when scrolled to', (
    tester,
  ) async {
    await pumpPage(tester);
    await tester.pumpAndSettle();
    expect(opacity(tester), 0);
    const resting = 1000 - 700;

    controller.jumpTo(700);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(opacity(tester), inExclusiveRange(0, 1));
    // On its way up to its place.
    expect(tester.getTopLeft(find.text('Hello')).dy, greaterThan(resting));

    await tester.pumpAndSettle();
    expect(opacity(tester), 1);
    expect(tester.getTopLeft(find.text('Hello')).dy, resting);
  });

  testWidgets('stays once shown', (tester) async {
    await pumpPage(tester);
    controller.jumpTo(700);
    await tester.pumpAndSettle();

    controller.jumpTo(0);
    await tester.pumpAndSettle();

    expect(opacity(tester), 1);
  });

  testWidgets('what is on screen at the start shows without scrolling', (
    tester,
  ) async {
    await pumpPage(tester, above: 100);
    await tester.pumpAndSettle();

    expect(opacity(tester), 1);
  });

  testWidgets('what a jump skips past is shown', (tester) async {
    await pumpPage(tester, below: 3000);

    controller.jumpTo(2500);
    await tester.pumpAndSettle();

    expect(opacity(tester), 1);
  });

  testWidgets('the foot of the page shows at the end of the scroll', (
    tester,
  ) async {
    await pumpPage(tester, below: 0);

    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pumpAndSettle();

    expect(opacity(tester), 1);
  });

  testWidgets('a delay holds it back', (tester) async {
    await pumpPage(
      tester,
      above: 100,
      delay: const Duration(milliseconds: 300),
    );

    await tester.pump(const Duration(milliseconds: 200));
    expect(opacity(tester), 0);

    await tester.pumpAndSettle();
    expect(opacity(tester), 1);
  });

  testWidgets('with reduce motion it is simply there', (tester) async {
    await pumpPage(tester, reduceMotion: true);

    expect(opacity(tester), 1);
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('screen readers reach it before it is scrolled to', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    // Just below the window, where the scroll view still gives it to screen readers.
    await pumpPage(tester, above: 620);

    expect(opacity(tester), 0);
    expect(find.bySemanticsLabel('Hello'), findsOneWidget);
    semantics.dispose();
  });
}
