#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Проверяет, что все обращения к платформе существуют в самом Android.

Ловит ошибки вида:

    java.lang.NoSuchMethodError: No virtual method
    postDelayed(Ljava/lang/Runnable;J)V in class Landroid/os/Handler

— то есть опечатку в дескрипторе или вызов несуществующего метода. Такие
ошибки всплывают только на устройстве, а проверить их можно заранее:
у каждой ссылки из DEX есть имя класса, имя члена и дескриптор, и достаточно
сверить их с `android.jar` из SDK.

`android.jar` — это jar с .class-файлами, поэтому здесь есть минимальный
парсер class-file (нужны только пул констант, поля и методы).

Usage:
    python3 tools/check_android_refs.py --apk out.apk --android-jar android.jar
"""
import argparse
import logging
import os
import struct
import sys
import zipfile

logging.disable(logging.CRITICAL)

REF_RE = None  # set in main


def parse_class(data):
    """Возвращает (class_name, {member_name: descriptor}) для .class файла."""
    if data[:4] != b'\xca\xfe\xba\xbe':
        return None
    try:
        count = struct.unpack_from('>H', data, 8)[0]
        off = 10
        cp = [None] * count
        i = 1
        while i < count:
            tag = data[off]
            off += 1
            if tag == 1:
                ln = struct.unpack_from('>H', data, off)[0]
                off += 2
                cp[i] = data[off:off + ln].decode('utf-8', 'replace')
                off += ln
            elif tag in (3, 4):
                off += 4
            elif tag in (5, 6):
                off += 8
                i += 1
            elif tag in (7, 8, 16, 19, 20):
                off += 2
            elif tag in (9, 10, 11, 12, 17, 18):
                off += 4
            elif tag == 15:
                off += 3
            else:
                return None
            i += 1

        def utf(idx):
            return cp[idx] if 0 < idx < count else None

        access, this_idx, super_idx = struct.unpack_from('>HHH', data, off)
        off += 6
        cls_name = utf(this_idx)
        if cls_name and cp[this_idx] is not None:
            # this_idx указывает на Class, надо разыменовать
            pass
        # Правильно: this_class -> CONSTANT_Class -> name_index
        raw = cp[this_idx]
        if isinstance(raw, int):
            cls_name = utf(raw)
        else:
            cls_name = None
        if not cls_name:
            return None
        cls_name = cls_name.replace('.', '/')

        members = {}

        def skip_attrs(o):
            n = struct.unpack_from('>H', data, o)[0]
            o += 2
            for _ in range(n):
                _idx = struct.unpack_from('>H', data, o)[0]
                ln = struct.unpack_from('>I', data, o + 2)[0]
                o += 6 + ln
            return o

        iface_count = struct.unpack_from('>H', data, off)[0]
        off += 2 + 2 * iface_count

        for section in ('field', 'method'):
            n = struct.unpack_from('>H', data, off)[0]
            off += 2
            for _ in range(n):
                _acc, name_idx, desc_idx = struct.unpack_from('>HHH', data, off)
                off += 6
                off = skip_attrs(off)
                name = utf(name_idx)
                desc = utf(desc_idx)
                if name and desc:
                    members.setdefault(name, set()).add(desc)
        return cls_name, members
    except Exception:
        return None


def load_android_jar(path):
    """class -> {member: {descriptors}} из android.jar."""
    out = {}
    zf = zipfile.ZipFile(path)
    names = zf.namelist()
    if 'classes.dex' in names:
        from androguard.core.dex import DEX
        vm = DEX(zf.read('classes.dex'))
        for cls in vm.get_classes():
            cname = cls.get_name()[1:-1]
            members = {}
            for f in cls.get_fields():
                members.setdefault(f.get_name(), set()).add(f.get_descriptor())
            for m in cls.get_methods():
                members.setdefault(m.get_name(), set()).add(m.get_descriptor())
            out[cname] = members
        return out
    for n in names:
        if not n.endswith('.class'):
            continue
        r = parse_class(zf.read(n))
        if r:
            out[r[0]] = r[1]
    return out


def main():
    global REF_RE
    import re
    REF_RE = re.compile(r'(L[\w/$]+;)->([\w$<>]+):?(\([^)]*\)[\w/$.\[;]*)?')

    ap = argparse.ArgumentParser()
    ap.add_argument('--apk', required=True)
    ap.add_argument('--android-jar', required=True)
    a = ap.parse_args()

    api = load_android_jar(a.android_jar)
    print('android.jar: %d классов' % len(api))

    from androguard.core.dex import DEX
    zf = zipfile.ZipFile(a.apk)
    own = set()
    dexes = []
    for n in sorted(x for x in zf.namelist() if x.endswith('.dex')):
        vm = DEX(zf.read(n))
        dexes.append((n, vm))
        for c in vm.get_classes():
            own.add(c.get_name()[1:-1])

    bad = 0
    checked = 0
    for n, vm in dexes:
        for cls in vm.get_classes():
            cname = cls.get_name()[1:-1]
            for m in cls.get_methods():
                code = m.get_code()
                if code is None:
                    continue
                for ins in code.get_bc().get_instructions():
                    out = ins.get_output()
                    for owner, name, desc in REF_RE.findall(out):
                        owner = owner[1:-1]
                        if owner in own:
                            continue          # свой класс — проверим отдельно
                        if owner not in api:
                            continue          # не платформа (androidx и т.п.)
                        checked += 1
                        members = api[owner]
                        if name not in members:
                            bad += 1
                            if bad <= 40:
                                print('%s %s->%s: нет члена в %s'
                                      % (n, cname, name, owner))
                        elif desc and desc not in members[name]:
                            bad += 1
                            if bad <= 40:
                                print('%s %s->%s:%s: нет такого дескриптора, '
                                      'есть %s'
                                      % (n, cname, name, desc,
                                         sorted(members[name])[:4]))
    print('проверено ссылок на платформу: %d, проблем: %d' % (checked, bad))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
