# Screenshots & markup

Capture a Wayland region, window, or display and annotate arrows, rectangles, pixelate/blur redactions, and numbered callouts with full undo/redo.

## Brief

```markdown
# MarkShot

A fast Wayland screenshot markup studio: capture via XDG Screenshot Portal or `grim`/`slurp`, draw vector arrows, boxes, redactions, and callouts, and copy or save PNGs cleanly.

## Replaces
Flameshot XWayland scaling quirks and non-editable bitmap smudges.

## Main jobs
1. Capture screen/region via `org.freedesktop.portal.Screenshot` (or open an image path passed on argv).
2. Draw vector annotations (arrow, rounded box, numbered badge, pixelate redaction) on a Cairo `DrawingArea` with `Ctrl+Z` / `Ctrl+Shift+Z` undo/redo.
3. Copy flattened PNG to Wayland clipboard (`Ctrl+C`) or save atomically via FileChooser portal (`Ctrl+S`).

## Data
- `Annotation` vector list in `mark-shot-core` (non-destructive until export).

## Shape
Single `AdwToolbarView` canvas window with tool toggle strip and color chips.

## System hooks
`org.freedesktop.portal.Screenshot`, `org.freedesktop.portal.FileChooser`, `gdk::Clipboard`.

## Look
Clean studio canvas following Libadwaita and Omarchy live theme.

## Not in version one
- Cloud upload links
- OCR (covered by `tesseract` workflows)
```

## How it works

- Keep one Cairo rendering function shared between the interactive `DrawingArea` and the final PNG exporter so exported images match on-screen rendering pixel for pixel.

## Stories

```markdown
## M1 Core loop

### S-001 Vector annotation model with undo/redo stack and pixelation math
Acceptance:
- [unit] Undo/redo restores exact annotation list; pixelate block-averages target region cleanly.
Status: todo

### S-002 Canvas tool bar, Cairo rendering, and PNG export
Acceptance:
- [self] Tool shortcuts (`A` arrow, `R` box, `B` pixelate, `Ctrl+Z` undo) switch active tool when no text entry is focused.
- [snap] Light and dark canvas snapshots pass 4 px grid checks.
Status: todo
```

## Gotchas

- Never modify the original input image file in place: export to a new file or atomic temp rename.

## Done when

Vector tools, undo/redo, and PNG export pass all BALA tests and visual checks.
