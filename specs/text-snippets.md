# Text snippets

Store reusable text templates with `{{date}}` and `{{clipboard}}` placeholders, search them fast, and copy or expand them on Linux.

## Brief

```markdown
# SnipDeck

A fast native Linux snippet and template manager with dynamic placeholders (`{{date}}`, `{{time}}`, `{{clipboard}}`, `{{cursor}}`) and instant search.

## Replaces
Hand-editing YAML files for Espanso when you want a visual editor, preview, and tag browser.

## Main jobs
1. Create, tag, and organize text snippets with trigger keywords (`;sig`, `;addr`, `;pr`).
2. Live-render placeholders (`{{date}}`, `{{isodate}}`, `{{clipboard}}`) in a preview pane and copy expanded text on `Enter`.
3. Import/export snippets as portable JSON via the XDG FileChooser portal.

## Data
- `Snippet` (`id`, `trigger`, `title`, `body`, `folder`, `is_starred`, `use_count`) in SQLite.

## Shape
`AdwNavigationSplitView` (`All snippets`, `Starred`, `Settings`) + quick picker mode (`snip-deck --pick`).

## System hooks
`gtk4::FileDialog` (XDG FileChooser portal), `gdk::Clipboard` / `wl-copy`.

## Look
Native Libadwaita + Omarchy live theme; live rendered preview card below the template editor.

## Not in version one
- Kernel `/dev/uinput` root daemon
```

## How it works

- Pure Rust template renderer in `snip-deck-core` taking `(body, now_iso, clipboard_text)` so every placeholder edge case is table-tested in `cargo test`.
- Trigger uniqueness enforced in `<slug>-core`: duplicate triggers return a structured validation error shown inline.

## Stories

```markdown
## M1 Core loop

### S-001 Template engine and unique-trigger SQLite store
Acceptance:
- [unit] `Template::render` expands `{{date}}`, `{{isodate}}`, `{{clipboard}}`, and leaves unknown braces untouched.
- [unit] Duplicate `;sig` trigger returns a clear conflict error naming the existing snippet.
Status: todo

### S-002 Editor with live expansion preview and one-key copy
Acceptance:
- [self] Editing a snippet body updates the live preview label immediately and increments `use_count` on copy.
- [snap] Light and dark snapshots pass `grid-lint.sh` and `check-layout.sh`.
Status: todo
```

## Gotchas

- Escape `&` / `<` if using Pango markup, or stick to `Label::set_text` with CSS classes.

## Done when

Template rendering, unique triggers, live preview, and JSON export work and pass all BALA checks.
