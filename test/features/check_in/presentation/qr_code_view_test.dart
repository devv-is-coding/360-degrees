import 'dart:ui' as ui;

import 'package:dgte_degrees/features/check_in/presentation/qr_code_view.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr/qr.dart';

void main() {
  testWidgets('draws every square of the code, black on white', (tester) async {
    const code = 'eyJrIjoiYm9va2luZyJ9.c2lnbmF0dXJl';
    final image = QrImage(QrCode(payload: QrPayload.fromString(code)));
    // A quiet edge of four squares on every side, as scanners need.
    final squares = image.moduleCount + 8;
    const scale = 4;
    final key = GlobalKey();
    await tester.pumpWidget(
      Theme(
        data: ThemeData.dark(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox.square(
                dimension: squares * scale.toDouble(),
                child: const QrCodeView(code: code, label: 'Your code'),
              ),
            ),
          ),
        ),
      ),
    );
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final bytes = (await tester.runAsync(() async {
      final picture = await boundary.toImage();
      return picture.toByteData(format: ui.ImageByteFormat.rawRgba);
    }))!;

    bool isBlack(int row, int col) {
      final x = col * scale + scale ~/ 2;
      final y = row * scale + scale ~/ 2;
      return bytes.getUint8((y * squares * scale + x) * 4) < 128;
    }

    for (var row = 0; row < squares; row++) {
      for (var col = 0; col < squares; col++) {
        final (r, c) = (row - 4, col - 4);
        final inside =
            r >= 0 && c >= 0 && r < image.moduleCount && c < image.moduleCount;
        expect(
          isBlack(row, col),
          inside && image.isDark(r, c),
          reason: 'square $row, $col',
        );
      }
    }
  });

  testWidgets('a screen reader hears what it is', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: QrCodeView(code: 'abc', label: 'Your code'),
      ),
    );
    expect(find.bySemanticsLabel('Your code'), findsOneWidget);
  });
}
