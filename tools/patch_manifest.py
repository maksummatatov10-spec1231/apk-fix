#!/usr/bin/env python3
"""Insert a <uses-permission> and a <service> into a binary AndroidManifest.xml.

Usage:
    python3 tools/patch_manifest.py --input in.apk --output out.apk \
        [--permission android.permission.SYSTEM_ALERT_WINDOW] \
        [--service com.zyb.modmenu.ModMenuService]

The manifest is parsed as an AXML chunk stream: the string pool gains the new
strings and two element chunks (start/end) are inserted just before the closing
tag of <manifest> / <application>.  The APK ZIP container is rebuilt with the
patched manifest; no signature block is written (the CI signs afterwards).
"""
import argparse
import os
import struct
import sys
import zlib
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fix_apk as F  # noqa: E402

ANDROID_NS = "http://schemas.android.com/apk/res/android"
TYPE_STRING = 0x03


# ---------------------------------------------------------------------------
# AXML chunk helpers
# ---------------------------------------------------------------------------
def parse_chunks(buf):
    if buf[:4] != b"\x03\x00\x08\x00":
        raise RuntimeError("not a binary AndroidManifest.xml")
    header = bytearray(buf[:8])
    chunks = []
    off = 8
    while off < len(buf):
        ctype, hdr, size = struct.unpack_from("<HHI", buf, off)
        if size <= 0:
            break
        chunks.append([ctype, bytearray(buf[off:off + size])])
        off += size
    return header, chunks


def parse_string_pool(chunk):
    (_type, hdr_size, size, count, style_count, flags, strings_start,
     _styles_start) = struct.unpack_from("<HHIIIIII", chunk, 0)
    utf8 = bool(flags & 0x100)
    offsets = [struct.unpack_from("<I", chunk, hdr_size + 4 * i)[0] for i in range(count)]
    strings = []
    for o in offsets:
        # strings_start is relative to the start of this chunk
        p = strings_start + o
        if utf8:
            # u16 utf-16 length, u8 byte length, bytes, NUL
            n = chunk[p + 1]
            strings.append(chunk[p + 2:p + 2 + n].decode("utf-8", "replace"))
        else:
            n = struct.unpack_from("<H", chunk, p)[0]
            strings.append(chunk[p + 2:p + 2 + n * 2].decode("utf-16-le", "replace"))
    return strings, utf8


def build_string_pool(strings, utf8):
    flags = 0x100 if utf8 else 0
    offsets = []
    data = bytearray()
    for s in strings:
        offsets.append(len(data))
        if utf8:
            b = s.encode("utf-8")
            data += struct.pack("<H", len(s)) + struct.pack("<B", len(b)) + b + b"\x00"
        else:
            b = s.encode("utf-16-le")
            data += struct.pack("<H", len(s)) + b + b"\x00\x00"
    hdr_size = 28
    strings_start = hdr_size + 4 * len(strings)
    size = strings_start + len(data)
    out = struct.pack("<HHIIIIII", 0x0001, hdr_size, size, len(strings), 0,
                      flags, strings_start, 0)
    out += b"".join(struct.pack("<I", o) for o in offsets)
    out += data
    return out


def element_name(chunk, strings):
    """Name of a start/end element chunk, or None for other chunks."""
    if chunk[0] not in (0x0102, 0x0103):
        return None
    # node header (8) + lineNumber (4) + comment (4) + ns (4)
    name_idx = struct.unpack_from("<I", chunk[1], 20)[0]
    if name_idx == 0xFFFFFFFF or name_idx >= len(strings):
        return None
    return strings[name_idx]


def make_attr(ns_idx, name_idx, value_idx):
    # ns, name, rawValue, typedValue {size, res0, dataType, data}
    return (struct.pack("<III", ns_idx, name_idx, value_idx)
            + struct.pack("<HBBI", 8, 0, TYPE_STRING, value_idx))


def make_start(line, ns_idx, name_idx, attrs):
    attr_start, attr_size = 20, 20
    body = (struct.pack("<II", line, 0xFFFFFFFF)
            + struct.pack("<II", ns_idx, name_idx)
            + struct.pack("<HHHHHH", attr_start, attr_size, len(attrs), 0, 0, 0)
            + b"".join(attrs))
    # size = chunk header (8) + body
    return struct.pack("<HHI", 0x0102, 16, 8 + len(body)) + body


def make_end(line, ns_idx, name_idx):
    body = struct.pack("<II", line, 0xFFFFFFFF) + struct.pack("<II", ns_idx, name_idx)
    return struct.pack("<HHI", 0x0103, 16, 8 + len(body)) + body


def patch_manifest(manifest, permission, service):
    header, chunks = parse_chunks(manifest)

    # locate the string pool
    pool_idx = None
    strings = []
    utf8 = True
    for i, (ctype, body) in enumerate(chunks):
        if ctype == 0x0001:
            pool_idx = i
            strings, utf8 = parse_string_pool(body)
            break
    if pool_idx is None:
        raise RuntimeError("no string pool in manifest")

    def idx_of(name):
        try:
            return strings.index(name)
        except ValueError:
            strings.append(name)
            return len(strings) - 1

    ns_idx = idx_of(ANDROID_NS)
    name_idx = idx_of("name")
    uses_perm_idx = idx_of("uses-permission")
    service_idx = idx_of("service")
    perm_str_idx = idx_of(permission)
    service_str_idx = idx_of(service)
    chunks[pool_idx][1] = build_string_pool(strings, utf8)

    # find the element chunks we need
    manifest_end = application_end = None
    for i, (ctype, body) in enumerate(chunks):
        nm = element_name((ctype, body), strings)
        if ctype == 0x0103:
            if nm == "manifest":
                manifest_end = i
            elif nm == "application":
                application_end = i
    if manifest_end is None or application_end is None:
        raise RuntimeError("manifest/application closing tag not found")

    no_ns = 0xFFFFFFFF  # elements themselves live in no namespace
    perm_chunk = make_start(0, no_ns, uses_perm_idx,
                            [make_attr(ns_idx, name_idx, perm_str_idx)])
    perm_end = make_end(0, no_ns, uses_perm_idx)
    svc_chunk = make_start(0, no_ns, service_idx,
                           [make_attr(ns_idx, name_idx, service_str_idx)])
    svc_end = make_end(0, no_ns, service_idx)

    # inserting at the later index first keeps the earlier index valid
    chunks[manifest_end:manifest_end] = [[0x0102, bytearray(perm_chunk)],
                                         [0x0103, bytearray(perm_end)]]
    chunks[application_end:application_end] = [[0x0102, bytearray(svc_chunk)],
                                               [0x0103, bytearray(svc_end)]]

    total = 8 + sum(len(body) for _t, body in chunks)
    struct.pack_into("<I", header, 4, total)
    out = bytes(header)
    for _t, body in chunks:
        out += bytes(body)
    return out


def rebuild_apk(src, dst, new_manifest):
    data = open(src, "rb").read()
    entries, _cd_off, _cd_size, _eocd_off = F.parse_central_directory(data)
    zf = zipfile.ZipFile(src)

    co = zlib.compressobj(9, zlib.DEFLATED, -15)
    manifest_comp = co.compress(new_manifest) + co.flush()
    manifest_crc = zlib.crc32(new_manifest) & 0xFFFFFFFF

    out = bytearray()
    new_entries = []
    for entry in entries:
        name = entry["name"].encode("utf-8")
        nlen = len(name)
        if entry["name"] == "AndroidManifest.xml":
            method = 8
            blob = manifest_comp
            crc, usize, csize = manifest_crc, len(new_manifest), len(manifest_comp)
        else:
            method = entry["method"]
            blob = F.read_entry_data(data, entry)
            crc, usize, csize = entry["crc"], entry["usize"], entry["csize"]
            if len(blob) != csize:
                raise RuntimeError("short read for %s" % entry["name"])
        align = F.alignment_for(entry["name"])
        base = len(out) + 30 + nlen
        extra = F.pad_extra(base, align)
        elen = len(extra)
        assert (base + elen) % align == 0
        lh = struct.pack(
            "<IHHHHHIIIHH", 0x04034B50, entry["vneed"], entry["flags"], method,
            entry["mtime"], entry["mdate"], crc, csize, usize, nlen, elen,
        ) + name + extra
        lho = len(out)
        out += lh + blob
        ne = dict(entry)
        ne.update(name_bytes=name, extra=extra, lho=lho, method=method,
                  crc=crc, csize=csize, usize=usize)
        new_entries.append(ne)
    print("rebuilt %d entries, local bytes %d" % (len(new_entries), len(out)))

    cd = bytearray()
    for ne in new_entries:
        name = ne["name_bytes"]
        extra = ne["extra"]
        cd += struct.pack(
            "<IHHHHHHIIIHHHHHII", 0x02014B50, ne["vmade"], ne["vneed"], ne["flags"],
            ne["method"], ne["mtime"], ne["mdate"], ne["crc"], ne["csize"], ne["usize"],
            len(name), len(extra), len(ne["comment"]), ne["disk_start"], ne["iattr"],
            ne["eattr"], ne["lho"],
        ) + name + extra + ne["comment"]
    eocd = struct.pack(
        "<IHHHHIIH", 0x06054B50, 0, 0, len(new_entries), len(new_entries),
        len(cd), len(out), 0)
    final = bytes(out) + bytes(cd) + eocd
    with open(dst, "wb") as f:
        f.write(final)
    print("output: %s (%d bytes)" % (dst, len(final)))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True)
    ap.add_argument("--output", required=True)
    ap.add_argument("--permission", default="android.permission.SYSTEM_ALERT_WINDOW")
    ap.add_argument("--service", default="com.zyb.modmenu.ModMenuService")
    args = ap.parse_args()

    manifest = zipfile.ZipFile(args.input).read("AndroidManifest.xml")
    patched = patch_manifest(manifest, args.permission, args.service)
    rebuild_apk(args.input, args.output, patched)
    print("patched manifest: %d -> %d bytes" % (len(manifest), len(patched)))


if __name__ == "__main__":
    main()
