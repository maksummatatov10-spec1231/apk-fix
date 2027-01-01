#!/usr/bin/env python3
"""Patch an APK's minSdkVersion and re-sign it (APK Signature Scheme v2).

Usage:
    python3 tools/fix_apk.py --input in.apk --output out.apk --min-sdk 31

The tool:
  1. locates the <uses-sdk android:minSdkVersion> attribute in the binary
     AndroidManifest.xml and rewrites its integer value;
  2. rebuilds the ZIP container (dropping stale META-INF v1 signature files);
  3. signs the result with a freshly generated RSA key using the APK
     Signature Scheme v2 (RSASSA-PKCS1-v1_5 with SHA-256);
  4. verifies the signature, the content digest and the ZIP structure.
"""
import argparse
import datetime
import hashlib
import os
import struct
import sys
import tempfile
import zlib
import zipfile

CHUNK_SIZE = 1 << 20
SIGNING_BLOCK_MAGIC = b"APK Sig Block 42"
V2_PAIR_ID = 0x7109871a
SIG_ALGO_RSA_PKCS1_SHA256 = 0x0103


def alignment_for(name):
    """ZIP data alignment Android expects for an entry.

    Native libraries must be page-aligned (zipalign -p) because the app uses
    android:extractNativeLibs="false" and the linker mmaps them straight from
    the APK.  Everything else only needs 4-byte alignment.
    """
    if name.startswith("lib/") and name.endswith(".so"):
        return 4096
    return 4


def pad_extra(base, align):
    """Extra-field bytes that make the entry data start `align`-byte aligned."""
    rem = (-base) % align
    if rem == 0:
        return b""
    # an extra field needs a 4-byte header; keep the same residue mod `align`
    elen = rem if rem >= 4 else rem + align
    return struct.pack("<HH", 0x0000, elen - 4) + b"\x00" * (elen - 4)


# ---------------------------------------------------------------------------
# ZIP helpers
# ---------------------------------------------------------------------------
def parse_central_directory(data):
    eocd = data.rfind(b"PK\x05\x06")
    if eocd < 0:
        raise RuntimeError("EOCD not found")
    (sig, disk, cd_disk, nrec_disk, nrec, cd_size, cd_off, comment_len) = struct.unpack_from(
        "<IHHHHIIH", data, eocd
    )
    if sig != 0x06054B50:
        raise RuntimeError("bad EOCD signature")
    entries = []
    pos = cd_off
    for _ in range(nrec):
        if data[pos:pos + 4] != b"PK\x01\x02":
            raise RuntimeError("bad central directory entry at %d" % pos)
        (
            _csig, vmade, vneed, flags, method, mtime, mdate, crc, csize, usize,
            nlen, elen, clen, disk_start, iattr, eattr, lho,
        ) = struct.unpack_from("<IHHHHHHIIIHHHHHII", data, pos)
        name = data[pos + 46:pos + 46 + nlen].decode("utf-8")
        extra = data[pos + 46 + nlen:pos + 46 + nlen + elen]
        comment = data[pos + 46 + nlen + elen:pos + 46 + nlen + elen + clen]
        entries.append(dict(
            vmade=vmade, vneed=vneed, flags=flags, method=method, mtime=mtime,
            mdate=mdate, crc=crc, csize=csize, usize=usize, name=name, extra=extra,
            comment=comment, disk_start=disk_start, iattr=iattr, eattr=eattr, lho=lho,
        ))
        pos += 46 + nlen + elen + clen
    return entries, cd_off, cd_size, eocd


def read_entry_data(data, entry):
    lho = entry["lho"]
    if data[lho:lho + 4] != b"PK\x03\x04":
        raise RuntimeError("bad local header for %s" % entry["name"])
    (lsig, lvneed, lflags, lmethod, lmtime, lmdate, lcrc, lcsize, lusize,
     lnlen, lelen) = struct.unpack_from("<IHHHHHIIIHH", data, lho)
    data_off = lho + 30 + lnlen + lelen
    return data[data_off:data_off + entry["csize"]]


# ---------------------------------------------------------------------------
# Binary XML (AXML) helpers
# ---------------------------------------------------------------------------
def _parse_string_pool(buf, off):
    (_type, hdr_size, size, count, style_count, flags, strings_start,
     _styles_start) = struct.unpack_from("<HHIIIIII", buf, off)
    utf8 = bool(flags & 0x100)
    offsets = [struct.unpack_from("<I", buf, off + hdr_size + 4 * i)[0] for i in range(count)]
    strings = []
    for o in offsets:
        p = off + strings_start + o
        if utf8:
            # u16 code-unit length, u8 byte length, bytes
            n = buf[p + 1]
            s = buf[p + 2:p + 2 + n].decode("utf-8", "replace")
        else:
            n = struct.unpack_from("<H", buf, p)[0]
            s = buf[p + 2:p + 2 + n * 2].decode("utf-16-le", "replace")
        strings.append(s)
    return strings


def find_min_sdk_offset(manifest):
    """Return the byte offset of the minSdkVersion attribute's data field."""
    if manifest[:4] != b"\x03\x00\x08\x00":
        raise RuntimeError("not a binary AndroidManifest.xml")
    strings = []
    resource_map = []
    off = 8
    found = []
    while off < len(manifest):
        ctype, hdr_size, size = struct.unpack_from("<HHI", manifest, off)
        if size <= 0:
            break
        if ctype == 0x0001:
            strings = _parse_string_pool(manifest, off)
        elif ctype == 0x0180:
            n = (size - hdr_size) // 4
            resource_map = [struct.unpack_from("<I", manifest, off + hdr_size + 4 * i)[0] for i in range(n)]
        elif ctype == 0x0102:  # start element
            name_idx = struct.unpack_from("<I", manifest, off + 20)[0]
            elem = strings[name_idx] if name_idx < len(strings) else ""
            attr_start, attr_size, attr_count = struct.unpack_from("<HHH", manifest, off + 24)
            for i in range(attr_count):
                ao = off + 16 + attr_start + i * attr_size
                ns, attr_name, raw_value = struct.unpack_from("<III", manifest, ao)
                _tsize, _res0, dtype = struct.unpack_from("<HBB", manifest, ao + 12)
                dfield = struct.unpack_from("<I", manifest, ao + 16)[0]
                nm = strings[attr_name] if attr_name < len(strings) else ""
                if elem == "uses-sdk" and nm == "minSdkVersion":
                    found.append((ao + 16, dtype, dfield))
        off += size
    if len(found) != 1:
        raise RuntimeError("expected exactly one uses-sdk/minSdkVersion attribute, found %d" % len(found))
    return found[0]


# ---------------------------------------------------------------------------
# Signature helpers
# ---------------------------------------------------------------------------
def _lp(data):
    return struct.pack("<I", len(data)) + data


def _seq(items):
    body = b"".join(_lp(item) for item in items)
    return _lp(body)


def chunked_digest(sections):
    digests = []
    for data in sections:
        for i in range(0, len(data), CHUNK_SIZE):
            chunk = data[i:i + CHUNK_SIZE]
            digests.append(hashlib.sha256(b"\xa5" + struct.pack("<I", len(chunk)) + chunk).digest())
    return hashlib.sha256(b"\x5a" + struct.pack("<I", len(digests)) + b"".join(digests)).digest()


def generate_key_cert(key_dir):
    from cryptography import x509
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import padding, rsa
    from cryptography.x509.oid import NameOID

    os.makedirs(key_dir, exist_ok=True)
    key_path = os.path.join(key_dir, "fix_key.pem")
    cert_path = os.path.join(key_dir, "fix_cert.pem")
    if os.path.exists(key_path) and os.path.exists(cert_path):
        key = serialization.load_pem_private_key(open(key_path, "rb").read(), password=None)
        cert = x509.load_pem_x509_certificate(open(cert_path, "rb").read())
        return key, cert
    key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    subject = x509.Name([
        x509.NameAttribute(NameOID.COUNTRY_NAME, "FR"),
        x509.NameAttribute(NameOID.STATE_OR_PROVINCE_NAME, "Ile-de-France"),
        x509.NameAttribute(NameOID.LOCALITY_NAME, "Paris"),
        x509.NameAttribute(NameOID.ORGANIZATION_NAME, "APK-FIX"),
        x509.NameAttribute(NameOID.ORGANIZATIONAL_UNIT_NAME, "APK-FIX"),
        x509.NameAttribute(NameOID.COMMON_NAME, "APK-FIX"),
    ])
    cert = (x509.CertificateBuilder()
            .subject_name(subject).issuer_name(subject)
            .public_key(key.public_key())
            .serial_number(x509.random_serial_number())
            .not_valid_before(datetime.datetime(2024, 1, 1))
            .not_valid_after(datetime.datetime(2050, 1, 1))
            .sign(key, hashes.SHA256()))
    open(key_path, "wb").write(key.private_bytes(
        serialization.Encoding.PEM, serialization.PrivateFormat.TraditionalOpenSSL,
        serialization.NoEncryption()))
    open(cert_path, "wb").write(cert.public_bytes(serialization.Encoding.PEM))
    return key, cert


def build_v2_block(content_digest, key, cert):
    cert_der = cert.public_bytes(serialization.Encoding.DER)
    pub_der = key.public_key().public_bytes(
        serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
    digest_elem = struct.pack("<I", SIG_ALGO_RSA_PKCS1_SHA256) + _lp(content_digest)
    signed_data = _seq([digest_elem]) + _seq([cert_der]) + _seq([])
    signature = key.sign(signed_data, padding.PKCS1v15(), hashes.SHA256())
    sig_elem = struct.pack("<I", SIG_ALGO_RSA_PKCS1_SHA256) + _lp(signature)
    signer_data = _lp(signed_data) + _seq([sig_elem]) + _lp(pub_der)
    return _seq([signer_data]), signed_data, signature, cert_der, pub_der


def build_signing_block(v2_value):
    pair_len = 4 + len(v2_value)
    pair = struct.pack("<Q", pair_len) + struct.pack("<I", V2_PAIR_ID) + v2_value
    size = len(pair) + 8 + len(SIGNING_BLOCK_MAGIC)
    return struct.pack("<Q", size) + pair + struct.pack("<Q", size) + SIGNING_BLOCK_MAGIC


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True)
    ap.add_argument("--output", required=True)
    ap.add_argument("--min-sdk", type=int, default=31)
    ap.add_argument("--key-dir", default=None)
    args = ap.parse_args()

    data = open(args.input, "rb").read()
    entries, cd_off, cd_size, eocd_off = parse_central_directory(data)
    print("input: %s (%d bytes), %d entries" % (args.input, len(data), len(entries)))

    zf = zipfile.ZipFile(args.input)
    manifest = bytearray(zf.read("AndroidManifest.xml"))
    off, dtype, value = find_min_sdk_offset(bytes(manifest))
    print("minSdkVersion attribute at uncompressed offset %d: type=0x%x value=%d" % (off, dtype, value))
    if dtype != 0x10:
        raise RuntimeError("minSdkVersion is not an INT_DEC attribute (type 0x%x)" % dtype)
    if value == args.min_sdk:
        print("minSdkVersion already %d" % args.min_sdk)
    else:
        struct.pack_into("<I", manifest, off, args.min_sdk)
        print("patched minSdkVersion %d -> %d" % (value, args.min_sdk))

    co = zlib.compressobj(9, zlib.DEFLATED, -15)
    manifest_comp = co.compress(bytes(manifest)) + co.flush()
    manifest_crc = zlib.crc32(bytes(manifest)) & 0xFFFFFFFF

    drop = {"META-INF/GETMODSAPK.RSA", "META-INF/GETMODSAPK.SF", "META-INF/MANIFEST.MF"}
    out = bytearray()
    new_entries = []
    for entry in entries:
        if entry["name"] in drop:
            continue
        name = entry["name"].encode("utf-8")
        nlen = len(name)
        if entry["name"] == "AndroidManifest.xml":
            method = 8
            blob = manifest_comp
            crc, usize, csize = manifest_crc, len(manifest), len(manifest_comp)
        else:
            method = entry["method"]
            blob = read_entry_data(data, entry)
            crc, usize, csize = entry["crc"], entry["usize"], entry["csize"]
            if len(blob) != csize:
                raise RuntimeError("short read for %s" % entry["name"])
        # align the entry data (page-aligned for native libs) with a padding extra field
        align = alignment_for(entry["name"])
        base = len(out) + 30 + nlen
        extra = pad_extra(base, align)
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

    key_dir = args.key_dir or tempfile.mkdtemp(prefix="apk-fix-key-")
    key, cert = generate_key_cert(key_dir)
    print("signing key: %s" % key_dir)

    local = bytes(out)
    eocd_for_digest = struct.pack(
        "<IHHHHIIH", 0x06054B50, 0, 0, len(new_entries), len(new_entries),
        len(cd), len(local), 0)
    content_digest = chunked_digest([local, bytes(cd), eocd_for_digest])
    print("content digest: %s" % content_digest.hex())

    v2_value, signed_data, signature, cert_der, pub_der = build_v2_block(content_digest, key, cert)
    block = build_signing_block(v2_value)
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
    assert fd[fcdoff - 16:fcdoff] == SIGNING_BLOCK_MAGIC
    fbs = fcdoff - 8 - struct.unpack_from("<Q", fd, fcdoff - 24)[0]
    assert fbs == len(local), (fbs, len(local))
    pos, end, v2 = fbs + 8, fcdoff - 24, None
    while pos < end:
        pl = struct.unpack_from("<Q", fd, pos)[0]
        pid = struct.unpack_from("<I", fd, pos + 8)[0]
        if pid == V2_PAIR_ID:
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
    assert alg == SIG_ALGO_RSA_PKCS1_SHA256
    pubkey = serialization.load_der_public_key(pub)
    sr2 = R(sigs[0]); salg = sr2.u32(); sv = sr2.lp()
    assert salg == SIG_ALGO_RSA_PKCS1_SHA256
    pubkey.verify(sv, sd, padding.PKCS1v15(), hashes.SHA256())
    flocal = fd[:fbs]
    fcd = fd[fcdoff:feocd]
    feocd_d = bytearray(fd[feocd:]); struct.pack_into("<I", feocd_d, 16, fbs)
    td = chunked_digest([flocal, fcd, bytes(feocd_d)])
    assert td == dig, "content digest mismatch"
    man2 = zf2.read("AndroidManifest.xml")
    off2, dtype2, val2 = find_min_sdk_offset(man2)
    assert dtype2 == 0x10 and val2 == args.min_sdk, (dtype2, val2)
    print("verification: ZIP OK, v2 signature OK, content digest OK, minSdkVersion=%d" % val2)
    print("md5:    %s" % hashlib.md5(final).hexdigest())
    print("sha1:   %s" % hashlib.sha1(final).hexdigest())
    print("sha256: %s" % hashlib.sha256(final).hexdigest())
    print("size:   %d" % len(final))


if __name__ == "__main__":
    main()
