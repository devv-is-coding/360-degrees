import 'package:dgte_degrees/shared/widgets/detail_line.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the icon grows with the text', (tester) async {
    Future<Size> iconAt(double scale) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(scale)),
            child: const Material(
              child: DetailLine(
                icon: Icons.calendar_today_outlined,
                text: '10–12 Jan 2027',
              ),
            ),
          ),
        ),
      );
      return tester.getSize(find.byType(Icon));
    }

    expect(await iconAt(1), const Size.square(16));
    expect(await iconAt(2), const Size.square(32));
  });
}
