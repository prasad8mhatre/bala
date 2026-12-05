---
name: layout-grid
description: Enforce a strict 4 px layout grid in Rust + GTK 4 apps using three automated checks: static code lint (tools/grid-lint.sh), runtime widget bounds verification (tools/check-layout.sh), and a visual 8 px + probe Cairo overlay (APP_GRID=1). Use after any layout change or when spacing, margins, or edges look uneven.
---

# Layout grid (4 px)

Guessed margins like `10` or `15` make an app look subtly crooked. Every BALA app lays out on a strict **4 px logical grid** verified by three automated checks.

## Rules

1. **Use `Space` tokens** (`Space::XS` 4, `SM` 8, `MD` 12, `LG` 16, `XL` 24, `XXL` 36, `SECTION` 48, `PAGE_MARGIN` 36, `CARD_PADDING` 16). Raw numbers may only be `0`, `1`, `2`, or multiples of `4`.
2. **Let GTK containers align children**: use `gtk4::Box::new(orientation, Space::LG)` or `gtk4::Grid` with `row_spacing` / `column_spacing` instead of per-child margins.
3. **One leading X edge per column**: page titles, filter rows, and workspace cards inside an area start on the exact same `x` (`Space::PAGE_MARGIN` = 36 px inset).

## Three Automated Checks

1. **Static Lint (`./tools/grid-lint.sh`)**:
   Scans `crates/` for off-grid numbers in margin, spacing, and size calls. Deliberate 1-off exceptions require `// grid: ok <reason>` on the same line.
2. **Runtime Bounds Probe (`./tools/check-layout.sh`)**:
   Mark custom containers with `grid::mark_area(&root, "page", Space::PAGE_MARGIN)` and stacked sections with `grid::mark_probe(&row, "header", "page", "lead")`. `snap.sh` writes `<page>-<mode>-layout.json` from `Widget::compute_bounds` and `check-layout.sh` verifies:
   - Whole physical pixel coordinates
   - Multiple-of-4 X offset from area start
   - Inside horizontal area insets
   - Identical leading X across probes sharing `(area, edge)`
   - Multiple-of-4 vertical gap between stacked probes
   - Zero overlapping probes
3. **Visual Cairo Overlay (`./tools/snap.sh --grid`)**:
   Draws an 8 px pink grid, blue area bounds with dashed insets, and deep-pink probe boxes directly onto the snapshot PNGs so any visual misalignment jumps out immediately.

## Done when

`./tools/grid-lint.sh` prints `PASS grid-lint` and `./tools/check-layout.sh` prints `PASS` on every snapshot layout file.
