# Stopify 0.9.7

## What's new

- **Linux port & packaging:**
  - Native Linux build with Wayland and X11 support, MPRIS media controls, system tray, and `xdg-desktop-portal` file/folder picker fallback for GNOME and other desktops without `zenity`/`kdialog`.
  - One-line Linux installer (`install.sh`) with automatic FUSE fallback and desktop launcher integration.
- **GPU & Liquid Glass optimizations:**
  - Optimized the **Maximum** Liquid Glass shader: eliminated dead `lod < 1` bicubic fetches, switched blurred half-resolution glass interiors to single-tap hardware trilinear filtering (8x fewer fetches), cut rainbow rim supersampling fetches by up to 12x, and tightened automatic quality step-down budget to `10 ms`.
- **Overhauled crash reports & live debug logs:**
  - Continuous rotating live session logs (`logs/session.log` and `logs/session-prev.log`) and `wgpu` uncaptured error/device-lost logging.
  - Added a **Performance Profile** section to `debug.log`.
- **Track Radio seed retention:**
  - Preserves an owned snapshot of the selected track when starting **Go to track radio** from Home cards, queues, or playlists.

## Downloads

| File | Use it to |
| --- | --- |
| `Stopify-x86_64.AppImage` | Run Stopify on Linux (x86_64) without installing |
| `SHA256SUMS.txt` | Verify the SHA-256 hash of your download |

Or install directly with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/ahmedashraf22100/Stopify/main/install.sh | sh
```
