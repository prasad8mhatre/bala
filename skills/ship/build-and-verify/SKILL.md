---
name: build-and-verify
description: Build and install a Rust + GTK 4 + Libadwaita app from the CLI, capture window snapshots in light, dark, and Omarchy themes, run 4 px grid checks, and visually inspect every PNG before calling a UI change done. Use after every UI code edit, when a build fails, or when asked to screenshot or verify the app.
---

# Build and verify

Never declare a UI change done from compiling code alone. A change is done only when all four gates pass:

1. `./build.sh --dev` finishes with zero errors and zero warnings (`-D warnings`).
2. `./tools/selftest.sh` prints `SELFTEST PASS`.
3. `./tools/snap.sh` captures light and dark PNGs, and `./tools/grid-lint.sh` + `./tools/check-layout.sh` both print `PASS`.
4. You opened every touched page's light and dark PNGs (plus `--accent omarchy` on Omarchy systems) and verified the visual layout.

## Workflow

```bash
./build.sh --dev
./tools/selftest.sh
./tools/snap.sh
./tools/grid-lint.sh
./tools/check-layout.sh
```

On an Omarchy machine, also check live desktop palette harmony:
```bash
./tools/snap.sh --accent omarchy
```

## Visual Inspection Checklist (Open PNGs with `read_file`)

Check every rendered PNG for:
1. **Calm launch**: no unrequested text caret inside search/filter inputs, no unnecessary scrollbars when content fits.
2. **Readable contrast in both modes**: badges, secondary subtitles, and buttons on accent fills are legible in both `*-light.png` and `*-dark.png`.
3. **No clipped labels or squeezed columns**: detail panes expand (`hexpand = true`) and long row titles ellipsize cleanly with tooltips.
4. **HeaderBar coherence**: the content HeaderBar displays the active page title (`All items`, `Starred`, `Settings`), and every action button shows its icon/label cleanly.

If spacing or alignment fails, run `./tools/snap.sh --grid` and call `layout-grid`.

## Done when

Build, `--selftest`, `grid-lint.sh`, and `check-layout.sh` all exit `0`, and you have visually inspected the light and dark PNGs for every modified screen.
