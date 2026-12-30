import 'dart:math';

import 'package:flutter/widgets.dart';

/// [text] writing itself in as [progress] goes from 0 to 1: letter after letter rises into
/// place. Long text goes on to another line between words.
class LetterReveal extends StatelessWidget {
  const LetterReveal({
    required this.text,
    required this.progress,
    this.style,
    super.key,
  });

  final String text;
  final TextStyle? style;
  final Animation<double> progress;

  /// How much of the whole time one letter takes.
  static const double _each = 0.4;

  @override
  Widget build(BuildContext context) {
    final letters = max(1, text.characters.length - 1);
    var place = 0;
    final words = <Widget>[];
    for (final word in text.split(' ')) {
      final row = <Widget>[];
      for (final letter in word.characters) {
        final from = (1 - _each) * min(1, place++ / letters);
        row.add(
          _Letter(
            letter: letter,
            style: style,
            shown: CurvedAnimation(
              parent: progress,
              curve: Interval(from, from + _each, curve: Curves.easeOutCubic),
            ),
          ),
        );
      }
      place++;
      words.add(
        // A word wider than the line gets smaller.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(mainAxisSize: MainAxisSize.min, children: row),
        ),
      );
    }
    return Semantics(
      label: text,
      child: ExcludeSemantics(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 0.26 * (style?.fontSize ?? 14),
          children: words,
        ),
      ),
    );
  }
}

class _Letter extends StatelessWidget {
  const _Letter({required this.letter, required this.shown, this.style});

  final String letter;
  final TextStyle? style;
  final Animation<double> shown;

  static final Animatable<Offset> _rise = Tween(
    begin: const Offset(0, 0.55),
    end: Offset.zero,
  );

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: shown,
    child: SlideTransition(
      position: shown.drive(_rise),
      child: Text(letter, style: style),
    ),
  );
}
