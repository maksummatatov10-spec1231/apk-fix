#!/usr/bin/env python3
"""Rebuild an APK replacing classes.dex with a patched one, then re-sign (v2).

Usage:
    python3 tools/build_mod.py --input Hello-Zombie.apk --dex mod.apk \
        --output Hello-Zombie-mod.apk [--key-dir .keys]

The input APK is taken byte-for-byte except that `classes.dex` is replaced by
the `classes.dex` found inside --dex.  Stale META-INF v1 signature files are
dropped, the ZIP is rebuilt 4-byte aligned and an APK Signature Scheme v2
block is inserted.
"""
import argparse
import hashlib
import os
import struct
import sys
import zlib
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fix_apk as F  # noqa: E402

DROP = {
    "META-INF/FRUITSMO.RSA", "META-INF/FRUITSMO.SF", "META-INF/MANIFEST.MF",
    "META-INF/GETMODSAPK.RSA", "META-INF/GETMODSAPK.SF",
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True)
    ap.add_argument("--dex", required=True, help="APK supplying the replacement classes.dex")
    ap.add_argument("--output", required=True)
    ap.add_argument("--key-dir", default=None)
    args = ap.parse_args()

    data = open(args.input, "rb").read()
    entries, cd_off, cd_size, eocd_off = F.parse_central_directory(data)
    print("input: %s (%d bytes), %d entries" % (args.input, len(data), len(entries)))

    zf = zipfile.ZipFile(args.input)
    zf_dex = zipfile.ZipFile(args.dex)
    old_dex = zf.read("classes.dex")
    new_dex = zf_dex.read("classes.dex")
    print("classes.dex: %d -> %d bytes" % (len(old_dex), len(new_dex)))

    co = zlib.compressobj(9, zlib.DEFLATED, -15)
    dex_comp = co.compress(new_dex) + co.flush()
    dex_crc = zlib.crc32(new_dex) & 0xFFFFFFFF

    out = bytearray()
    new_entries = []
    for entry in entries:
        if entry["name"] in DROP:
            print("dropping %s" % entry["name"])
            continue
        name = entry["name"].encode("utf-8")
        nlen = len(name)
        if entry["name"] == "classes.dex":
            method = 8
            blob = dex_comp
            crc, usize, csize = dex_crc, len(new_dex), len(dex_comp)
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
    print("central directory: %d bytes" % len(cd))

    key_dir = args.key_dir or F.tempfile.mkdtemp(prefix="hz-mod-key-")
    key, cert = F.generate_key_cert(key_dir)
    print("signing key: %s" % key_dir)

    local = bytes(out)
    eocd_for_digest = struct.pack(
        "<IHHHHIIH", 0x06054B50, 0, 0, len(new_entries), len(new_entries),
        len(cd), len(local), 0)
    content_digest = F.chunked_digest([local, bytes(cd), eocd_for_digest])
    print("content digest: %s" % content_digest.hex())

    v2_value, signed_data, signature, cert_der, pub_der = F.build_v2_block(content_digest, key, cert)
    block = F.build_signing_block(v2_value)
    new_cd_off = len(local) + len(block)
    eocd = struct.pack(
        "<IHHHHIIH", 0x06054B50, 0, 0, len(new_entries), len(new_entries),
        len(cd), new_cd_off, 0)
    final = local + block + bytes(cd) + eocd
    with open(args.output, "wb") as f:
        f.write(final)
    print("output: %s (%d bytes)" % (args.output, len(final)))

    # ---- verification ----
    fd = open(args.output, "rb").read()
    zf2 = zipfile.ZipFile(args.output)
    bad = zf2.testzip()
    assert bad is None, "ZIP CRC check failed for %s" % bad
    feocd = fd.rfind(b"PK\x05\x06")
    fsig, fdisk, fcddisk, fnrecd, fnrec, fcdsize, fcdoff, fclen = struct.unpack_from(
        "<IHHHHIIH", fd, feocd)
    assert fd[fcdoff - 16:fcdoff] == F.SIGNING_BLOCK_MAGIC
    fbs = fcdoff - 8 - struct.unpack_from("<Q", fd, fcdoff - 24)[0]
    assert fbs == len(local), (fbs, len(local))
    pos, end, v2 = fbs + 8, fcdoff - 24, None
    while pos < end:
        pl = struct.unpack_from("<Q", fd, pos)[0]
        pid = struct.unpack_from("<I", fd, pos + 8)[0]
        if pid == F.V2_PAIR_ID:
            v2 = fd[pos + 12:pos + 12 + pl - 4]
        pos += 8 + pl
    assert v2 is not None, "v2 block not found"

    class R:
        def __init__(self, b):
            self.b, self.q = b, 0
        def u32(self):
            v = struct.unpack_from("<I", self.b, self.q)[0]; self.q += 4; return v
        def take(self, n):
            v = self.b[self.q:self.q + n]; self.q += n; return v
        def lp(self):
            n = self.u32(); return self.take(n)
        def seq(self):
            n = self.u32(); end = self.q + n; out = []
            while self.q < end:
                out.append(self.lp())
            return out

    signers = R(v2).seq()
    assert len(signers) == 1
    sr = R(signers[0])
    sd = sr.lp(); sigs = sr.seq(); pub = sr.lp()
    dr = R(sd); digs = dr.seq(); certs = dr.seq(); dr.seq()
    ar = R(digs[0]); alg = ar.u32(); dig = ar.lp()
    assert alg == F.SIG_ALGO_RSA_PKCS1_SHA256
    pubkey = F.serialization.load_der_public_key(pub)
    sr2 = R(sigs[0]); salg = sr2.u32(); sv = sr2.lp()
    assert salg == F.SIG_ALGO_RSA_PKCS1_SHA256
    pubkey.verify(sv, sd, F.padding.PKCS1v15(), F.hashes.SHA256())
    flocal = fd[:fbs]
    fcd = fd[fcdoff:feocd]
    feocd_d = bytearray(fd[feocd:]); struct.pack_into("<I", feocd_d, 16, fbs)
    td = F.chunked_digest([flocal, fcd, bytes(feocd_d)])
    assert td == dig, "content digest mismatch"
    assert zf2.read("classes.dex") == new_dex
    # ---- alignment check (Android needs page-aligned native libs) ----
    pos = 0
    for ne in new_entries:
        (lsig, lvneed, lflags, lmethod, lmtime, lmdate, lcrc, lcsize, lusize,
         lnlen, lelen2) = struct.unpack_from("<IHHHHHIIIHH", fd, pos)
        assert lsig == 0x04034B50, (ne["name"], hex(lsig))
        data_off = pos + 30 + lnlen + lelen2
        need = F.alignment_for(ne["name"])
        assert data_off % need == 0, (ne["name"], data_off, need)
        pos = data_off + lcsize
    assert pos == len(local)
    print("verification: ZIP OK, v2 signature OK, content digest OK, classes.dex OK, alignment OK")
    print("md5:    %s" % hashlib.md5(final).hexdigest())
    print("sha1:   %s" % hashlib.sha1(final).hexdigest())
    print("sha256: %s" % hashlib.sha256(final).hexdigest())
    print("size:   %d" % len(final))


if __name__ == "__main__":
    main()
