#!/usr/bin/env python3
"""Dump every element and attribute of a binary AndroidManifest.xml."""
import argparse
import struct
import sys
import zipfile

sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.abspath(__file__)))
import patch_manifest as P  # noqa: E402

TYPE_MAP = {
    0x00: "NULL", 0x01: "REFERENCE", 0x02: "ATTRIBUTE", 0x03: "STRING",
    0x04: "FLOAT", 0x05: "DIMENSION", 0x06: "FRACTION", 0x10: "INT_DEC",
    0x11: "INT_HEX", 0x12: "INT_BOOLEAN", 0x1D: "INT_COLOR_ARGB8",
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    zf = zipfile.ZipFile(a.apk)
    buf = zf.read("AndroidManifest.xml")
    header, chunks = P.parse_chunks(buf)
    strings = []
    for ctype, body in chunks:
        if ctype == 0x0001:
            strings, _ = P.parse_string_pool(body)
            break

    lines = []
    depth = 0
    for ctype, body in chunks:
        if ctype == 0x0102:
            name_idx = struct.unpack_from("<I", body, 20)[0]
            name = strings[name_idx] if name_idx < len(strings) else "?"
            as_, asz, ac = struct.unpack_from("<HHH", body, 24)
            attrs = []
            for i in range(ac):
                ao = 16 + as_ + i * asz
                ns, an, rv = struct.unpack_from("<III", body, ao)
                _sz, _r0, dt, data = struct.unpack_from("<HBB I", body, ao + 12)
                aname = strings[an] if an < len(strings) else "?"
                if dt == 0x03:
                    val = strings[data] if data < len(strings) else "?"
                elif dt == 0x12:
                    val = "true" if data else "false"
                elif dt in (0x10, 0x11, 0x1D):
                    val = str(data)
                elif dt == 0x01:
                    val = "@0x%08x" % data
                else:
                    val = "0x%08x" % data
                attrs.append("%s=%s" % (aname, val))
            lines.append("  " * depth + "<%s %s>" % (name, " ".join(attrs)))
            depth += 1
        elif ctype == 0x0103:
            depth = max(0, depth - 1)
            name_idx = struct.unpack_from("<I", body, 20)[0]
            name = strings[name_idx] if name_idx < len(strings) else "?"
            lines.append("  " * depth + "</%s>" % name)
    open(a.out, "w").write("\n".join(lines) + "\n")
    print("elements:", len(lines), "strings:", len(strings))


if __name__ == "__main__":
    main()
