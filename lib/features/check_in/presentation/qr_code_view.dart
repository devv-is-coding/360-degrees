import 'package:flutter/widgets.dart';
import 'package:qr/qr.dart';

/// [code] drawn as a QR code, as large as it can be. Always black on white, whatever the theme,
/// with the empty edge a scanner needs. A screen reader says [label].
class QrCodeView extends StatefulWidget {
  const QrCodeView({required this.code, required this.label, super.key});

  final String code;
  final String label;

  @override
  State<QrCodeView> createState() => _QrCodeViewState();
}

class _QrCodeViewState extends State<QrCodeView> {
  late QrImage _image = _draw();

  QrImage _draw() => QrImage(
    QrCode(
      payload: QrPayload.fromString(widget.code),
      errorCorrectLevel: QrErrorCorrectLevel.medium,
    ),
  );

  @override
  void didUpdateWidget(QrCodeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.code != widget.code) _image = _draw();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: widget.label,
    child: AspectRatio(
      aspectRatio: 1,
      child: RepaintBoundary(child: CustomPaint(painter: _QrPainter(_image))),
    ),
  );
}

class _QrPainter extends CustomPainter {
  const _QrPainter(this.image);

  final QrImage image;

  /// The empty edge, in squares of the code.
  static const int _edge = 4;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFFFFFFF),
    );
    final count = image.moduleCount;
    final side = size.shortestSide / (count + 2 * _edge);
    final squares = Path();
    for (var row = 0; row < count; row++) {
      for (var col = 0; col < count; col++) {
        if (!image.isDark(row, col)) continue;
        // Neighbours are drawn as one, so no light shows between them.
        final start = col;
        while (col + 1 < count && image.isDark(row, col + 1)) {
          col++;
        }
        squares.addRect(
          Rect.fromLTRB(
            (start + _edge) * side,
            (row + _edge) * side,
            (col + 1 + _edge) * side,
            (row + 1 + _edge) * side,
          ),
        );
      }
    }
    canvas.drawPath(
      squares,
      Paint()
        ..color = const Color(0xFF000000)
        ..isAntiAlias = false,
    );
  }

  @override
  bool shouldRepaint(_QrPainter oldDelegate) => oldDelegate.image != image;
}
