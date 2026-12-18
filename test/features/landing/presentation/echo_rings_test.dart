import 'package:dgte_degrees/features/landing/presentation/echo_rings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _size = 200.0;

Future<void> _pumpRings(WidgetTester tester, {required bool reduceMotion}) =>
    tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: const Center(
          child: EchoRings(size: _size, color: Color(0xFF000000), from: 0.5),
        ),
      ),
    );

/// The radius of every circle the rings paint right now.
List<double> _radii(WidgetTester tester) {
  final radii = <double>[];
  expect(
    tester.renderObject(
      find.descendant(
        of: find.byType(EchoRings),
        matching: find.byType(CustomPaint),
      ),
    ),
    paints..everything((method, arguments) {
      if (method == #drawCircle) radii.add(arguments[1] as double);
      return true;
    }),
  );
  return radii;
}

/// How many frames the page asks for in [time], on a screen showing about 120 a second.
Future<int> _framesIn(WidgetTester tester, Duration time) async {
  const refresh = Duration(milliseconds: 8);
  var frames = 0;
  for (var t = Duration.zero; t < time; t += refresh) {
    await tester.binding.delayed(refresh);
    if (!tester.binding.hasScheduledFrame) continue;
    frames++;
    await tester.pump();
  }
  return frames;
}

void main() {
  testWidgets('the rings echo outward while motion is allowed', (tester) async {
    await _pumpRings(tester, reduceMotion: false);
    await tester.pump(const Duration(milliseconds: 700));
    final before = _radii(tester);
    await tester.pump(const Duration(milliseconds: 700));
    final after = _radii(tester);

    expect(after, isNotEmpty);
    expect(after, isNot(before));
    for (final radius in [...before, ...after]) {
      expect(radius, inInclusiveRange(_size * 0.5 / 2, _size / 2));
    }
  });

  testWidgets('with reduce motion the rings stay still at full size', (
    tester,
  ) async {
    await _pumpRings(tester, reduceMotion: true);
    await tester.pump(const Duration(seconds: 1));

    expect(_radii(tester), [_size / 2 - 0.5]);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('the echo takes far fewer frames than the screen can show', (
    tester,
  ) async {
    await _pumpRings(tester, reduceMotion: false);

    expect(await _framesIn(tester, const Duration(seconds: 1)), lessThan(35));
  });

  testWidgets('rings side by side share their frames', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(),
        child: Column(
          children: [
            EchoRings(size: 50, color: Color(0xFF000000)),
            EchoRings(size: 50, color: Color(0xFF000000), offset: 0.5),
          ],
        ),
      ),
    );

    expect(await _framesIn(tester, const Duration(seconds: 1)), lessThan(35));
  });

  testWidgets('rings out of sight rest until they are scrolled to', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(800, 600)),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: SingleChildScrollView(
            controller: controller,
            child: const Column(
              children: [
                SizedBox(height: 1000),
                EchoRings(size: _size, color: Color(0xFF000000)),
                SizedBox(height: 1000),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(await _framesIn(tester, const Duration(seconds: 1)), 0);

    controller.jumpTo(700);
    await tester.pump();
    expect(
      await _framesIn(tester, const Duration(seconds: 1)),
      greaterThan(20),
    );

    controller.jumpTo(1400);
    await tester.pump();
    expect(await _framesIn(tester, const Duration(seconds: 1)), 0);
  });

  testWidgets('turning reduce motion on stops the echo', (tester) async {
    await _pumpRings(tester, reduceMotion: false);
    await tester.pump(const Duration(seconds: 1));

    await _pumpRings(tester, reduceMotion: true);
    await tester.pump();

    expect(await _framesIn(tester, const Duration(seconds: 1)), 0);
    expect(_radii(tester), [_size / 2 - 0.5]);
  });
}
