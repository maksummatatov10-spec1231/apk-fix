#!/usr/bin/env python3
"""Fast ZIP-level APK rebuild: swap dexes + manifest, add extra dex, strip old sig."""
import argparse
import os
import zipfile

SIG_SUFFIX = ('.SF', '.RSA', '.DSA', '.EC')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--base', required=True)
    ap.add_argument('--manifest', required=True)
    ap.add_argument('--replace-dex', action='append', default=[])
    ap.add_argument('--add-dex', action='append', default=[])
    ap.add_argument('--out', required=True)
    a = ap.parse_args()

    rep = {}
    for spec in a.replace_dex:
        name, path = spec.split(':', 1)
        rep[name] = open(path, 'rb').read()
    add = {}
    for spec in a.add_dex:
        name, path = spec.split(':', 1)
        add[name] = open(path, 'rb').read()
    manifest = open(a.manifest, 'rb').read()

    # equal-length telemetry endpoint neutralization in all dexes
    subs = [
        (b'browser-intake-us5-datadoghq.com', b'0' * len('browser-intake-us5-datadoghq.com')),
        (b'o0.ingest.sentry.io', b'0' * len('o0.ingest.sentry.io')),
        (b'docs.sentry.io', b'0' * len('docs.sentry.io')),
    ]
    def neutralize(data):
        for x, y in subs:
            data = data.replace(x, y)
        return data

    zin = zipfile.ZipFile(a.base, 'r')
    zout = zipfile.ZipFile(a.out, 'w')
    dropped = 0
    for item in zin.infolist():
        if item.filename.startswith('META-INF/') and item.filename.upper().endswith(SIG_SUFFIX):
            dropped += 1
            continue
        if item.filename == 'AndroidManifest.xml':
            data = manifest
        elif item.filename in rep:
            data = neutralize(rep[item.filename])
        elif item.filename.endswith('.dex'):
            data = neutralize(zin.read(item.filename))
        else:
            data = zin.read(item.filename)
        zi = zipfile.ZipInfo(item.filename, date_time=item.date_time)
        zi.compress_type = item.compress_type
        zi.external_attr = item.external_attr
        zi.create_system = item.create_system
        zout.writestr(zi, data)
    for name, data in add.items():
        zout.writestr(name, neutralize(data), compress_type=zipfile.ZIP_STORED)
    zout.close()
    zin.close()
    print('fast rebuild:', a.out, os.path.getsize(a.out), 'bytes, replaced', list(rep), 'added', list(add), 'dropped sig', dropped)


if __name__ == '__main__':
    main()
