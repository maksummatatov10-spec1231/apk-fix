#!/usr/bin/env python3
"""Print a structural report for an APK without extracting it.

Usage:
    python3 tools/inspect_apk.py --apk Game.apk --out report-dir

Writes:
    report-dir/report.json   manifest + structure summary
    report-dir/structure.txt human readable listing
    report-dir/classes.txt   one class descriptor per line (per dex)
"""
import argparse
import hashlib
import json
import os
import sys
import zipfile

logging_off = True
try:
    import logging
    logging.disable(logging.CRITICAL)
except Exception:
    pass


def md5_of(path, chunk=1 << 20):
    h = hashlib.md5()
    with open(path, "rb") as f:
        while True:
            b = f.read(chunk)
            if not b:
                break
            h.update(b)
    return h.hexdigest()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)

    info = {"apk": os.path.basename(a.apk), "size": os.path.getsize(a.apk)}
    info["md5"] = md5_of(a.apk)

    zf = zipfile.ZipFile(a.apk)
    names = zf.namelist()
    info["entries"] = len(names)

    # --- manifest ---
    try:
        from pyaxmlparser import APK
        m = APK(a.apk)
        info["package"] = m.package
        info["app_name"] = m.application
        info["version_name"] = m.version_name
        info["version_code"] = m.version_code
        info["min_sdk"] = m.get_min_sdk_version()
        info["target_sdk"] = m.get_target_sdk_version()
        info["permissions"] = sorted(m.permissions)
        info["launchable"] = m.get_main_activity()
        info["activities"] = sorted(x for x in m.activities)[:200]
        info["services"] = sorted(x for x in m.services)[:100]
        info["receivers"] = sorted(x for x in m.receivers)[:100]
        info["providers"] = sorted(x for x in m.providers)[:100]
        info["native_code"] = sorted(m.native_code)
        info["libraries"] = sorted(x for x in m.libraries)[:200]
    except Exception as e:
        info["manifest_error"] = repr(e)

    # --- dex ---
    dexes = [n for n in names if n.endswith(".dex")]
    info["dex"] = []
    for n in sorted(dexes):
        data = zf.read(n)
        entry = {"name": n, "size": len(data)}
        try:
            from androguard.core.dex import DEX
            vm = DEX(data)
            cls = [c.get_name() for c in vm.get_classes()]
            entry["classes"] = len(cls)
            with open(os.path.join(a.out, "classes_%s.txt" % n.replace("/", "_")), "w") as f:
                f.write("\n".join(cls) + "\n")
        except Exception as e:
            entry["classes_error"] = repr(e)
        info["dex"].append(entry)

    # --- native libs / assets ---
    info["native_libs"] = sorted(n for n in names if n.startswith("lib/"))
    assets = [n for n in names if n.startswith("assets/")]
    info["assets_count"] = len(assets)
    info["assets_total_size"] = sum(zf.getinfo(n).file_size for n in assets)
    info["assets_top"] = sorted({n.split("/")[1] for n in assets if "/" in n[7:]})
    big = sorted(((zf.getinfo(n).file_size, n) for n in names), reverse=True)[:40]
    info["biggest"] = [{"size": s, "name": n} for s, n in big]

    with open(os.path.join(a.out, "report.json"), "w") as f:
        json.dump(info, f, indent=2)

    lines = []
    for k, v in info.items():
        if k in ("dex", "biggest", "assets_top", "native_libs"):
            continue
        lines.append("%s: %s" % (k, v))
    lines.append("")
    lines.append("== dex ==")
    for d in info["dex"]:
        lines.append("  %-40s %10d bytes  classes=%s" % (d["name"], d["size"], d.get("classes")))
    lines.append("")
    lines.append("== assets top-level ==")
    lines += ["  " + x for x in info["assets_top"]]
    lines.append("")
    lines.append("== biggest entries ==")
    for b in info["biggest"]:
        lines.append("  %12d  %s" % (b["size"], b["name"]))
    lines.append("")
    lines.append("== native libs ==")
    lines += ["  " + x for x in info["native_libs"]]
    with open(os.path.join(a.out, "structure.txt"), "w") as f:
        f.write("\n".join(lines) + "\n")
    print("\n".join(lines[:80]))
    print("report written to", a.out)


if __name__ == "__main__":
    main()
