import 'package:material_ui/material_ui.dart';

/// Eases its [child] in, fading and rising into place, the first time it is scrolled into view;
/// then it stays. [delay] holds it back, so things side by side come in one after another.
///
/// Screen readers reach the child all along. When the device asks for less motion, or outside a
/// scroll view, the child is simply there.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    required this.child,
    this.delay = Duration.zero,
    super.key,
  });

  final Widget child;
  final Duration delay;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  static const Duration _duration = Duration(milliseconds: 700);

  /// How far below its place the child starts.
  static const double _rise = 36;

  /// How far down the window the child's top must come before it eases in.
  static const double _line = 0.88;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.delay + _duration,
  );
  late final CurvedAnimation _shown = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      widget.delay.inMilliseconds / _controller.duration!.inMilliseconds,
      1,
      curve: Curves.easeOutCubic,
    ),
  );
  ScrollableState? _scrollable;

  bool get _started => _controller.value > 0 || _controller.isAnimating;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scrollable?.position.removeListener(_check);
    _scrollable = null;
    if (_started && !MediaQuery.disableAnimationsOf(context)) return;
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable == null || MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      return;
    }
    _scrollable = scrollable..position.addListener(_check);
    _checkAfterLayout();
  }

  @override
  void didUpdateWidget(ScrollReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The page changed, e.g. its data arrived: this may have moved into view.
    if (!_started) _checkAfterLayout();
  }

  void _checkAfterLayout() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());

  void _check() {
    final scrollable = _scrollable;
    if (!mounted || _started || scrollable == null) return;
    final box = context.findRenderObject();
    final window = scrollable.context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || window is! RenderBox) return;
    final position = scrollable.position;
    final top = box.localToGlobal(Offset.zero, ancestor: window).dy;
    // The foot of the page can't come any higher, so the end of the scroll shows it too.
    final atEnd =
        position.pixels > 0 && position.pixels >= position.maxScrollExtent - 1;
    if (top > window.size.height * _line && !atEnd) return;
    position.removeListener(_check);
    _scrollable = null;
    _controller.forward();
  }

  @override
  void dispose() {
    _scrollable?.position.removeListener(_check);
    _shown.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _shown,
      alwaysIncludeSemantics: true,
      child: AnimatedBuilder(
        animation: _shown,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _rise * (1 - _shown.value)),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
