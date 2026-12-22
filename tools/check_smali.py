#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Static check of smali for out-of-range register indices.

The Dalvik verifier rejects a class at load time when an instruction refers to
a register that does not exist, e.g. `.locals 2` while using v2:

    java.lang.VerifyError: Verifier rejected class X:
    ... register index out of range (2 >= 2)

smali/baksmali do not catch this, so we check the decoded tree before building.

Only the files we generate or patch are checked: the original app tree (and
its bundled ad SDKs) contain pre-existing oddities that the device accepts, so
a whole-tree gate would be noise.

Usage:
    python3 tools/check_smali.py --root /tmp/hz/mod_out
    python3 tools/check_smali.py --root /tmp/hz/mod_out --scoped
"""
import argparse
import os
import re
import sys

# A register token is vN/pN that is not part of a type name such as
# Lcom/example/v1/Foo; or .../v7/widget/Bar;
REG_RE = re.compile(r'(?<![\w$./;:])([vp])(\d+)')
METHOD_RE = re.compile(r'^\.method\s+(.*)$')
LOCALS_RE = re.compile(r'^\.(locals|registers)\s+(\d+)\s*$')


def param_sizes(desc):
    """Sizes (1 or 2) of the parameters described by the inner part of a
    method descriptor, e.g. 'J[Ljava/lang/String;I'."""
    sizes = []
    i = 0
    while i < len(desc):
        c = desc[i]
        if c in 'JD':
            sizes.append(2)
            i += 1
        elif c == '[':
            while i < len(desc) and desc[i] == '[':
                i += 1
            if i < len(desc) and desc[i] == 'L':
                while i < len(desc) and desc[i] != ';':
                    i += 1
            i += 1
            sizes.append(1)
        elif c == 'L':
            while i < len(desc) and desc[i] != ';':
                i += 1
            i += 1
            sizes.append(1)
        else:
            sizes.append(1)
            i += 1
    return sizes


def clean(line):
    h = line.find('#')
    if h >= 0:
        line = line[:h]
    return re.sub(r'"[^"]*"', '""', line)


def check_file(path):
    errs = []
    try:
        lines = open(path, encoding='utf-8').read().split('\n')
    except UnicodeDecodeError:
        return errs
    total = None          # total register count of the current method
    pbase = None          # register index of p0
    psize = None
    in_method = False
    for ln, raw in enumerate(lines, 1):
        s = raw.strip()
        m = LOCALS_RE.match(s)
        if m:
            n = int(m.group(2))
            if not in_method:
                errs.append((ln, 'locals outside method'))
                continue
            if m.group(1) == 'locals':
                total = n + sum(psize)
                pbase = n
            else:
                total = n
                pbase = n - sum(psize)
            continue
        if s.startswith('.end method'):
            in_method = False
            total = pbase = psize = None
            continue
        if s.startswith('.method'):
            mm = METHOD_RE.match(s)
            rest = mm.group(1)
            try:
                i = rest.index('(')
                j = rest.rindex(')')
            except ValueError:
                errs.append((ln, 'unparsable method header'))
                in_method = False
                continue
            desc = rest[i + 1:j]
            psize = param_sizes(desc)
            if 'static' not in rest[:i].split():
                psize.insert(0, 1)          # p0 is `this` for instance methods
            total = pbase = None
            in_method = True
            continue
        if not in_method or total is None:
            continue
        for kind, num in REG_RE.findall(clean(raw)):
            idx = int(num) if kind == 'v' else pbase + int(num)
            if idx >= total:
                errs.append((ln, '%s%s -> register %d, but method has only %d'
                              % (kind, num, idx, total)))
    return errs


GENERATED_PREFIXES = (
    'smali/com/zyb/modmenu/',          # make_mod.py + crash_reporter.py
    'smali/com/zyb/loveball/HelloZombieGame.smali',
    'smali/com/zyb/loveball/GamePanel.smali',
    'smali/com/zyb/loveball/assets/LevelData.smali',
    'smali/com/zyb/loveball/assets/SettingData.smali',
    'smali_classes3/com/llx/hpwheels/AndroidLauncher.smali',
)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', required=True)
    ap.add_argument('--scoped', action='store_true',
                    help='check only the files generated/patched by the tools')
    a = ap.parse_args()
    bad = 0
    files = 0
    for dirpath, _dirnames, filenames in os.walk(a.root):
        for fn in sorted(filenames):
            if not fn.endswith('.smali'):
                continue
            path = os.path.join(dirpath, fn)
            if a.scoped:
                rel = os.path.relpath(path, a.root)
                if not rel.startswith(GENERATED_PREFIXES):
                    continue
            files += 1
            errs = check_file(path)
            for ln, msg in errs:
                bad += 1
                print('%s:%d: %s' % (path, ln, msg))
    print('checked %d smali files, %d out-of-range register references' % (files, bad))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
