"""Adds the peso sign to an agency's fonts when they have none, as DM Sans.

Android draws a missing character with a font of its own, but some phones have none for the
peso sign and show an empty box instead. The sign is the font's own P with two bars across its
bowl, so it matches every weight. Only for a font whose licence allows changes, such as the SIL Open
Font License of DM Sans.

Run it after adding or replacing a font file, with the agency's folder name (needs fonttools):

    py -3 tool/add_peso_sign.py dumaguete
"""

import sys
from pathlib import Path

from fontTools.pens.recordingPen import DecomposingRecordingPen
from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.ttLib import TTFont

PESO = 0x20B1
AGENCIES = Path(__file__).resolve().parent.parent / 'agencies'


def bounds(glyphs, name):
    pen = BoundsPen(glyphs)
    glyphs[name].draw(pen)
    return pen.bounds


def add_peso(path):
    font = TTFont(path)
    cmap = font.getBestCmap()
    if PESO in cmap:
        return f'{path.name}: already there'
    glyphs = font.getGlyphSet()
    letter = cmap[ord('P')]
    left, _, right, top = bounds(glyphs, letter)
    _, dash_low, _, dash_high = bounds(glyphs, cmap[ord('-')])
    # Thinner than the letter's own strokes, so the bowl stays open.
    thick = round((dash_high - dash_low) * 0.62)
    reach = 62
    shift = 56

    pen = TTGlyphPen(None)
    outline = DecomposingRecordingPen(glyphs)
    glyphs[letter].draw(outline)
    for command, points in outline.value:
        getattr(pen, command)(*[(x + shift, y) for x, y in points])
    start, end = left + shift - reach, right + shift + reach
    for middle in (round(top * 0.76), round(top * 0.575)):
        low, high = middle - thick // 2, middle - thick // 2 + thick
        # Clockwise, as the letter's outline, so where they cross stays filled.
        pen.moveTo((start, low))
        pen.lineTo((start, high))
        pen.lineTo((end, high))
        pen.lineTo((end, low))
        pen.closePath()

    name = 'uni20B1'
    font.setGlyphOrder([*font.getGlyphOrder(), name])
    glyph = pen.glyph()
    font['glyf'][name] = glyph
    glyph.recalcBounds(font['glyf'])
    font['hmtx'][name] = (font['hmtx'][letter][0] + 2 * shift, glyph.xMin)
    for table in font['cmap'].tables:
        if table.isUnicode():
            table.cmap[PESO] = name
    if 'GDEF' in font and font['GDEF'].table.GlyphClassDef:
        font['GDEF'].table.GlyphClassDef.classDefs[name] = 1
    font.save(path)
    return f'{path.name}: added'


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit('Which agency? For example: py -3 tool/add_peso_sign.py dumaguete')
    fonts = sorted((AGENCIES / sys.argv[1] / 'fonts').glob('*.ttf'))
    if not fonts:
        sys.exit(f'There are no fonts in {AGENCIES / sys.argv[1] / "fonts"}')
    for path in fonts:
        print(add_peso(path))
