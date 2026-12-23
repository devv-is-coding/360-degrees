import 'package:dgte_degrees/features/catalog/presentation/map_hold_notification.dart';
import 'package:flutter/widgets.dart';

/// A page of [slivers] with a map in it: it scrolls, except while two fingers hold the map.
class MapPageScrollView extends StatefulWidget {
  const MapPageScrollView({required this.slivers, super.key});

  final List<Widget> slivers;

  @override
  State<MapPageScrollView> createState() => _MapPageScrollViewState();
}

class _MapPageScrollViewState extends State<MapPageScrollView> {
  bool _held = false;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<MapHoldNotification>(
      onNotification: (notification) {
        setState(() => _held = notification.held);
        return true;
      },
      child: CustomScrollView(
        physics: _held ? const NeverScrollableScrollPhysics() : null,
        slivers: widget.slivers,
      ),
    );
  }
}
