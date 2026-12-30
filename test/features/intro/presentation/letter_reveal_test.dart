import 'package:dgte_degrees/features/intro/presentation/letter_reveal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> show(WidgetTester tester, String text, double progress) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 200,
              child: LetterReveal(
                text: text,
                progress: AlwaysStoppedAnimation(progress),
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      );

  double opacity(WidgetTester tester, String letter) => tester
      .widget<FadeTransition>(
        find
            .ancestor(
              of: find.text(letter),
              matching: find.byType(FadeTransition),
            )
            .first,
      )
      .opacity
      .value;

  testWidgets('writes the letters in from first to last', (tester) async {
    await show(tester, 'Go far', 0);
    expect(opacity(tester, 'G'), 0);
    await show(tester, 'Go far', 0.4);
    expect(opacity(tester, 'G'), 1);
    expect(opacity(tester, 'r'), 0);
    await show(tester, 'Go far', 1);
    expect(opacity(tester, 'r'), 1);
  });

  testWidgets('keeps words whole and goes on to another line', (tester) async {
    await show(tester, 'Abc Defghijkl Mnopqrst', 1);
    expect(tester.takeException(), isNull);
    double top(String letter) => tester.getTopLeft(find.text(letter)).dy;
    expect(top('D'), top('l'));
    expect(top('M'), greaterThan(top('A')));
  });

  testWidgets('shows nothing for no text', (tester) async {
    await show(tester, '', 1);
    expect(tester.takeException(), isNull);
  });
}
