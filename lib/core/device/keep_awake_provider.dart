import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

part 'keep_awake_provider.g.dart';

/// Keeps the phone's screen from turning itself off while [on].
typedef KeepAwake = Future<void> Function({required bool on});

@Riverpod(keepAlive: true)
KeepAwake keepAwake(Ref ref) =>
    ({required on}) => WakelockPlus.toggle(enable: on);
