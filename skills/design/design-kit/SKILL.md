---
name: design-kit
description: Build a bespoke widget and CSS design kit beyond stock Adwaita with three token layers (primitive, semantic, component), custom typography, symbolic SVGs, interactive states, custom header chrome, and an in-app parts gallery page. Use when the user wants a distinctive visual identity (like Linear, Raycast, or Zed) instead of default GNOME styling.
---

# Design kit

When an app calls for its own bespoke craft instead of stock Libadwaita look, build a structured CSS + widget kit on top of GTK 4's accessible primitives so keyboard navigation and Orca support stay intact.

## Steps

1. **Three CSS custom property layers** in `crates/<slug>/src/ui/kit.css`:
   - **Primitives**: raw ramp scales (`--gray-50`..`--gray-950`, `--brand-400`..`--brand-600`).
   - **Semantics**: light and dark mappings (`--surface-canvas`, `--surface-elevated`, `--border-hairline`, `--text-primary`, `--text-muted`).
   - **Components**: `.kit-btn`, `.kit-row`, `.kit-badge`, `.kit-kbd` covering `:hover`, `:active`, `:focus-visible`, `:disabled`, and `:checked`.
2. **Keep real GTK 4 widgets underneath**: style `gtk4::Button`, `gtk4::Entry`, and `gtk4::ListBoxRow` via CSS classes — never replace interactive controls with raw `DrawingArea`s that lose keyboard focus and AT-SPI roles.
3. **Add a `"gallery"` snapshot page** (enabled when `APP_SNAPSHOT_PAGES` includes `gallery` or in dev mode) rendering every kit component in every state side by side.
4. **Snapshot & verify**: run `./tools/snap.sh --pages gallery` and check contrast and focus rings in both light and dark modes.

## Done when

`kit.css` defines all three token layers, every custom widget styles real GTK 4 primitives across all states, and the gallery snapshot looks sharp in light and dark modes.
