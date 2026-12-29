<div align="center">

<img src="assets/logo-256.png" width="96" alt="Stopify logo">

# Stopify

**A lightweight Spotify client for Linux, built in Rust.**

[![Built with Rust](https://img.shields.io/badge/built%20with-Rust-dea584?style=flat-square)](#build-from-source)
[![MIT license](https://img.shields.io/badge/license-MIT-48c6a9?style=flat-square)](LICENSE)

</div>

<p align="center">
  <img src="docs/images/home.webp" alt="Stopify home page">
</p>

## About

Stopify plays your Spotify library in a native desktop app written in Rust. The interface is drawn directly on the GPU, with no Electron or Chromium running in the background, so it stays light on memory while it plays.

Sign in with your Spotify account to access your playlists, Liked Songs, podcasts, recommendations, and Connect devices. Some features need a Spotify Premium account.

## Features

- Your library, playlists, Liked Songs, and local files in one window
- Synced lyrics
- Equalizer with a live spectrum
- Close button can minimize to the tray and keep playing
- Themes and a compact mini player
- Low memory usage compared to the official client

## Install

One command installs Stopify on any Linux distribution and adds it to your applications menu:

```bash
curl -fsSL https://raw.githubusercontent.com/ahmedashraf22100/Stopify/main/install.sh | sh
```

To remove it later:

```bash
curl -fsSL https://raw.githubusercontent.com/ahmedashraf22100/Stopify/main/install.sh | sh -s -- --uninstall
```

You can also download the AppImage directly from the [latest release](https://github.com/ahmedashraf22100/Stopify/releases/latest).

## Build from source

Requires Rust 1.90+, a C compiler, a working Vulkan driver, and audio/SSL/D-Bus/windowing development headers.

```bash
# Arch Linux
sudo pacman -S base-devel pkgconf alsa-lib libpulse openssl dbus libxkbcommon wayland libx11 libxcb

# Ubuntu / Debian
sudo apt install build-essential pkg-config libasound2-dev libpulse-dev libssl-dev libdbus-1-dev libxkbcommon-dev libwayland-dev libx11-dev libxcb1-dev

# Fedora
sudo dnf install gcc pkgconf-pkg-config alsa-lib-devel pulseaudio-libs-devel openssl-devel dbus-devel libxkbcommon-devel wayland-devel libX11-devel libxcb-devel
```

```bash
git clone https://github.com/ahmedashraf22100/Stopify.git
cd Stopify
cargo run --locked --release -p stopify
```

If Wayland misbehaves on your GPU driver, try launching with `WINIT_UNIX_BACKEND=x11`.

## Credits

Linux port of [Mystify](https://github.com/Angelydapeely56/Mystify) (originally built for Windows by the Rustify / Mystify contributors).

## License

MIT. See [LICENSE](LICENSE).
