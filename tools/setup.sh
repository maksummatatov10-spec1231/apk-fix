#!/bin/sh
# Install the local APK modding toolchain into this sandbox.
#   - Temurin JDK (via jdk4py, PyPI)          -> $HOME/.local/jdk
#   - Python analysis libs (androguard, pyaxmlparser, py7zr, cryptography)
#   - apktool 2.4.1 (bundled in tools/apktool_2.4.1.jar)
set -e
PYTHON="${PYTHON:-python3}"

echo "== python packages"
$PYTHON -m pip install --quiet --break-system-packages \
    androguard pyaxmlparser py7zr cryptography jdk4py

echo "== locating the JDK shipped by jdk4py"
JAVA_BIN="$($PYTHON - <<'PY'
import jdk4py, pathlib
print(pathlib.Path(jdk4py.JAVA).resolve())
PY
)"
echo "   java: $JAVA_BIN"
"$JAVA_BIN" -version

mkdir -p "$HOME/.local/bin"
cat > "$HOME/.local/bin/java" <<EOS
#!/bin/sh
exec "$JAVA_BIN" "\$@"
EOS
chmod +x "$HOME/.local/bin/java"

echo
echo "Toolchain ready. Use:"
echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
echo "  tools/apktool d -f -r Game.apk -o out"
echo "  python3 tools/make_mod.py --apktool-out out --work mod_out"
echo "  tools/apktool b mod_out -o mod.apk"
echo "  python3 tools/build_mod.py --input Game.apk --dex mod.apk --output Game-mod.apk --key-dir keys"
