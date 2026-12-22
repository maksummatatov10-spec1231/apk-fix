#!/usr/bin/env python3
"""Deep-inspect GameMaker data*.win + libyoyo.so of the Deltarune APK.

What we need to build a quality mod menu:
  1. chunk map of every data*.win  (where rooms/objects/code/strings live)
  2. the save/ini keys the game uses (filech*, dr.ini, hp/love/room/gold...)
  3. native save paths inside libyoyo*.so
Everything lands in --out as small text reports we can commit to git.
"""
import argparse
import json
import re
import struct
import sys
import zipfile

SAVE_KEYS = [
    "filech", "dr.ini", "General", "SOUND", "LANG", "lang",
    "hp", "love", "room", "gold", "name", "xp", "lv",
    "plot", "fun", "weapon", "armor", "wond", "item",
    "dark", "light", "susie", "ralsei", "noelle", "kris",
    "save", "load", "ini_open", "ini_write", "ini_read",
    "game_save", "options", "volume", "fullscreen", "lang_default",
]


def parse_chunks(data, out_chunks, out_strings):
    """Parse one data.win: FORM + chunk list; collect STRG strings."""
    if data[:4] != b"FORM":
        out_chunks.write(f"! not a FORM file, magic={data[:4]!r}\n")
        return {}
    total = struct.unpack_from("<I", data, 4)[0]
    out_chunks.write(f"FORM size={total} file={len(data)}\n")
    pos = 8
    chunks = {}
    n_str = 0
    while pos + 8 <= len(data):
        cid = data[pos:pos + 4].decode("latin1", "replace")
        (clen,) = struct.unpack_from("<I", data, pos + 4)
        body = pos + 8
        chunks[cid] = chunks.get(cid, 0) + 1
        out_chunks.write(f"{cid:4s} off={pos:<10d} len={clen:<10d}\n")
        if cid == "STRG" and clen < 50_000_000:
            n_str += dump_strings(data, body, clen, out_strings)
        pos = body + clen
        if clen == 0 and cid.strip() == "":
            break
    out_chunks.write(f"-- strings dumped: {n_str}\n")
    return chunks


def dump_strings(data, body, clen, out_strings):
    """STRG: uint32 count, then count uint32 offsets (absolute), then
    per string: uint32 length + bytes."""
    count = struct.unpack_from("<I", data, body)[0]
    if count > 5_000_000 or 4 + count * 4 > clen:
        out_strings.write(f"! suspicious STRG count={count}\n")
        return 0
    n = 0
    for i in range(count):
        (soff,) = struct.unpack_from("<I", data, body + 4 + i * 4)
        if soff + 4 > len(data):
            continue
        (slen,) = struct.unpack_from("<I", data, soff)
        if slen > 64 * 1024:
            continue
        raw = data[soff + 4:soff + 4 + slen]
        try:
            s = raw.decode("utf-8")
        except UnicodeDecodeError:
            s = raw.decode("latin1", "replace")
        if s.strip():
            out_strings.write(s.replace("\n", "\\n") + "\n")
            n += 1
    return n


def strings_from_bin(data):
    """ASCII strings >= 6 chars from a native library."""
    return re.findall(rb"[\x20-\x7e]{6,}", data)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--apk", required=True)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    import os
    os.makedirs(args.out, exist_ok=True)
    report = {"apk": args.apk, "data_files": {}, "save_key_hits": {}, "native": {}}
    save_keys_hits = {k: 0 for k in SAVE_KEYS}

    with zipfile.ZipFile(args.apk) as z:
        names = z.namelist()
        data_files = [n for n in names if re.search(r"data\d*\.win$", n)]
        libs = [n for n in names if "libyoyo" in n and n.endswith(".so")]
        report["data_files_list"] = data_files
        report["native_libs"] = libs

        with open(os.path.join(args.out, "gm-chunks.txt"), "w") as fc, \
             open(os.path.join(args.out, "gm-strings.txt"), "w") as fs:
            for df in sorted(data_files):
                info = z.getinfo(df)
                fc.write(f"\n===== {df} ({info.file_size} bytes) =====\n")
                fs.write(f"\n===== {df} =====\n")
                # stream-read big files fully; 162MB is fine on CI runners
                data = z.read(df)
                chunks = parse_chunks(data, fc, fs)
                report["data_files"][df] = {"size": info.file_size,
                                            "chunks": chunks}
                for k in SAVE_KEYS:
                    save_keys_hits[k] += data.count(k.encode())
                del data

        with open(os.path.join(args.out, "native-strings.txt"), "w") as fn:
            for lib in libs[:2]:  # one arch is enough
                fn.write(f"\n===== {lib} =====\n")
                data = z.read(lib)
                strs = strings_from_bin(data)
                report["native"][lib] = {"strings": len(strs)}
                for b in strs:
                    s = b.decode("latin1")
                    if any(k.lower() in s.lower() for k in SAVE_KEYS):
                        fn.write(s + "\n")
                        for k in SAVE_KEYS:
                            if k.lower() in s.lower():
                                save_keys_hits[k] += 1
                del data

    report["save_key_hits"] = save_keys_hits
    with open(os.path.join(args.out, "save-keys.txt"), "w") as fk:
        for k, v in sorted(save_keys_hits.items(), key=lambda kv: -kv[1]):
            fk.write(f"{k}\t{v}\n")
    with open(os.path.join(args.out, "gm-report.json"), "w") as fj:
        json.dump(report, fj, indent=1)
    print("save-key hits:", {k: v for k, v in save_keys_hits.items() if v})
    print("chunks per file:", {d: list(c) for d, c in report["data_files"].items()})


if __name__ == "__main__":
    main()
