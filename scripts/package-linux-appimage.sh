#!/usr/bin/env bash
# Packages target/release/Stopify as a portable x86_64 AppImage.
# Build on Ubuntu 22.04 (glibc 2.35) for broad Linux compatibility.
# Uses the modern AppImage/appimagetool (static FUSE3 runtime) and intentionally
# excludes libasound.so.2 so host ALSA/PipeWire plugins work across distros.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$ROOT/target/release/Stopify"
OUT_DIR="$ROOT/dist/linux"
APPDIR="$OUT_DIR/Stopify.AppDir"
APPIMAGE="$OUT_DIR/Stopify-x86_64.AppImage"

if [ ! -x "$BIN" ]; then
    echo "Release binary not found at $BIN. Run: cargo build --locked --release -p stopify" >&2
    exit 1
fi

rm -rf "$APPDIR"
mkdir -p "$APPDIR/usr/bin" "$APPDIR/usr/lib" "$APPDIR/usr/share/icons/hicolor/256x256/apps"

cp "$BIN" "$APPDIR/usr/bin/Stopify"
chmod 755 "$APPDIR/usr/bin/Stopify"

# Bundle OpenSSL 3 libraries if linked; do NOT bundle libasound.so.2 because its
# hardcoded ALSA plugin directory differs between Debian/Ubuntu and Arch/Fedora.
for lib in libssl.so.3 libcrypto.so.3; do
    path="$(ldd "$BIN" | awk -v name="$lib" '$1 == name && $3 ~ /^\// { print $3; exit }')"
    if [ -n "$path" ] && [ -f "$path" ]; then
        cp -L "$path" "$APPDIR/usr/lib/$lib"
    fi
done

cp "$ROOT/packaging/linux/stopify.desktop" "$APPDIR/stopify.desktop"
cp "$ROOT/assets/logo-256.png" "$APPDIR/stopify.png"
cp "$ROOT/assets/logo-256.png" "$APPDIR/.DirIcon"
cp "$ROOT/assets/logo-256.png" "$APPDIR/usr/share/icons/hicolor/256x256/apps/stopify.png"

cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
export LD_LIBRARY_PATH="$HERE/usr/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec "$HERE/usr/bin/Stopify" "$@"
EOF
chmod 755 "$APPDIR/AppRun"

APPIMAGETOOL="${APPIMAGETOOL:-}"
if [ -z "$APPIMAGETOOL" ]; then
    if command -v appimagetool >/dev/null 2>&1; then
        APPIMAGETOOL="$(command -v appimagetool)"
    else
        APPIMAGETOOL="$OUT_DIR/appimagetool-x86_64.AppImage"
        if [ ! -x "$APPIMAGETOOL" ]; then
            echo "Downloading modern appimagetool (FUSE3 runtime)..."
            curl -fSL -o "$APPIMAGETOOL" \
                "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
            chmod +x "$APPIMAGETOOL"
        fi
    fi
fi

ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 "$APPIMAGETOOL" "$APPDIR" "$APPIMAGE"
chmod 755 "$APPIMAGE"

rm -rf "$APPDIR" "$OUT_DIR/appimagetool-x86_64.AppImage"

(cd "$OUT_DIR" && sha256sum Stopify-x86_64.AppImage > SHA256SUMS.txt)
echo "Created $APPIMAGE and $OUT_DIR/SHA256SUMS.txt"
