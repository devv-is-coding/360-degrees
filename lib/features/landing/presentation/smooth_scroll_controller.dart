import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// A scroll controller whose page glides after the mouse wheel instead of jumping a notch at a
/// time. Notches during a glide add up, so fast scrolling stays fast. The small steps a trackpad
/// sends are smooth already and move the page at once.
///
/// Set [glide] to false when the device asks for less motion.
class SmoothScrollController extends ScrollController {
  bool glide = true;

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => _SmoothScrollPosition(
    physics: physics,
    context: context,
    oldPosition: oldPosition,
    glides: () => glide,
  );
}

class _SmoothScrollPosition extends ScrollPositionWithSingleContext {
  _SmoothScrollPosition({
    required super.physics,
    required super.context,
    required super.oldPosition,
    required this.glides,
  });

  static const Duration _duration = Duration(milliseconds: 380);

  /// Steps shorter than this come from a trackpad, not from a wheel's notches.
  static const double _smallestNotch = 40;

  final bool Function() glides;

  /// The glide under way and where it is heading, so the next notch adds to it.
  ScrollActivity? _glide;
  double _target = 0;

  @override
  void pointerScroll(double delta) {
    final gliding = _glide != null && identical(activity, _glide);
    if (delta == 0 || !glides() || (!gliding && delta.abs() < _smallestNotch)) {
      super.pointerScroll(delta);
      return;
    }
    _target = ((gliding ? _target : pixels) + delta).clamp(
      minScrollExtent,
      maxScrollExtent,
    );
    if (_target == pixels) return;
    unawaited(
      animateTo(_target, duration: _duration, curve: Curves.easeOutCubic),
    );
    _glide = activity;
  }
}
