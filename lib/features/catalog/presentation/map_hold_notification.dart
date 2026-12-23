import 'package:flutter/widgets.dart';

/// Sent up from a map when two fingers land on it ([held]) and when the last one lifts, so the
/// page around it does not scroll while they move the map.
class MapHoldNotification extends Notification {
  const MapHoldNotification({required this.held});

  final bool held;
}
