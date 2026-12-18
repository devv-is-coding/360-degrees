import 'package:material_ui/material_ui.dart';

/// Builds a child that responds to the mouse over it, or to the keyboard reaching it.
///
/// [builder] gets how far the effect is in, from 0 at rest to 1: `value` for colours and lines,
/// `motion` for anything that moves. When the device asks for less motion, `value` changes at
/// once and `motion` stays 0.
class HoverMotion extends StatefulWidget {
  const HoverMotion({
    required this.builder,
    this.cursor = MouseCursor.defer,
    super.key,
  });

  final Widget Function(BuildContext context, double value, double motion)
  builder;
  final MouseCursor cursor;

  @override
  State<HoverMotion> createState() => _HoverMotionState();
}

class _HoverMotionState extends State<HoverMotion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
    reverseDuration: const Duration(milliseconds: 220),
  );
  late final CurvedAnimation _eased = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );
  bool _hovered = false;
  bool _focused = false;

  void _update({bool? hovered, bool? focused}) {
    _hovered = hovered ?? _hovered;
    _focused = focused ?? _focused;
    // A tap can leave focus behind; only the keyboard's focus is worth showing.
    final keyboard =
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
    final active = _hovered || (_focused && keyboard);
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = active ? 1 : 0;
    } else if (active) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _eased.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return MouseRegion(
      cursor: widget.cursor,
      onEnter: (_) => _update(hovered: true),
      onExit: (_) => _update(hovered: false),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (focused) => _update(focused: focused),
        child: AnimatedBuilder(
          animation: _eased,
          builder: (context, _) =>
              widget.builder(context, _eased.value, still ? 0 : _eased.value),
        ),
      ),
    );
  }
}
