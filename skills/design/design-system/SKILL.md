---
name: design-system
description: CSS custom property tokens, system portal and live Omarchy accent integration, Settings appearance controls, and a single design/DESIGN-SYSTEM.md specification for a GTK 4 + Libadwaita app. Use when adding brand or accent colors, unifying styles across pages, or syncing live with Omarchy themes.
---

# Design system

Keep one small set of tokens in `crates/<slug>/src/ui/` and one short reference in `design/DESIGN-SYSTEM.md` so every page stays visually coherent in light mode, dark mode, and live Omarchy palettes.

## Token Files in `src/ui/`

| File | Responsibility |
| --- | --- |
| `space.rs` | 4 px spacing and sizing constants (`XS=4`, `SM=8`, `MD=12`, `LG=16`, `XL=24`, `XXL=36`, `SECTION=48`, `PAGE_MARGIN=36`, `CARD_PADDING=16`) |
| `theme.rs` | `adw::StyleManager` color scheme, `ACCENTS` list, CSS custom properties (`--accent-bg-color`, `--accent-color`, `--accent-fg-color`, `--bala-radius`), and `watch_omarchy_live` |
| `grid.rs` | `mark_area` / `mark_probe` bounds measurement and `APP_GRID=1` Cairo overlay |

## Rules

1. **Zero hard-coded hex colors in `pages/*.rs`**: reference Libadwaita CSS custom properties (`var(--accent-bg-color)`, `var(--card-bg-color)`, `var(--window-bg-color)`) or semantic classes (`.suggested-action`, `.destructive-action`, `.dim-label`, `.accent`, `.bala-card`, `.bala-pill`).
2. **Contrast-checked accent foreground**: compute luminance on custom or Omarchy accents (`contrast_fg_for_hex` in `ui/theme.rs`) so light accents (yellow, cyan, mint) use `#111111` text instead of unreadable white.
3. **Corner concentricity**: nested elements inside a card step their radius down (`inner_radius = max(4, outer_radius - padding)`), and follow `--bala-radius` so sharp `0 px` Hyprland themes get crisp square corners automatically.
4. **Compare accents visually**: run `./tools/snap.sh --accent omarchy` and `./tools/snap.sh --accent teal` and inspect the PNGs in light and dark mode.
5. **Document in `design/DESIGN-SYSTEM.md`** (under 90 lines): list every custom CSS class, spacing token, radius rule, and accent rule.

## Done when

All raw hex colors and ad-hoc CSS strings in pages are replaced by `ui/theme.rs` tokens, `design/DESIGN-SYSTEM.md` is up to date, and snapshots pass in light, dark, and `--accent omarchy`.
