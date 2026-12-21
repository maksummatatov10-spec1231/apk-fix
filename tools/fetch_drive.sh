#!/bin/sh
# Download a public Google Drive file without a Drive API token.
#   fetch_drive.sh FILE_ID OUTPUT [MD5]
# Tries the direct usercontent endpoint first, then the uc endpoint.
set -e
ID="$1"
OUT="$2"
MD5="$3"
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36"

for url in \
  "https://drive.usercontent.google.com/download?id=${ID}&export=download&confirm=t" \
  "https://drive.google.com/uc?export=download&id=${ID}&confirm=t" \
  "https://drive.google.com/uc?export=download&id=${ID}" \
  "https://drive.usercontent.google.com/download?id=${ID}&export=download" ; do
  echo "== trying: ${url}"
  rm -f "$OUT"
  if curl -fSL --retry 3 --retry-delay 3 --connect-timeout 30 \
       -A "$UA" -c /tmp/gcookies.txt -b /tmp/gcookies.txt \
       "$url" -o "$OUT" 2>&1 | tail -n 2; then
    sz=$(stat -c%s "$OUT" 2>/dev/null || echo 0)
    magic=$(head -c 4 "$OUT" 2>/dev/null | od -A n -t x1 | tr -d ' \n')
    echo "   size=${sz} magic=${magic}"
    if [ "$magic" = "504b0304" ] && [ "$sz" -gt 1000000 ]; then
      if [ -n "$MD5" ]; then
        echo "${MD5}  ${OUT}" | md5sum -c -
      fi
      echo "OK ${OUT} ${sz} bytes"
      exit 0
    fi
  fi
done
echo "DOWNLOAD_FAILED"
exit 1
