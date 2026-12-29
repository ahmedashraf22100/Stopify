#!/bin/sh
# Installs Stopify for the current user: downloads the AppImage, puts it in
# ~/.local/bin and adds it to the applications menu. No sudo needed.
# Usage: ./install.sh [--uninstall]
set -eu

APP_URL="https://github.com/ahmedashraf22100/Stopify/releases/latest/download/Stopify-x86_64.AppImage"
ICON_URL="https://raw.githubusercontent.com/ahmedashraf22100/Stopify/main/assets/logo-256.png"
BIN_DIR="$HOME/.local/bin"
BIN="$BIN_DIR/stopify"
APP="$HOME/.local/lib/stopify/Stopify-x86_64.AppImage"
ICON="$HOME/.local/share/icons/hicolor/256x256/apps/stopify.png"
DESKTOP="$HOME/.local/share/applications/stopify.desktop"

if [ "${1:-}" = "--uninstall" ]; then
    pkill -x Stopify 2>/dev/null || true
    rm -f "$BIN" "$ICON" "$DESKTOP"
    rm -rf "$HOME/.local/lib/stopify"
    if command -v update-desktop-database >/dev/null 2>&1; then
        update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
    fi
    echo "Stopify removed."
    exit 0
fi

download() {
    if command -v curl >/dev/null 2>&1; then
        curl -fL --progress-bar -o "$2" "$1"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$2" "$1"
    else
        echo "Need curl or wget to download Stopify." >&2
        exit 1
    fi
}

mkdir -p "$BIN_DIR" "$(dirname "$ICON")" "$(dirname "$DESKTOP")" "$(dirname "$APP")"

echo "Downloading Stopify..."
download "$APP_URL" "$APP.tmp"
chmod +x "$APP.tmp"
mv "$APP.tmp" "$APP"

cat > "$BIN" <<WRAPPER
#!/bin/sh
LDCONFIG="\$(command -v ldconfig 2>/dev/null || echo /sbin/ldconfig)"
if [ -x "\$LDCONFIG" ] && "\$LDCONFIG" -p 2>/dev/null | grep -q "libfuse.so.2"; then
    exec "$APP" "\$@"
else
    exec "$APP" --appimage-extract-and-run "\$@"
fi
WRAPPER
chmod +x "$BIN"

download "$ICON_URL" "$ICON" || echo "Icon download failed; continuing without it." >&2

cat > "$DESKTOP" <<EOF
[Desktop Entry]
Type=Application
Name=Stopify
Comment=Lightweight Spotify client
Exec=$BIN
Icon=stopify
Terminal=false
Categories=AudioVideo;Audio;Music;
StartupWMClass=stopify
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$HOME/.local/share/applications" >/dev/null 2>&1 || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true
fi

echo "Done. Stopify is in your applications menu."
