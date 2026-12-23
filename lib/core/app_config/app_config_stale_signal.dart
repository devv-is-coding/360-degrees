import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config_stale_signal.g.dart';

/// Raised when the app config may be out of date: the customer came back to the app, or an API
/// answer shows it: the plan no longer
/// includes a feature (`403 feature_not_in_plan`), or the agency became read-only
/// (`403 agency_read_only`). [appConfigProvider] watches it and reads `app-config` again, so
/// the missing feature's screens disappear and the read-only notice shows.
///
/// The network layer raises it instead of invalidating the config directly: the config is
/// itself read through the network layer, and Riverpod refuses that cycle.
@Riverpod(keepAlive: true)
class AppConfigStaleSignal extends _$AppConfigStaleSignal {
  @override
  int build() => 0;

  void stale() => state++;
}
