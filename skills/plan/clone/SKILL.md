---
name: clone
description: Capture every screen, dialog, and empty state of a target web or Linux desktop app and write a structured screen index in docs/clone/INDEX.md. Use when the user says "clone X", "rebuild X as a native Linux app", or gives a reference app or URL.
---

# Clone

Capture what a reference app actually shows and does before planning stories,
so you rebuild real workflows instead of guessing from memory.

## Steps

1. **Create `<parent>/<AppName>/docs/clone/screens/`**.
2. **Capture every distinct surface**:
   - **Web app**: drive it with Playwright or the browser subagent, saving `<nn>-<slug>.png` for the main view, empty state, creation flow, detail pane, context menu, and settings in both light and dark modes.
   - **Installed Linux app**: launch it in an isolated `$HOME` or test profile, capture its window via `grim -g` (using `hyprctl clients -j` geometry on Hyprland) or XDG Screenshot portal, never capturing unrelated user windows.
   - Check: every primary screen and modal has a numbered PNG in `docs/clone/screens/`.

3. **Write `docs/clone/INDEX.md`**:
   For each screenshot record:
   - Screen ID and PNG link
   - Primary job on this screen
   - Controls, columns, and keyboard shortcuts visible
   - State transitions (what opens this view, what happens on submit/cancel)
   - Linux adaptation notes (e.g., translating macOS menu bar items or Electron custom title bars into `AdwHeaderBar` + `AdwNavigationSplitView` or `gtk4-layer-shell`).

## Done when

`docs/clone/screens/` holds every captured state, `docs/clone/INDEX.md` maps
each screen's controls and flows, and you are ready to call `app-brief` or
`user-stories`.
