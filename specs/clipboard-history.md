# Clipboard history

Search, pin, inspect, and re-copy anything you copied on Wayland, stored locally in SQLite with automatic password-manager filtering.

## Brief

```markdown
# ClipVault

A local-first native Linux clipboard manager with instant search, pinned snippets, character/word stats, and live Omarchy theme sync.

## Replaces
Plain-text `cliphist` menus, CopyQ clutter, and losing copied snippets across reboots.

## Main jobs
1. Capture copied text/code/URLs from the Wayland clipboard into a deduplicated SQLite store, skipping password-manager secrets.
2. Search, filter (`All`, `Pinned`, `Links & Code`), edit, pin, or copy any entry back to the clipboard with `Enter` or `Ctrl+C`.
3. Configure history cap (e.g., 500 items) and clear unpinned history in one action.

## Data
- `ClipEntry` (`id`, `content`, `kind` [Text, Url, Code, Color], `is_pinned`, `char_count`, `copied_at`) in `clip-vault-core` SQLite WAL database.

## Shape
`AdwNavigationSplitView` window (`All clips`, `Pinned`, `Links & code`, `Settings`) + `--watch` background daemon flag or button.

## System hooks
`gdk::Clipboard` + `wl-paste --watch` / `wl-copy` Wayland integration.

## Look
Native Libadwaita + live Omarchy `colors.toml` sync, monospace preview for code/JSON, color swatch badge when a `#rrggbb` hex string is copied.

## Not in version one
- Cloud sync
- Multi-megabyte video blob storage
```

## How it works

- Deduplication: copying existing text updates its `copied_at` timestamp and floats it to the top rather than creating a duplicate row.
- Password filtering: ignore clipboard offers advertising `x-kde-passwordManagerHint` or empty/whitespace-only strings.
- Kind classification in `clip-vault-core`: classify `https://...` as `Url`, `#RRGGBB` as `Color`, multi-line `{`/`fn `/`SELECT ` as `Code`, and everything else as `Text`.

## Stories

```markdown
## M1 Core loop

### S-001 Deduplicated SQLite clipboard store and content classifier
Acceptance:
- [unit] Re-inserting identical text updates `copied_at` without duplicating rows and enforces `max_unpinned` pruning while preserving pinned items.
- [unit] Classifier distinguishes `Url`, `Color`, `Code`, and `Text`.
Status: todo

### S-002 Browse, filter, pin, copy, and clear unpinned clips
Acceptance:
- [self] Adding, pinning, filtering `Pinned` / `Links & code`, and `clear_unpinned` preserve pinned entries in SQLite.
- [snap] Light, dark, and Omarchy snapshots show kind pills, detail preview, and pass 4 px grid checks.
Status: todo
```

## Gotchas

- Never touch the user's real Wayland clipboard during `--selftest`: abstract clipboard writes behind a small closure/trait or guard with `is_test_store()`.

## Done when

Deduplication, classification, pinning, pruning, and Wayland copy all work cleanly, and `cargo test`, `selftest.sh`, `snap.sh`, and `check-layout.sh` pass.
