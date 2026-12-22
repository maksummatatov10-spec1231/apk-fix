#!/usr/bin/env python3
"""Decompile selected classes of an APK's DEX files to Java (androguard DAD).

Usage:
    python3 tools/decompile_classes.py --apk Game.apk --prefix org/hndteam --out java

Writes one .java per class under --out, named <pkg>_<Class>.java.
"""
import argparse
import logging
import os
import sys
import zipfile

logging.disable(logging.CRITICAL)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True)
    ap.add_argument("--prefix", action="append", default=[],
                    help="class name prefix to keep, e.g. org/hndteam/deltarune")
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)

    from androguard.core.dex import DEX
    from androguard.decompiler.decompiler import DecompilerDAD
    try:
        from androguard.core.analysis.analysis import Analysis
    except ImportError:  # androguard < 4
        from androguard.analysis.analysis import Analysis

    sys.setrecursionlimit(20000)
    zf = zipfile.ZipFile(a.apk)
    dex_names = sorted(n for n in zf.namelist() if n.endswith(".dex"))
    total = 0
    for dn in dex_names:
        vm = DEX(zf.read(dn))
        dx = Analysis(vm)
        dx.create_xref()
        dc = DecompilerDAD(vm, dx)
        for cls in vm.get_classes():
            name = cls.get_name()          # Lorg/hndteam/deltarune/RunnerActivity;
            bare = name[1:-1]              # org/hndteam/deltarune/RunnerActivity
            if not any(bare.startswith(p) for p in a.prefix):
                continue
            try:
                src = dc.get_source_class(cls)
            except RecursionError:
                # androguard DAD recurses through the call graph; huge runner
                # classes can blow the interpreter stack.  Must come before
                # `except Exception`, which would swallow it.
                print("FAILED", bare, "RecursionError", flush=True)
                continue
            except Exception as e:
                print("FAILED", bare, repr(e), flush=True)
                continue
            if src is None:
                continue
            out = os.path.join(a.out, bare.replace("/", "_") + ".java")
            with open(out, "w") as f:
                f.write(src)
            total += 1
        print("dex %s done (%d classes kept so far)" % (dn, total), flush=True)
    print("wrote", total, "java files to", a.out)


if __name__ == "__main__":
    main()
