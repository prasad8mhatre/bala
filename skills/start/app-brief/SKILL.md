---
name: app-brief
description: Turn an app idea, a clone screen index, or a BALA spec into a one-page docs/BRIEF.md before writing stories or code. Use when starting a new Linux app, scoping version one, or importing a spec from specs/.
---

# App brief

Write a single-page `docs/BRIEF.md` so every skill agrees on the app's name,
jobs, data, Wayland/portal hooks, and scope before a line of Rust is written.

## Steps

1. **Pick the name**: one `UpperCamelCase` word (`QuickNotes`, `ClipVault`,
   `SnapGrid`). Create `<parent>/<AppName>/docs/` now.
   - Check: the name matches `^[A-Z][A-Za-z0-9]*$` and `<parent>/<AppName>/docs/` exists.

2. **If importing a file from `specs/`**: copy its `## Brief` block straight
   into `docs/BRIEF.md` and its `## Stories` block into `docs/STORIES.md`. Skip
   the interview and move straight to `new-linux-app`.
   - Check: both `docs/BRIEF.md` and `docs/STORIES.md` exist and are non-empty.

3. **Otherwise, interview briefly (at most 3 questions)** only if the user's
   request leaves core jobs, window shape, or scope unclear. Prefer sensible
   local-first defaults: local SQLite in `~/.local/share/<slug>/`, offline
   operation, zero accounts.

4. **Write `docs/BRIEF.md`** under 80 lines with these exact sections:
   - `# <AppName>` + one-sentence summary of who it is for and what it does.
   - `## Replaces`: existing Linux/macOS/web tools it replaces.
   - `## Main jobs`: 2 to 5 numbered jobs for version one.
   - `## Data`: core structs and where they live (SQLite tables in `<slug>-core`, or `settings.json` in `XDG_CONFIG_HOME`).
   - `## Shape`: navigation window, single-page utility, layer-shell quick panel, or StatusNotifierItem tray app.
   - `## System hooks`: XDG Desktop Portals, `gtk4-layer-shell`, Hyprland IPC, clipboard, PipeWire, or none.
   - `## Look`: native Libadwaita + live Omarchy `colors.toml` theme support, plus any brand accent.
   - `## Not in version one`: 3+ explicit non-goals so scope stays tight.

   - Check: `docs/BRIEF.md` has every section above and fits under 80 lines.

## Done when

`docs/BRIEF.md` is saved in `<parent>/<AppName>/docs/BRIEF.md`, approved or
shown to the user, and you are ready to call `user-stories` (or `new-linux-app`
when `docs/STORIES.md` was copied from a spec).
