import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_put_off.g.dart';

/// Whether the customer said "Later" to a new version: not asked again until the next start.
@Riverpod(keepAlive: true)
class UpdatePutOff extends _$UpdatePutOff {
  @override
  bool build() => false;

  void putOff() => state = true;
}
