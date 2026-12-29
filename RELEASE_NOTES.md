# Stopify 0.9.8

## What's new

- **Portable Linux AppImage:**
  - Built on Ubuntu 22.04 (`glibc 2.35`) for broad compatibility across Ubuntu 22.04/24.04, Debian 12+, Linux Mint, Pop!_OS, Fedora, and Arch Linux.
  - Uses the modern static FUSE3 AppImage runtime so it runs directly without requiring `libfuse2`.
  - Excludes host `libasound.so.2` so ALSA/PipeWire/PulseAudio plugins work properly across all distros.
  - Includes `SHA256SUMS.txt` for integrity verification and in-app auto-updates.
- **Linux fixes:**
  - Fixed in-app auto-updater to point to this repository and support `Stopify-x86_64.AppImage`.
  - Fixed legacy Mystify user-data migration (`user_data.rs`).
  - Improved `install.sh` compatibility on Debian systems.

## Downloads

| File | Use it to |
| --- | --- |
| `Stopify-x86_64.AppImage` | Run Stopify on Linux (x86_64) without installing |
| `SHA256SUMS.txt` | Verify the SHA-256 hash of your download |

Or install directly with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/ahmedashraf22100/Stopify/main/install.sh | sh
```
