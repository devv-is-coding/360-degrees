import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Shown while the app reads `app-config` and restores the session: a progress indicator,
/// or what went wrong (`503` while the agency is set up, offline without a cached config)
/// with a retry button. The router leaves it as soon as both are ready.
class StartupScreen extends ConsumerWidget {
  const StartupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final session = ref.watch(sessionControllerProvider);

    final AsyncValue<void> status;
    if (config.isLoading || session.isLoading) {
      status = const AsyncLoading();
    } else if (config.hasError && !config.hasValue) {
      status = AsyncError<void>(
        config.error!,
        config.stackTrace ?? StackTrace.empty,
      );
    } else if (session.hasError && !session.hasValue) {
      status = AsyncError<void>(
        session.error!,
        session.stackTrace ?? StackTrace.empty,
      );
    } else {
      status = const AsyncLoading();
    }

    return Scaffold(
      body: SafeArea(
        child: AsyncValueView<void>(
          value: status,
          onRetry: () {
            if (config.hasError) ref.invalidate(appConfigProvider);
            if (session.hasError) ref.invalidate(sessionControllerProvider);
          },
          data: (_) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}
