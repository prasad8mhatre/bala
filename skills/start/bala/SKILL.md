---
name: bala
description: Build any Linux app. Start here to pick the next skill for a native Linux app with Rust, GTK 4, Libadwaita, and SQLite.
disable-model-invocation: true
---

# Build any Linux app

Find where the user is on the pipeline below, then activate the skill for that
step. One skill per step.

```text
idea -> research -> clone (optional) -> app-brief -> user-stories -> new-linux-app
     -> linux-design + design-system + app-icon -> improve-loop (ux, code, design, verify, commit) -> repeat
     -> distribute
```

Pick the app's `UpperCamelCase` name first (`app-brief`, step 1) and create
`<parent>/<AppName>/docs/` before research, so every skill writes into the same
folder. Design comes right after the scaffold: tokens from the first page, and
the real icon in every snapshot.

## Plan

| The user has | Skill |
| --- | --- |
| A vague idea, or asks "what should I build" | `research`, then `app-brief` |
| An app or web tool they want to replace or rebuild | `clone` |
| A brief or a screen index, no backlog | `user-stories` |
| A spec from BALA's `specs/` folder | `app-brief` (copies Brief + Stories) |
| Several specs to build as one multi-tool app (a suite) | `new-linux-app`, then its `suite.md` |

## Build

| The user wants to | Skill |
| --- | --- |
| Start a new Rust + GTK 4 + Libadwaita project | `new-linux-app` |
| Write or debug Rust, GTK 4, Libadwaita, or SQLite code | `rust-gtk4` |
| Hook into Wayland, Hyprland, Omarchy, XDG Portals, layer-shell, tray, clipboard, capture | `os-integrations` |
| Make it fast: cold start, main-loop stalls, list virtualization, GSK GPU, flamegraphs | `performance` |
| Let Claude Code, Codex, Antigravity, or scripts drive the app via CLI or MCP | `agent-cli` |
| Refactor, clean up, or split logic into `<slug>-core` as the app grows | `improve-architecture` |

## Design

| The user wants to | Skill |
| --- | --- |
| Decide how a feature works and what it says: names, flow, popovers/dialogs, AT-SPI accessibility | `ux-design` |
| Make it look and feel native on Linux (GNOME HIG, Libadwaita, and Omarchy live theme) | `linux-design` |
| System or Omarchy accent color, user accent picker in Settings, CSS custom property tokens | `design-system` |
| Custom widgets and feel beyond stock Adwaita: 3-tier tokens, symbolic icons, custom chrome | `design-kit` |
| Match the look of a specific app from screenshots | `design-from-app` |
| Fix spacing and alignment, or check the layout on the 4 px grid | `layout-grid` |
| A crisp FreeDesktop SVG app icon with 16/24 px pixel-aligned overrides | `app-icon` |

## Ship

| The user wants to | Skill |
| --- | --- |
| Build, install, and inspect light/dark/Omarchy snapshots of every page | `build-and-verify` |
| Unit tests, an in-app `--selftest`, AT-SPI checks, or a live debug bridge | `test-linux-app` |
| Work through the backlog autonomously one story per commit | `improve-loop` |
| Ship a release: stripped tarball, Arch / Omarchy `PKGBUILD`, Flatpak, or AppImage | `distribute` |

## Done when

You named the current step, read and executed its skill, and told the user
which skill comes next.
