#!/usr/bin/env python3
"""Hook MainActivity.onCreate + neutralize telemetry literals inside ONE baksmali tree.

Usage: fast_hook.py <baksmali_root>   (exit 3 if MainActivity is not in this tree)
Only the mod-menu entry point is added; no internal-settings/endpoint flags are forced.
"""
import sys
from pathlib import Path

MAIN = 'com/anthropic/claude/mainactivity/MainActivity.smali'
ANCHOR = '    move-object/from16 v1, p0\n'
HOOK = '\n    invoke-static {v1}, Lcom/zyb/modmenu/ModMenu;->start(Landroid/app/Activity;)V\n'
TELEMETRY = [
    ('browser-intake-us5-datadoghq.com', '0' * len('browser-intake-us5-datadoghq.com')),
    ('o0.ingest.sentry.io', '0' * len('o0.ingest.sentry.io')),
    ('docs.sentry.io', '0' * len('docs.sentry.io')),
]


def main():
    root = Path(sys.argv[1])
    main_file = None
    for cand in root.rglob('MainActivity.smali'):
        if str(cand).replace('\\', '/').endswith(MAIN):
            main_file = cand
    if main_file is None:
        sys.exit(3)
    text = main_file.read_text()
    if text.count(ANCHOR) != 1:
        raise SystemExit('onCreate anchor count=%d' % text.count(ANCHOR))
    if 'ModMenu;->start' not in text:
        text = text.replace(ANCHOR, ANCHOR + HOOK)
        main_file.write_text(text)
    changed = 0
    for smali in root.rglob('*.smali'):
        t = smali.read_text()
        n = t
        for a, b in TELEMETRY:
            n = n.replace(a, b)
        if n != t:
            smali.write_text(n)
            changed += 1
    print('hooked', main_file, '; telemetry files changed:', changed)


if __name__ == '__main__':
    main()
