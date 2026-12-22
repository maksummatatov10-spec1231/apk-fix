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
        data = open(path, 'rb').read()
    except Exception as e:
        print('cannot read %s: %r' % (path, e))
        return 2
    # `adb exec-out screencap -p` иногда добавляет байт 0x0A после IEND, и
    # PIL такой файл не открывает. Обрезаем хвост по IEND.
    end = data.rfind(b'IEND')
    if end >= 0 and end + 8 < len(data):
        data = data[:end + 8]
        print('trimmed trailing bytes to %d' % len(data))
    try:
        import io
        im = Image.open(io.BytesIO(data)).convert('RGB')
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
        result = engine(path)
        # 不同 версии возвращают (results, elapse) или просто results
        res = result[0] if isinstance(result, tuple) else result
        if res:
            print('ocr (%d boxes):' % len(res))
            for item in res[:40]:
                # сам кортеж может быть (box, text, score) или (box, text)
                box = item[0]
                text = item[1]
                score = item[2] if len(item) > 2 else 0.0
                try:
                    score = float(score)
                except (TypeError, ValueError):
                    score = 0.0
                print('  %.2f  %s' % (score, text))
        else:
            print('ocr: no text found')
    except Exception as e:
        print('ocr unavailable: %r' % (e,))
    return 0


if __name__ == '__main__':
    sys.exit(main())
