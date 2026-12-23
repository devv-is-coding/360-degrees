import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// Expects no word of the text [finder] finds to break across two lines, as a word too wide for
/// its box does without any overflow warning. Load the real font first (real_fonts.dart).
void expectWholeWords(WidgetTester tester, Finder finder) {
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(
      of: finder,
      matching: find.byWidgetPredicate(
        (w) => w.runtimeType.toString() == 'RichText',
      ),
      matchRoot: true,
    ),
  );
  final text = paragraph.text.toPlainText();
  for (final word in RegExp(r'\S+').allMatches(text)) {
    final tops = {
      for (final box in paragraph.getBoxesForSelection(
        TextSelection(baseOffset: word.start, extentOffset: word.end),
      ))
        box.top.round(),
    };
    expect(tops, hasLength(1), reason: '"${word.group(0)}" breaks in two');
  }
}
