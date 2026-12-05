---
name: design-from-app
description: Measure spacing, typography, radii, and palette from reference app screenshots and iterate CSS tokens and GTK 4 layout until snapshots visually match the reference look. Use when the user provides screenshots or names a reference UI aesthetic to match.
---

# Design from app

Translate a reference screenshot's proportions, hierarchy, and palette into clean 4 px grid tokens and GTK 4 CSS without copying proprietary trademarks or breaking accessibility.

## Steps

1. **Measure the reference screenshot** (using Python PIL / ImageMagick in `/tmp` if helpful):
   - Sidebar width, header height, content margins, row height, card radius, and font size ratios.
   - Sample background, surface, hairline border, primary text, muted text, and accent colors in hex.
2. **Snap every measured dimension to the 4 px grid** (`Space` tokens, plus `0`, `1`, `2` for hairlines).
3. **Encode colors as light + dark semantic CSS variables** in `ui/theme.rs` (deriving the complementary light or dark counterpart if only one mode was provided, checking >= 4.5:1 text contrast).
4. **Compare side by side**: run `./tools/snap.sh` and inspect your rendered PNG right next to the reference screenshot, adjusting one token group per pass (layout proportions -> surface contrast -> typography weight) over 2–3 iterations.

## Done when

Light and dark snapshots capture the reference's visual rhythm and hierarchy while passing `./tools/grid-lint.sh` and `./tools/check-layout.sh`.
