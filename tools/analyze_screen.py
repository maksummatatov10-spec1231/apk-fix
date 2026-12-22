#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Describe an emulator screenshot without human eyes.

The agent has no vision, so this turns a PNG into coarse facts: dominant
colours, a coarse ASCII rendering, and any text found by OCR when
rapidocr-onnxruntime is installed.  Used on the emulator screenshots so a
black screen / crash dialog / actual game menu can be told apart.

Usage:
    python3 tools/analyze_screen.py out/mod.png
"""
import os
import sys


def main():
    path = sys.argv[1]
    try:
        from PIL import Image
    except Exception as e:
        print('PIL unavailable: %r' % (e,))
        return 1
    try:
        im = Image.open(path).convert('RGB')
    except Exception as e:
        print('cannot read %s as an image: %r' % (path, e))
        return 2
    w, h = im.size
    print('size: %dx%d' % (w, h))
    small = im.resize((40, 20))
    pal = small.convert('P', palette=Image.ADAPTIVE, colors=8)
    pal_rgb = pal.getpalette()
    counts = pal.getcolors(40 * 20)
    counts.sort(reverse=True)
    print('dominant colours (count, rgb):')
    for n, idx in counts[:6]:
        c = tuple(pal_rgb[idx * 3:idx * 3 + 3])
        print('  %6d  rgb%s  #%02x%02x%02x' % (n, c, c[0], c[1], c[2]))
    print('ascii (dark = #):')
    g = small.convert('L')
    for y in range(20):
        print('  ' + ''.join(
            '#' if g.getpixel((x, y)) < 64 else
            '+' if g.getpixel((x, y)) < 128 else
            '.' if g.getpixel((x, y)) < 200 else ' '
            for x in range(40)))
    try:
        from rapidocr_onnxruntime import RapidOCR
        engine = RapidOCR()
        res, _ = engine(path)
        if res:
            print('ocr (%d boxes):' % len(res))
            for box, text, score in res[:40]:
                print('  %.2f  %s' % (score, text))
        else:
            print('ocr: no text found')
    except Exception as e:
        print('ocr unavailable: %r' % (e,))
    return 0


if __name__ == '__main__':
    sys.exit(main())
