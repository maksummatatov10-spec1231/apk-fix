#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Ищет в smali обращения к private-членам из другого класса.

Dalvik проверяет доступ строго и на старте бросает:

    java.lang.IllegalAccessError: Field 'com.zyb.modmenu.ModMenu.root'
    is inaccessible to class 'com.zyb.modmenu.ModMenu$3'

javac для таких случаев генерирует синтетические методы `access$000`, но наш
smali пишется руками, поэтому проверяем статически.

Проверяются только сгенерированные/пропатченные файлы: в оригинальном дереве
есть свои тонкости, которые устройство принимает.

Usage:
    python3 tools/check_smali_access.py --root /tmp/hz/mod_out --scoped
"""
import argparse
import os
import re
import sys

CLASS_RE = re.compile(r'^\.class\s+(?:(public|private|protected|static|final|abstract)\s+)*'
                      r'(?:L([^;]+);)')
FIELD_RE = re.compile(r'^\.field\s+((?:(?:public|private|protected|static|final|synthetic)\s+)*)'
                      r'(\S+?):(\S+)')
METHOD_RE = re.compile(r'^\.method\s+((?:(?:public|private|protected|static|final|synthetic)\s+)*)'
                       r'(\S+?)(\(.*)')
REF_RE = re.compile(r'(L[\w/$]+;)->([\w$]+)(?::(\S+))?')

SCOPED_PREFIXES = (
    'smali/com/zyb/modmenu/',
    'smali/com/zyb/loveball/HelloZombieGame.smali',
    'smali/com/zyb/loveball/GamePanel.smali',
    'smali/com/zyb/loveball/assets/LevelData.smali',
    'smali/com/zyb/loveball/assets/SettingData.smali',
    'smali_classes3/com/llx/hpwheels/AndroidLauncher.smali',
)


def package_of(desc):
    return desc[1:].rsplit('/', 1)[0] if '/' in desc[1:] else ''


def member_key(name, desc):
    return '%s:%s' % (name, desc) if desc else name


def collect(path):
    """class -> {'fields': {...}, 'methods': {...}, 'super': str, 'pkg': str}"""
    try:
        lines = open(path, encoding='utf-8').read().split('\n')
    except UnicodeDecodeError:
        return None
    cls = None
    out = {}
    for raw in lines:
        s = raw.strip()
        m = CLASS_RE.match(s)
        if m:
            cls = m.group(2)
            out[cls] = {'fields': {}, 'methods': {}, 'pkg': package_of('L%s;' % cls),
                        'super': None, 'file': path}
            continue
        if s.startswith('.super'):
            if cls:
                out[cls]['super'] = s.split()[-1]
            continue
        if s.startswith('.field'):
            m = FIELD_RE.match(s)
            if m and cls:
                vis = m.group(1).strip().split()[0] if m.group(1).strip() else 'package'
                out[cls]['fields'][m.group(2)] = (vis, m.group(3))
            continue
        if s.startswith('.method'):
            m = METHOD_RE.match(s)
            if m and cls:
                vis = m.group(1).strip().split()[0] if m.group(1).strip() else 'package'
                out[cls]['methods'][m.group(2)] = (vis, m.group(3))
    return out


def check_ref(owner, kind, name, desc, from_class, info):
    members = info['fields'] if kind == 'field' else info['methods']
    if name not in members:
        return None
    vis, mdesc = members[name]
    if vis == 'public':
        return None
    if vis == 'private':
        if from_class == owner:
            return None
        return 'private %s %s->%s is inaccessible from %s' % (
            kind, owner, name, from_class)
    # protected / package-private: разрешено внутри пакета (для protected —
    # также наследникам, но у нас наследование только от внешних классов).
    if package_of(owner) == package_of(from_class):
        return None
    return '%s %s %s->%s is inaccessible from %s' % (
        vis, kind, owner, name, from_class)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--root', required=True)
    ap.add_argument('--scoped', action='store_true')
    a = ap.parse_args()

    classes = {}
    files = []
    for dirpath, _d, filenames in os.walk(a.root):
        for fn in sorted(filenames):
            if not fn.endswith('.smali'):
                continue
            path = os.path.join(dirpath, fn)
            if a.scoped:
                rel = os.path.relpath(path, a.root)
                if not rel.startswith(SCOPED_PREFIXES):
                    continue
            info = collect(path)
            if info:
                classes.update(info)
                files.append((path, info))

    print('classes in scope: %d' % len(classes))
    # файл -> класс, который он содержит
    file_class = {}
    for c, info in classes.items():
        file_class[info['file']] = c

    def is_field_op(s):
        return s.startswith(('iget', 'iput', 'sget', 'sput'))

    bad = 0
    for path, _info in files:
        src = file_class.get(path)
        try:
            lines = open(path, encoding='utf-8').read().split('\n')
        except UnicodeDecodeError:
            continue
        for ln, raw in enumerate(lines, 1):
            s = raw.strip()
            if not (s.startswith('invoke-') or is_field_op(s)):
                continue
            for owner, name, desc in REF_RE.findall(s):
                owner = owner[1:-1]
                if owner not in classes:
                    continue          # внешний класс — не наша забота
                kind = 'field' if is_field_op(s) else 'method'
                err = check_ref(owner, kind, name, desc, src, classes[owner])
                if err:
                    bad += 1
                    print('%s:%d: %s' % (path, ln, err))
    print('checked %d files, %d access violations' % (len(files), bad))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
