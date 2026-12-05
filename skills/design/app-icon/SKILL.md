---
name: app-icon
description: Author a crisp SVG app icon (icon/AppIcon.svg) plus pixel-aligned small overrides (icon/AppIcon-16.svg, -24.svg), render FreeDesktop hicolor sizes with tools/make-icon.sh --review, and inspect the light and dark review sheet. Use when designing or updating an app's launcher, dock, or bar icon.
---

# App icon

Your app icon is pure hand-crafted SVG in `icon/AppIcon.svg` (`viewBox="0 0 256 256"`), rendered by `./tools/make-icon.sh` into `~/.local/share/icons/hicolor/` (`16x16` through `256x256` plus `scalable`) so Omarchy's `Super + Space` launcher, Waybar, GNOME Overview, and KDE taskbar all show it sharply.

## Rules

1. **One bold silhouette, zero text**: pick one recognizable metaphor (a clipboard card, a prism, a terminal spark). Never put words or letters inside the icon.
2. **GNOME / FreeDesktop perspective & grid**: keep outer padding (`16`–`20` px margin on a `256` canvas) with a subtle 2-stop gradient and a 4–8 px bottom rim shadow so the tile has tactile depth on both light (`#f3f4f6`) and dark (`#181825`) surfaces.
3. **Hand-tuned small sizes (`icon/AppIcon-16.svg` and `-24.svg`)**: 256 px details blur at 16 px in system trays and compact bars. Draw `AppIcon-16.svg` (`viewBox="0 0 16 16"`) with whole-pixel coordinates and 1.5–2 px strokes.
4. **Always inspect the review sheet**:
   ```bash
   ./tools/make-icon.sh --review
   ```
   Open `/tmp/<slug>-icon-review.png` with `read_file` to inspect the 256 px, 64 px, and 4x nearest-neighbor enlarged 24 px and 16 px renders on both light and dark backgrounds.

## Done when

`icon/AppIcon.svg` and `icon/AppIcon-16.svg` render cleanly via `./tools/make-icon.sh --review`, `/tmp/<slug>-icon-review.png` has been visually verified on light and dark rows, and `./build.sh --dev` updates the `.desktop` launcher icon.
