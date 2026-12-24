import 'package:dgte_degrees/features/check_in/presentation/camera_scanner.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stop_scanner_provider.g.dart';

/// Builds what looks for a QR code, and gives [onCode] the text of each one it sees.
typedef StopScanner = Widget Function({required ValueChanged<String> onCode});

/// The phone's camera. A provider because tests have none.
@Riverpod(keepAlive: true)
StopScanner stopScanner(Ref ref) =>
    ({required onCode}) => CameraScanner(onCode: onCode);
