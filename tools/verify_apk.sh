#!/bin/sh
# Static installability checks for an APK using the official Android tools.
#   verify_apk.sh APK [build-tools-dir]
# Downloads build-tools (aapt2, zipalign, apksigner) into ${BUILD_TOOLS_CACHE}
# (default /tmp/android-build-tools) when no directory is given.
# Exits non-zero if any check fails.
APK="$1"
BT="$2"
fail=0
CACHE="${BUILD_TOOLS_CACHE:-/tmp/android-build-tools}"

if [ -z "$BT" ] || [ ! -x "$BT/aapt2" ]; then
  if [ -x "$CACHE/aapt2" ]; then
    BT="$CACHE"
  else
    TMP="$(mktemp -d)"
    ok=""
    for v in r34 r35 r33 r31 r30; do
      echo "== build-tools ${v}"
      if curl -fSL --connect-timeout 20 \
          "https://dl.google.com/android/repository/build-tools_${v}-linux.zip" \
          -o "$TMP/bt.zip"; then
        ok="$v"; break
      fi
    done
    [ -n "$ok" ] || { echo "BUILD_TOOLS_DOWNLOAD_FAILED"; exit 1; }
    echo "downloaded build-tools ${ok}"
    unzip -q "$TMP/bt.zip" -d "$TMP" || { echo "UNZIP_FAILED"; exit 1; }
    mkdir -p "$CACHE"
    cp -R "$TMP"/android-* "$CACHE"/ 2>/dev/null || mv "$TMP"/android-* "$CACHE"/
    BT="$(find "$CACHE" -maxdepth 1 -mindepth 1 -type d -name 'android*' | head -n1)"
    rm -rf "$TMP"
  fi
fi

echo "build-tools: $BT"
if [ ! -x "$BT/aapt2" ]; then echo "AAPT2_NOT_FOUND"; exit 1; fi

echo "--- aapt2 dump badging ---"
"$BT/aapt2" dump badging "$APK" > /tmp/badging.txt 2>&1 || { echo "AAPT2_BADGING_FAILED"; fail=1; }
head -12 /tmp/badging.txt

echo "--- zipalign -c -p 4 ---"
"$BT/zipalign" -c -p 4 "$APK" && echo "zipalign OK" || { echo "ZIPALIGN_FAILED"; fail=1; }

echo "--- apksigner verify ---"
"$BT/apksigner" verify --verbose --print-certs "$APK" && echo "apksigner OK" || { echo "APKSIGNER_FAILED"; fail=1; }

echo "--- summary ---"
grep -E "^package|sdkVersion|targetSdkVersion|native-code" /tmp/badging.txt || true

exit $fail
