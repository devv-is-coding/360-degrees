import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock_provider.g.dart';

/// What time it is now.
typedef Clock = DateTime Function();

/// This device's clock. A provider so tests can choose the time.
@Riverpod(keepAlive: true)
Clock clock(Ref ref) => DateTime.now;
