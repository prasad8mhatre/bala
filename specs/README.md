# Specs

Build plans for 12 native Linux desktop utilities you can build today with BALA.
Each spec is one app. Give it to your agent and it builds and verifies the app
end to end.

These are the Linux siblings of BAMA's (macOS) and BAWA's (Windows) specs,
rewritten natively for **Wayland, Hyprland, Omarchy, XDG Desktop Portals,
`gtk4-layer-shell`, PipeWire, and Rust + GTK 4 + Libadwaita**.

## Build one

Link BALA (`./scripts/link-skills.sh`), copy a spec into an empty folder (or
point directly to `specs/<name>.md`), and tell your agent:

```text
Build the app in specs/clipboard-history.md with BALA.
```

The agent copies **Brief** into `docs/BRIEF.md` and **Stories** into
`docs/STORIES.md`, scaffolds the workspace with `new-linux-app`, and works
through the milestone with `improve-loop`.

## The 12 Linux Specs

| Spec | What it does | Replaces |
| --- | --- | --- |
| [window-snapper.md](window-snapper.md) | Snap, widen, center, or move Hyprland/Wayland windows across monitors with shortcuts | Manual resize, rigid tiling splits for floating windows |
| [window-switcher.md](window-switcher.md) | Layer-shell overlay to filter and jump to any open window across workspaces | Basic Alt+Tab, workspace hunting |
| [launcher.md](launcher.md) | Fast `gtk4-layer-shell` app, file, calculator, and command launcher | Rofi, Wofi, Albert, Raycast |
| [clipboard-history.md](clipboard-history.md) | Searchable local SQLite clipboard vault with sensitive-MIME filtering and quick paste | `cliphist`, CopyQ, GPaste |
| [text-snippets.md](text-snippets.md) | Manage reusable text templates and expand triggers into any Wayland window | Espanso, AutoKey |
| [color-picker.md](color-picker.md) | Sample any pixel via XDG Screenshot Portal / `hyprpicker` and copy HEX, RGB, OKLCH, or GTK CSS | `gcolor3`, Eyedropper |
| [screenshots.md](screenshots.md) | Capture region, window, or output and annotate arrows, blur, and callouts | Flameshot, Swappy, Gradia |
| [screen-recorder.md](screen-recorder.md) | PipeWire + XDG ScreenCast MP4/WebM recorder with mic toggle and layer-shell pill | Kooha, OBS for quick clips |
| [bar-stats.md](bar-stats.md) | Live `/proc` CPU, memory, network, disk, and battery tray/bar monitor | `btop` for quick glances, System Monitor |
| [toolbox.md](toolbox.md) | Idle inhibit (caffeine), PipeWire audio sink switcher, night-light & dotfiles toggles | Caffeine-ng, `pavucontrol` tabs |
| [creator-tools.md](creator-tools.md) | Layer-shell keystroke HUD, teleprompter strip, and recording chapter markers | Screenkey, Browser teleprompters |
| [dev-toolkit.md](dev-toolkit.md) | Recent Git repos opener, offline JSON/JWT/Base64/Regex workbench, and `/proc/net` port killer | DevToys, `ss -tlpn` + `kill` |

## What Every Spec Contains

1. **Brief**: ready-to-copy `docs/BRIEF.md`.
2. **How it works**: exact Linux crates, Wayland protocols, XDG Portals, or `/proc` / Hyprland sockets.
3. **Stories**: `docs/STORIES.md` in milestones with `[unit]`, `[self]`, `[snap]`, and `[manual]` checks.
4. **Gotchas**: real Wayland, GTK 4, and compositor pitfalls to avoid on the first pass.
5. **Done when**: the completion gate for the app.
