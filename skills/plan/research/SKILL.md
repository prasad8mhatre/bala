---
name: research
description: Run parallel researcher subagents to map existing apps, user workflows, design conventions, and Linux/Wayland/Portal APIs before writing an app brief. Use when the user has a rough idea, asks what to build, or wants a deep dive on a problem space or Wayland capability.
---

# Research

Spawn parallel read-only researcher subagents so you gather facts on existing
tools, user pain points, UX patterns, and Linux desktop APIs in one turn
without cluttering your main context.

## Steps

1. **Create `<parent>/<AppName>/docs/research/`** so every finding lands in git.
2. **Launch up to 4 parallel researcher agents**, one per angle:
   - `competitors.md`: top 3 Linux, macOS, and web apps in the space, what people praise, and what frustrates them on Wayland.
   - `workflows.md`: the 3高频 daily loops a user repeats, shortcut expectations, and speed targets.
   - `linux-apis.md`: exact crates and D-Bus / Wayland protocols needed (`ashpd` portals, `gtk4-layer-shell`, `zbus`, PipeWire, Hyprland IPC sockets, X11 fallback limits).
   - `design-references.md`: GNOME Circle apps, Omarchy built-in apps, and visual patterns that fit the job.
   - Check: every file in `docs/research/` cites concrete crates, D-Bus interfaces, or real apps.

3. **Synthesize a 15-line summary** at `docs/research/SUMMARY.md` naming the
   sharpest v1 wedge, any Wayland sandbox/compositor constraints, and the
   recommended window shape.

## Done when

`docs/research/SUMMARY.md` and its angle files exist, key Wayland/Portal
constraints are surfaced to the user, and you are ready to call `app-brief`.
