#!/usr/bin/env python3
"""Verify com/zyb/modmenu class integrity before build.

Every reference to a field/method of a Lcom/zyb/modmenu/* class must have a
matching declaration, otherwise ART throws NoSuchFieldError/NoSuchMethodError
at runtime (this exact bug shipped twice). Fast, dependency-free.
"""
import re
import sys
import pathlib

FIELD_DECL = re.compile(r'^\s*\.field\s+(?:[\w$]+\s+)*?([\w$]+):(\S+)\s*$', re.M)
METHOD_DECL = re.compile(r'^\s*\.method\s+(?:[\w$]+\s+)*?([\w$<>]+)\((\S*?)\)(\S*)\s*$', re.M)
CLASS_DECL = re.compile(r'^\.class\s+[^\n]*?(L[\w/$]+;)\s*$', re.M)
OWNER_REF = re.compile(r'Lcom/zyb/modmenu/([\w$]+);->([\w$<>]+)(\([^\s]*\)\S*|:\S+)')


def verify(package_dir):
    package_dir = pathlib.Path(package_dir)
    files = sorted(package_dir.glob('*.smali'))
    if not files:
        return ['no smali files in %s' % package_dir]
    decl_fields = set()
    decl_methods = set()
    for f in files:
        text = f.read_text(encoding='utf-8')
        cm = CLASS_DECL.search(text)
        if not cm:
            continue
        cls = cm.group(1)
        for m in FIELD_DECL.finditer(text):
            decl_fields.add((cls, m.group(1), m.group(2)))
        for m in METHOD_DECL.finditer(text):
            decl_methods.add((cls, m.group(1), '(' + m.group(2) + ')' + m.group(3)))
    problems = []
    for f in files:
        text = f.read_text(encoding='utf-8')
        for m in OWNER_REF.finditer(text):
            cls = 'Lcom/zyb/modmenu/%s;' % m.group(1)
            name, tail = m.group(2), m.group(3)
            if tail.startswith('('):
                if (cls, name, tail) not in decl_methods:
                    problems.append('%s: missing method %s->%s%s' % (f.name, cls, name, tail))
            else:
                typ = tail[1:]
                if (cls, name, typ) not in decl_fields:
                    problems.append('%s: missing field %s->%s:%s' % (f.name, cls, name, typ))
    return problems


if __name__ == '__main__':
    probs = verify(sys.argv[1])
    for p in probs:
        print('FAIL', p)
    print('check_modmenu_fields:', 'OK' if not probs else '%d problem(s)' % len(probs))
    sys.exit(1 if probs else 0)
