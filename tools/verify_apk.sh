#!/bin/sh
# Static installability checks for an APK using the official Android tools.
#   verify_apk.sh APK [build-tools-dir]
# Downloads build-tools (aapt2, zipalign, apksigner) if no directory is given.
set -e
APK="$1"
BT="$2"

if [ -z "$BT" ] || [ ! -x "$BT/aapt2" ]; then
  TMP="$(mktemp -d)"
  got=""
  for v in r34 r35 r33 r31 r30; do
    echo "== build-tools ${v}"
    if curl -fSL --connect-timeout 20 \
        "https://dl.google.com/android/repository/build-tools_${v}-linux.zip" \
        -o "$TMP/bt.zip"; then
      got="$v"; break
    fi
  done
  [ -n "$got" ] || { echo "BUILD_TOOLS_DOWNLOAD_FAILED"; exit 1; }
  echo "downloaded build-tools ${got}"
  unzip -q "$TMP/bt.zip" -d "$TMP"
  BT="$(ls -d "$TMP"/android-* | head -n1)"
fi

echo "build-tools: $BT"
echo "--- aapt2 dump badging ---"
"$BT/aapt2" dump badging "$APK" | head -25
echo "--- zipalign -c -p 4 ---"
"$BT/zipalign" -c -p 4 "$APK"
echo "zipalign OK"
echo "--- apksigner verify ---"
"$BT/apksigner" verify --verbose --print-certs "$APK"
echo "apksigner OK"
echo "--- summary ---"
"$BT/aapt2" dump badging "$APK" | grep -E "^package|sdkVersion|targetSdkVersion|native-code"
