#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Check a built DEX the way the Dalvik verifier does: every register an
instruction reads or writes must exist.

The crash we hit was exactly this rule:

    java.lang.VerifyError: Verifier rejected class com.zyb.modmenu.ModMenu:
    void com.zyb.modmenu.ModMenu.refresh(): [0xFFFFFFFF]
    register index out of range (2 >= 2)

`check_smali.py` catches it in the decoded tree; this script checks the
*compiled* classes.dex, so a broken smali->dex step cannot slip through.
androguard gives us registers_size per method and the instruction operands.

Usage:
    python3 tools/check_dex_registers.py path/to.apk
    python3 tools/check_dex_registers.py path/to/classes.dex
"""
import logging
import os
import re
import sys
import zipfile

logging.disable(logging.CRITICAL)

# operands look like: v2, {v0, v1}, {v0 .. v3}, p0, p1, v2/ff, v3/V
REG = re.compile(r'(?<![\w$./>;])([vp])(\d+)')


def strip_strings(text):
    """androguard prints string literals into the operand text, e.g.
    `const-string v0, "OkHttp cache v1"` — that v1 is not a register."""
    return re.sub(r'"[^"]*"', '""', text)


def check_dex(name, data):
    from androguard.core.dex import DEX
    vm = DEX(data)
    bad = 0
    checked = 0
    for cls in vm.get_classes():
        cname = cls.get_name()
        for m in cls.get_methods():
            code = m.get_code()
            if code is None:
                continue
            total = code.get_registers_size()
            checked += 1
            for ins in code.get_bc().get_instructions():
                # fill-array-data-payload / *-switch-payload are raw byte
                # blobs, not code: their text is arbitrary and matches the
                # register pattern by accident.
                if ins.get_name().endswith('-payload'):
                    continue
                out = strip_strings(ins.get_output())
                for kind, num in REG.findall(out):
                    idx = int(num)
                    if idx >= total:
                        bad += 1
                        if bad <= 40:
                            print('%s %s->%s register %s%d out of range (%d >= %d)'
                                  % (name, cname, m.get_name(), kind, idx, idx, total))
    print('%s: %d methods checked, %d out-of-range register references'
          % (name, checked, bad))
    return bad


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    path = sys.argv[1]
    total_bad = 0
    if path.endswith('.apk') or zipfile.is_zipfile(path):
        zf = zipfile.ZipFile(path)
        for n in sorted(x for x in zf.namelist() if x.endswith('.dex')):
            total_bad += check_dex(n, zf.read(n))
    else:
        total_bad += check_dex(os.path.basename(path), open(path, 'rb').read())
    if total_bad:
        print('RESULT: FAIL (%d problems)' % total_bad)
        return 1
    print('RESULT: OK')
    return 0


if __name__ == '__main__':
    sys.exit(main())
