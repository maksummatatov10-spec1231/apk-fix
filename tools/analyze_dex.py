#!/usr/bin/env python3
"""Static analysis of Android DEX files without a JVM.

Extracts string/type/proto/method/class tables and reports Android framework
references, so API-level compatibility can be assessed on a plain Python host.
"""
import argparse
import json
import os
import struct
import sys
import zipfile

ULEB_MAX = 5


def uleb128(buf, off):
    result = 0
    shift = 0
    for _ in range(ULEB_MAX):
        b = buf[off]
        off += 1
        result |= (b & 0x7F) << shift
        if not (b & 0x80):
            return result, off
        shift += 7
    raise ValueError("bad uleb128")


def mutf8(buf, off):
    _utf16_len, off = uleb128(buf, off)
    end = buf.index(0, off)
    raw = buf[off:end]
    out = []
    i = 0
    while i < len(raw):
        b = raw[i]
        if b < 0x80:
            out.append(chr(b))
            i += 1
        elif (b & 0xE0) == 0xC0:
            out.append(chr(((b & 0x1F) << 6) | (raw[i + 1] & 0x3F)))
            i += 2
        elif (b & 0xF0) == 0xE0:
            out.append(chr(((b & 0x0F) << 12) | ((raw[i + 1] & 0x3F) << 6) | (raw[i + 2] & 0x3F)))
            i += 3
        else:
            out.append("\ufffd")
            i += 1
    return "".join(out)


def parse_dex(buf):
    if buf[:4] != b"dex\n":
        raise ValueError("not dex")
    hdr = struct.unpack_from("<20I", buf, 32)
    (file_size, header_size, _endian, link_size, link_off, map_off,
     string_ids_size, string_ids_off, type_ids_size, type_ids_off,
     proto_ids_size, proto_ids_off, field_ids_size, field_ids_off,
     method_ids_size, method_ids_off, class_defs_size, class_defs_off,
     data_size, data_off) = hdr

    strings = []
    for i in range(string_ids_size):
        soff = struct.unpack_from("<I", buf, string_ids_off + 4 * i)[0]
        strings.append(mutf8(buf, soff))

    types = [strings[struct.unpack_from("<I", buf, type_ids_off + 4 * i)[0]]
             for i in range(type_ids_size)]

    protos = []
    for i in range(proto_ids_size):
        shorty_idx, ret_idx, params_off = struct.unpack_from("<II I", buf, proto_ids_off + 12 * i)
        n = struct.unpack_from("<I", buf, params_off)[0] if params_off else 0
        params = [types[struct.unpack_from("<H", buf, params_off + 4 + 2 * j)[0]]
                  for j in range(n)]
        protos.append((types[ret_idx], params))

    methods = []
    for i in range(method_ids_size):
        cidx, pidx, nidx = struct.unpack_from("<HHI", buf, method_ids_off + 8 * i)
        ret, params = protos[pidx]
        methods.append((types[cidx], strings[nidx], params, ret))

    classes = []
    for i in range(class_defs_size):
        cidx = struct.unpack_from("<I", buf, class_defs_off + 32 * i)[0]
        classes.append(types[cidx])

    return {
        "strings": strings,
        "types": types,
        "protos": protos,
        "methods": methods,
        "classes": classes,
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()

    zf = zipfile.ZipFile(a.apk)
    dexes = sorted(n for n in zf.namelist() if n.startswith("classes") and n.endswith(".dex"))
    all_methods = set()
    all_types = set()
    all_classes = []
    dex_stats = {}
    for name in dexes:
        d = parse_dex(zf.read(name))
        dex_stats[name] = {
            "strings": len(d["strings"]), "types": len(d["types"]),
            "methods": len(d["methods"]), "classes": len(d["classes"]),
        }
        all_types.update(d["types"])
        all_classes.extend(d["classes"])
        for cls, mname, params, ret in d["methods"]:
            if cls.startswith("Landroid/") or cls.startswith("Ljava/"):
                sig = "%s;->%s(%s)%s" % (cls, mname, "".join(params), ret)
                all_methods.add(sig)

    android_types = sorted(t for t in all_types if t.startswith("Landroid/"))
    android_methods = sorted(all_methods)
    os.makedirs(a.out, exist_ok=True)
    with open(os.path.join(a.out, "android-types.txt"), "w") as f:
        f.write("\n".join(android_types) + "\n")
    with open(os.path.join(a.out, "android-methods.txt"), "w") as f:
        f.write("\n".join(android_methods) + "\n")
    with open(os.path.join(a.out, "classes.txt"), "w") as f:
        f.write("\n".join(sorted(all_classes)) + "\n")
    with open(os.path.join(a.out, "summary.json"), "w") as f:
        json.dump({
            "dexes": dex_stats,
            "total_classes": len(all_classes),
            "unique_android_types": len(android_types),
            "unique_android_methods": len(android_methods),
        }, f, indent=2)
    print(json.dumps(json.load(open(os.path.join(a.out, "summary.json"))), indent=2))


if __name__ == "__main__":
    main()
