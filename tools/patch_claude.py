#!/usr/bin/env python3
"""Patch a binary AndroidManifest.xml inside an APK without rebuilding resources.

Currently supports:
  --min-sdk N                 lower minSdkVersion (e.g. 32 -> 31 for Android 12)
  --strip-permission PREFIX   remove <uses-permission name="PREFIX..."/> entries

Strips old signature files (META-INF/*.SF, *.RSA, *.DSA) so the caller can
zipalign + apksigner sign with a fresh key. Preserves all other ZIP entries.
"""
import argparse
import os
import struct
import sys
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fix_apk as F  # noqa: E402
import patch_manifest as P  # noqa: E402

SIGNATURE_SUFFIXES = (".SF", ".RSA", ".DSA", ".EC")


def _attr_value(body, strings, target="name"):
    as_, asz, ac = struct.unpack_from("<HHH", body, 24)
    for i in range(ac):
        ao = 16 + as_ + i * asz
        ns, an, rv = struct.unpack_from("<III", body, ao)
        attr = strings[an] if an < len(strings) else ""
        if attr == target:
            return strings[rv] if rv < len(strings) else ""
    return None


def patch_axml(buf, min_sdk=None, strip_prefixes=(), strip_components=()):
    if buf[:4] != b"\x03\x00\x08\x00":
        raise RuntimeError("not a binary AndroidManifest.xml")
    header, chunks = P.parse_chunks(buf)
    strings = []
    for ctype, body in chunks:
        if ctype == 0x0001:
            strings, _ = P.parse_string_pool(body)
            break
    else:
        raise RuntimeError("no string pool")

    removed = []
    out_chunks = []
    skip_depth = 0
    for ctype, body in chunks:
        if skip_depth:
            if ctype == 0x0102:
                skip_depth += 1
            elif ctype == 0x0103:
                skip_depth -= 1
            continue
        if ctype == 0x0102:
            name_idx = struct.unpack_from("<I", body, 20)[0]
            elem = strings[name_idx] if name_idx < len(strings) else ""
            val = _attr_value(body, strings)
            if elem == "uses-permission" and strip_prefixes and val:
                if any(val.startswith(pref) for pref in strip_prefixes):
                    removed.append(val)
                    skip_depth = 1
                    continue
            if elem in ("service", "receiver", "activity", "provider") and strip_components and val:
                if val in strip_components:
                    removed.append(val)
                    skip_depth = 1
                    continue
        out_chunks.append(bytes(body))

    merged = header + b"".join(out_chunks)
    if min_sdk is not None:
        off, dtype, old = F.find_min_sdk_offset(merged)
        if dtype != 0x10:
            raise RuntimeError("unexpected minSdkVersion data type 0x%x" % dtype)
        merged = merged[:off] + struct.pack("<I", min_sdk) + merged[off + 4:]
        off2, _, new = F.find_min_sdk_offset(merged)
        assert new == min_sdk and off2 == off
    return merged, removed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--in", dest="src", required=True)
    ap.add_argument("--out", dest="dst", required=True)
    ap.add_argument("--min-sdk", type=int, default=None)
    ap.add_argument("--strip-permission", action="append", default=[])
    ap.add_argument("--strip-component", action="append", default=[])
    a = ap.parse_args()

    zin = zipfile.ZipFile(a.src, "r")
    manifest = zin.read("AndroidManifest.xml")
    patched, removed = patch_axml(manifest, a.min_sdk, a.strip_permission, a.strip_component)
    print("minSdk:", a.min_sdk, "stripped permissions:", len(removed))

    zout = zipfile.ZipFile(a.dst, "w")
    skip = 0
    for item in zin.infolist():
        if item.filename.startswith("META-INF/") and item.filename.upper().endswith(SIGNATURE_SUFFIXES):
            skip += 1
            continue
        data = patched if item.filename == "AndroidManifest.xml" else zin.read(item.filename)
        zi = zipfile.ZipInfo(item.filename, date_time=item.date_time)
        zi.compress_type = item.compress_type
        zi.external_attr = item.external_attr
        zi.create_system = item.create_system
        zout.writestr(zi, data)
    zout.close()
    zin.close()
    print("wrote", a.dst, "size", os.path.getsize(a.dst), "dropped sig files", skip)


if __name__ == "__main__":
    main()
