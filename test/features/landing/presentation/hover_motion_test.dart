import 'package:dgte_degrees/features/landing/presentation/hover_motion.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  late double value;
  late double motion;

  Future<void> pumpButton(
    WidgetTester tester, {
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: reduceMotion),
          child: Center(
            child: HoverMotion(
              builder: (context, v, m) {
                value = v;
                motion = m;
                return TextButton(onPressed: () {}, child: const Text('Go'));
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<TestGesture> mouse(WidgetTester tester) async {
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    return gesture;
  }

  testWidgets('eases in under the mouse and back out after it', (tester) async {
    await pumpButton(tester);
    final gesture = await mouse(tester);
    expect((value, motion), (0, 0));

    await gesture.moveTo(tester.getCenter(find.text('Go')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(value, inExclusiveRange(0, 1));
    expect(motion, value);
    await tester.pumpAndSettle();
    expect((value, motion), (1, 1));

    await gesture.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect((value, motion), (0, 0));
  });

  testWidgets('the keyboard brings it out too', (tester) async {
    await pumpButton(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();

    expect(value, 1);
  });

  testWidgets('with reduce motion it changes at once and nothing moves', (
    tester,
  ) async {
    await pumpButton(tester, reduceMotion: true);
    final gesture = await mouse(tester);

    await gesture.moveTo(tester.getCenter(find.text('Go')));
    await tester.pump();
    await tester.pump();

    expect((value, motion), (1, 0));
  });
}
