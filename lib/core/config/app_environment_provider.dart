import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_environment_provider.g.dart';

/// The app's [AppEnvironment], read once from the `--dart-define`s. Tests override it.
@Riverpod(keepAlive: true)
AppEnvironment appEnvironment(Ref ref) => AppEnvironment.fromDefines();
