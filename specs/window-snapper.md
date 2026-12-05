# Window snapper

Snap, widen, center, or move floating and tiled Wayland windows across monitors with shortcuts or CLI triggers. Ported from BAMA/BAWA's `window-snapper` for Hyprland and Omarchy.

## Brief

```markdown
# SnapGrid

A lightweight Linux utility and Settings app that snaps the active window to exact halves, wide two-thirds, centered float, or the next monitor on Hyprland / Wayland.

## Replaces
Manual mouse resizing of floating windows and multi-step `hyprctl` scripts.

## Main jobs
1. Snap the active window (floating it cleanly if needed) to left half, right half, wide left/right, centered 70%, or full work area.
2. Move the active window proportionally to the next or previous monitor.
3. Configure wide fraction (2/3, 3/4, 5/6), outer/inner pixel gaps, and shortcut triggers in Settings.

## Data
- `SnapConfig`: wide fraction, gap_px, per-action shortcut labels (`settings.json` in `~/.config/snap-grid/`).
- `RestoreTable`: window address -> original `(x, y, width, height)` in SQLite/memory.

## Shape
Settings window (`AdwApplicationWindow`) + fast CLI subcommand (`snap-grid apply <action>`) invoked by `org.freedesktop.portal.GlobalShortcuts` or `~/.config/hypr/bindings.conf`.

## System hooks
Hyprland UNIX IPC socket (`$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket.sock`), `org.freedesktop.portal.GlobalShortcuts`.

## Look
Native Libadwaita + live Omarchy `colors.toml` sync; visual monitor preview card on the Settings page.

## Not in version one
- Mouse edge-drag snapping
- Custom polygon layouts
```

## How it works

| Part | Linux / Hyprland API | Limit |
| --- | --- | --- |
| Read monitors & reserved bar insets | Hyprland socket `j/monitors` (`x`, `y`, `width`, `height`, `scale`, `reserved`) | Hyprland native; show clear status on non-Hyprland compositors |
| Read active window | Hyprland socket `j/activewindow` (`address`, `at`, `size`, `floating`) | Skip snapping `SnapGrid` itself when triggered from UI |
| Float & place exact frame | Batch dispatch: `setfloating address:0x...; movewindowpixel exact X Y,address:0x...; resizewindowpixel exact W H,address:0x...` | Respect monitor `reserved` `[left, top, right, bottom]` so Omarchy bar stays clear |

## Stories

```markdown
## M1 Core loop

### S-001 Compute work-area geometry with reserved bar insets and gaps
Acceptance:
- [unit] `SnapMath::target(LeftHalf, work_area, gap=8)` leaves 8 px outer margin and 4 px inner seam so left + right halves have an 8 px gap between them.
- [unit] Odd monitor widths cover 100% of width without a 1 px hole.
Status: todo

### S-002 Snap left, right, wide, center, maximize, and restore via CLI & UI
Acceptance:
- [unit] `RestoreStore` keeps the original pre-snap rect across repeated snaps and clears on restore.
- [self] Triggering `SnapAction` updates preview state and persists `SnapConfig`.
- [snap] Light and dark snapshots show the visual monitor preview and shortcut rows on the 4 px grid.
Status: todo

### S-003 Multi-monitor next/previous display scaling
Acceptance:
- [unit] `SnapMath::move_to_monitor` scales relative coordinates across monitors with different resolutions and scales.
- [self] Settings updates wide fraction and gap live.
Status: todo
```

## Gotchas

- Hyprland `monitors -j` reports physical `width`/`height` alongside `scale` AND `reserved` `[left, top, right, bottom]` in logical pixels: compute logical dimensions (`width as f64 / scale`) before subtracting `reserved`.
- Always skip automated window moves inside `--selftest` unless targeting a mock `WindowBackend` trait so tests never move the user's open terminal.

## Done when

`cargo test`, `./tools/selftest.sh`, `./tools/snap.sh`, and `./tools/check-layout.sh` all pass, and `snap-grid apply left` cleanly snaps a floating test window on Omarchy.
