import 'dart:async';

import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// The camera's picture, giving [onCode] the text of every QR code in it. Without leave to use
/// the camera, says how to give it.
class CameraScanner extends StatefulWidget {
  const CameraScanner({required this.onCode, super.key});

  final ValueChanged<String> onCode;

  @override
  State<CameraScanner> createState() => _CameraScannerState();
}

class _CameraScannerState extends State<CameraScanner> {
  MobileScannerController _camera = _newCamera();
  late final AppLifecycleListener _lifecycle;

  static MobileScannerController _newCamera() =>
      MobileScannerController(formats: const [BarcodeFormat.qrCode]);

  @override
  void initState() {
    super.initState();
    // Only once the camera may be used: the question for it also leaves the app and comes back,
    // and starting again then would ask without end.
    _lifecycle = AppLifecycleListener(
      onInactive: () {
        if (_camera.value.hasCameraPermission) unawaited(_camera.stop());
      },
      onResume: () {
        if (_camera.value.hasCameraPermission && !_camera.value.isStarting) {
          unawaited(_camera.start());
        }
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    unawaited(_camera.dispose());
    super.dispose();
  }

  void _tryAgain() {
    final old = _camera;
    setState(() => _camera = _newCamera());
    unawaited(old.dispose());
  }

  void _detected(BarcodeCapture capture) {
    for (final code in capture.barcodes) {
      if (code.rawValue case final text? when text.isNotEmpty) {
        widget.onCode(text);
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MobileScanner(
      key: ObjectKey(_camera),
      controller: _camera,
      onDetect: _detected,
      placeholderBuilder: (context) => Center(
        child: CircularProgressIndicator(semanticsLabel: l10n.loading),
      ),
      overlayBuilder: (context, constraints) => const _Frame(),
      errorBuilder: (context, error) => MessageView(
        icon: Icons.no_photography_outlined,
        message: error.errorCode == MobileScannerErrorCode.permissionDenied
            ? l10n.checkInCameraDenied
            : l10n.checkInCameraFailed,
        actionLabel: l10n.retry,
        onAction: _tryAgain,
      ),
    );
  }
}

/// Where to hold the code.
class _Frame extends StatelessWidget {
  const _Frame();

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    widthFactor: 0.7,
    heightFactor: 0.7,
    child: Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFFFFFFF), width: 3),
            borderRadius: const BorderRadius.all(Radius.circular(24)),
          ),
        ),
      ),
    ),
  );
}
