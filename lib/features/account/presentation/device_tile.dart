import 'package:dgte_degrees/features/account/data/device_session.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/status_chip.dart';
import 'package:dgte_degrees/shared/widgets/status_tone.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// One [device] the customer is signed in on, and when it was last used, in local time.
class DeviceTile extends StatelessWidget {
  const DeviceTile({required this.device, super.key});

  final DeviceSession device;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DateFormat(
      'd MMM y,',
      Localizations.localeOf(context).toString(),
    ).add_jm();
    final lastUsed = device.lastUsedAt;
    final created = device.createdAt;
    return ListTile(
      leading: const Icon(Icons.devices),
      title: Text(device.device),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (lastUsed != null)
            Text(l10n.deviceLastUsed(format.format(lastUsed.toLocal())))
          else if (created != null)
            Text(l10n.deviceSignedInOn(format.format(created.toLocal()))),
          if (device.current)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: StatusChip(l10n.deviceCurrent, tone: StatusTone.positive),
            ),
        ],
      ),
    );
  }
}
