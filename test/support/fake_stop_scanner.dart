import 'package:flutter/widgets.dart';

/// Stands in for the camera: a test calls [onCode] with what it sees.
class FakeStopScanner {
  ValueChanged<String>? onCode;
  int _shown = 0;

  /// Whether the camera is on screen.
  bool get isOn => _shown > 0;

  Widget build({required ValueChanged<String> onCode}) {
    this.onCode = onCode;
    return _Camera(this);
  }
}

class _Camera extends StatefulWidget {
  const _Camera(this.scanner);

  final FakeStopScanner scanner;

  @override
  State<_Camera> createState() => _CameraState();
}

class _CameraState extends State<_Camera> {
  @override
  void initState() {
    super.initState();
    widget.scanner._shown++;
  }

  @override
  void dispose() {
    widget.scanner._shown--;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
