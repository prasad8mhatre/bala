# Screen color picker

Sample any pixel on your Wayland screen via the XDG Screenshot Portal, convert between HEX, RGB, HSL, OKLCH, and GTK CSS, check WCAG contrast, and keep a palette history.

## Brief

```markdown
# PrismPick

A native Wayland color picker and contrast checker that stores sampled colors in SQLite and formats them for CSS, Rust, QML, and Tailwind.

## Replaces
X11-only pickers that fail on Wayland, and losing sampled colors the moment you copy something else.

## Main jobs
1. Pick any screen pixel via `org.freedesktop.portal.Screenshot.PickColor` (or `hyprpicker` when desired) and save to history.
2. Convert accurately between `#RRGGBB`, `rgb()`, `hsl()`, `oklch()`, and WCAG AA/AAA contrast ratios against light and dark backgrounds.
3. Pin favorite swatches into named palettes.

## Data
- `Swatch` (`id`, `r`, `g`, `b`, `label`, `is_starred`, `created_at`) in SQLite.

## Shape
Compact `AdwNavigationSplitView` (`Recent`, `Pinned`, `Settings`).

## System hooks
`ashpd::desktop::screenshot::ColorRequest` (`org.freedesktop.portal.Screenshot`), `gdk::Clipboard`.

## Look
Large crisp swatch header card, tabular monospace format rows with one-click copy buttons, live Omarchy theme support.

## Not in version one
- Full image color-wheel editor
```

## How it works

- Pure color math (`sRGB <-> Linear RGB <-> OKLab <-> OKLCH` and WCAG 2.1 relative luminance contrast) lives in `prism-pick-core` with 20+ reference test vectors.

## Stories

```markdown
## M1 Core loop

### S-001 Color space conversions (HEX, RGB, HSL, OKLCH) and WCAG contrast
Acceptance:
- [unit] `ColorValue::from_hex("#3584e4")` matches reference RGB, HSL, OKLCH, and WCAG contrast against `#ffffff` and `#181825`.
Status: todo

### S-002 Portal eyedropper button, swatch list, and one-click format copy
Acceptance:
- [self] Adding a swatch updates all format rows and contrast badges; every action has a shortcut.
- [snap] Light and dark snapshots pass 4 px grid checks.
Status: todo
```

## Gotchas

- `PickColor` requires an active Wayland user session; in `--selftest`, inject a synthetic `ColorValue` so headless runs never wait on an interactive portal click.

## Done when

Color math, WCAG badges, portal sampling, and swatch persistence all pass BALA verification.
