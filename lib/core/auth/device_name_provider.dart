import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_name_provider.g.dart';

/// What this phone is called in the customer's list of devices: its make and model, such as
/// "Google Pixel 8". Never the name its owner gave it, which often holds their own.
@Riverpod(keepAlive: true)
Future<String> deviceName(Ref ref) async {
  try {
    final info = DeviceInfoPlugin();
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => androidDeviceName(await info.androidInfo),
      TargetPlatform.iOS => (await info.iosInfo).modelName,
      _ => _unknown,
    };
  } on Exception {
    return _unknown;
  }
}

const String _unknown = 'Phone';

@visibleForTesting
String androidDeviceName(AndroidDeviceInfo info) =>
    joinMakeAndModel(info.manufacturer, info.model);

/// [make] before [model], unless the model names its make already.
@visibleForTesting
String joinMakeAndModel(String make, String model) {
  final name = model.toLowerCase().startsWith(make.toLowerCase())
      ? model
      : '$make $model';
  final trimmed = name.trim();
  if (trimmed.isEmpty) return _unknown;
  return trimmed[0].toUpperCase() + trimmed.substring(1);
}
