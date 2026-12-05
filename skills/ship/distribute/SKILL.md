---
name: distribute
description: Package and ship a Rust + GTK 4 + Libadwaita app for Linux users with tools/publish.sh: stripped LTO release binary, portable .tar.gz with SHA-256, Arch / Omarchy PKGBUILD, Flatpak manifest, and AppImage guidance. Use when preparing a release, packaging for Arch/AUR/Omarchy, or building a Flatpak.
argument-hint: "[version]"
---

# Distribute on Linux

`./build.sh` installs a local per-user copy into `~/.local/bin/<slug>`. When sharing with other machines or distros, start from `./tools/publish.sh`, which builds a stripped LTO release binary and runs `./tools/selftest.sh` against that exact binary before packaging.

## 1. Build Portable Tarball, PKGBUILD, and Flatpak Manifest

```bash
./tools/publish.sh
```

Produces under `dist/`:
- `<slug>-<version>-linux-<arch>.tar.gz` + printed SHA-256 checksum (contains `bin/<slug>`, `share/applications/<app-id>.desktop`, and `share/icons/hicolor/scalable/apps/<app-id>.svg`).
- `dist/PKGBUILD` ready for **Arch Linux / AUR / Omarchy** (`makepkg -si`).
- `dist/<app-id>.json` ready for **Flatpak / Flathub** (`flatpak-builder --user --install --force-clean build-dir dist/<app-id>.json`).

## 2. Pick the Right Distribution Channel

| Target Audience | Format | Notes |
| --- | --- | --- |
| Omarchy & Arch Linux users | `PKGBUILD` (`pacman` / AUR / `omarchy-pkgs`) | Native system `gtk4` + `libadwaita`, tiny ~2–4 MB binary, instant launcher integration |
| Cross-distro (Fedora, Ubuntu, Mint, SteamOS) | **Flatpak** (`org.gnome.Platform` runtime) | Sandboxed; add `--filesystem=...` or portal permissions in `finish-args` only as needed |
| Zero-install single file | **AppImage** or portable `.tar.gz` | Bundle only when targeting distros older than GTK 4.16 |
| GitHub Releases | `.tar.gz` + `SHA256SUMS` + release notes | Tag `v<version>` matching `Cargo.toml` |

## 3. Release Checklist

1. Bump `version` in workspace `Cargo.toml`.
2. Run `cargo test --workspace`, `./tools/publish.sh`, `./tools/snap.sh`, `./tools/grid-lint.sh`, and `./tools/check-layout.sh`.
3. Capture a clean hero screenshot for `README.md` from `/tmp/<slug>-shots-*/all-light.png` (using synthetic seed data — never personal user data).

## Done when

`./tools/publish.sh` prints the tarball path, SHA-256, `dist/PKGBUILD`, and `dist/<app-id>.json`, and the packaged release binary passes `--selftest`.
