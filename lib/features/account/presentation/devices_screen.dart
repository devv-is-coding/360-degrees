import 'package:dgte_degrees/features/account/data/account_repository_provider.dart';
import 'package:dgte_degrees/features/account/data/devices_provider.dart';
import 'package:dgte_degrees/features/account/presentation/device_tile.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Where the customer is signed in, and a way to sign out everywhere else.
class DevicesScreen extends ConsumerStatefulWidget {
  const DevicesScreen({super.key});

  @override
  ConsumerState<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends ConsumerState<DevicesScreen> with Submission {
  Future<void> _signOutOthers() async {
    late int count;
    final done = await run(() async {
      count = await ref.read(accountRepositoryProvider).signOutOthers();
    });
    if (!done || !mounted) return;
    ref.invalidate(devicesProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).devicesSignedOut(count)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.accountDevices)),
      body: AsyncValueView(
        value: ref.watch(devicesProvider),
        onRetry: () => ref.invalidate(devicesProvider),
        data: (devices) => ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 32),
          itemCount: devices.length + 1,
          itemBuilder: (context, index) {
            if (index < devices.length) {
              return ContentWidth(
                padding: EdgeInsets.zero,
                child: DeviceTile(device: devices[index]),
              );
            }
            if (devices.every((device) => device.current)) {
              return const SizedBox.shrink();
            }
            return ContentWidth(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FormFailure(failure: failure),
                    OutlinedButton(
                      onPressed: busy ? null : _signOutOthers,
                      child: Text(l10n.devicesSignOutOthers),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
