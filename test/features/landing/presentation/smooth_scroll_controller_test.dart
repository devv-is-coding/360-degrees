import 'package:dgte_degrees/features/landing/presentation/smooth_scroll_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late SmoothScrollController controller;

  /// A page 3000 px tall in an 600 px window, so 2400 px of it scroll.
  Future<void> pumpPage(WidgetTester tester, {bool glide = true}) async {
    controller = SmoothScrollController()..glide = glide;
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: SingleChildScrollView(
          controller: controller,
          child: const SizedBox(height: 3000, width: 800),
        ),
      ),
    );
  }

  Future<void> wheel(WidgetTester tester, double delta) async {
    final pointer = TestPointer(1, PointerDeviceKind.mouse)
      ..hover(tester.getCenter(find.byType(SingleChildScrollView)));
    await tester.sendEventToBinding(pointer.scroll(Offset(0, delta)));
    await tester.pump();
  }

  testWidgets('a wheel notch glides to its place instead of jumping', (
    tester,
  ) async {
    await pumpPage(tester);

    await wheel(tester, 120);
    expect(controller.offset, lessThan(120));
    await tester.pump(const Duration(milliseconds: 60));
    expect(controller.offset, inExclusiveRange(0, 120));

    await tester.pumpAndSettle();
    expect(controller.offset, 120);
  });

  testWidgets('notches during a glide add up', (tester) async {
    await pumpPage(tester);

    await wheel(tester, 120);
    await tester.pump(const Duration(milliseconds: 40));
    await wheel(tester, 120);
    await tester.pump(const Duration(milliseconds: 40));
    await wheel(tester, 120);
    await tester.pumpAndSettle();

    expect(controller.offset, 360);
  });

  testWidgets('a notch after another kind of scroll starts where the page is', (
    tester,
  ) async {
    await pumpPage(tester);
    await wheel(tester, 120);
    await tester.pump(const Duration(milliseconds: 40));
    controller.jumpTo(1000);

    await wheel(tester, 120);
    await tester.pumpAndSettle();

    expect(controller.offset, 1120);
  });

  testWidgets('a glide stops at the ends of the page', (tester) async {
    await pumpPage(tester);

    await wheel(tester, 9000);
    await tester.pumpAndSettle();
    expect(controller.offset, 2400);

    await wheel(tester, -9000);
    await tester.pumpAndSettle();
    expect(controller.offset, 0);
  });

  testWidgets('small trackpad steps move the page at once', (tester) async {
    await pumpPage(tester);

    await wheel(tester, 12);

    expect(controller.offset, 12);
  });

  testWidgets('without gliding a notch moves the page at once', (tester) async {
    await pumpPage(tester, glide: false);

    await wheel(tester, 120);

    expect(controller.offset, 120);
  });
}
