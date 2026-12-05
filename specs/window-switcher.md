# Window switcher

Jump to any open window across workspaces from a keyboard-driven `gtk4-layer-shell` overlay with fuzzy search.

## Brief

```markdown
# SwitchDeck

A keyboard-first Wayland window switcher that fuzzy-filters open windows by title, app class, and workspace, and focuses the chosen client on Enter.

## Replaces
Hunting across 9 workspaces or cycling linear Alt+Tab lists.

## Main jobs
1. List all open windows sorted by focus history (`focusHistoryID`), showing app icon, title, class, and workspace pill.
2. Fuzzy-filter instantly as you type; `Up`/`Down` or `Ctrl+N`/`Ctrl+P` moves selection, `Enter` focuses, `Ctrl+W` closes the selected client.
3. Configure excluded classes and appearance in Settings.

## Data
- `SwitcherPrefs`: excluded app classes, show current workspace only toggle (`settings.json`).

## Shape
`gtk4-layer-shell` centered overlay (`Layer::Overlay`, `KeyboardMode::Exclusive`) + Settings mode (`switch-deck --settings`).

## System hooks
`gtk4-layer-shell`, Hyprland IPC `j/clients` and `dispatch focuswindow address:0x...`.

## Look
Compact 640 px wide floating card following live Omarchy `colors.toml` palette and Hyprland corner radius.

## Not in version one
- Live PipeWire video thumbnails per row
```

## How it works

- Resolve app icons from `class` / `initialClass` via `gio::DesktopAppInfo` scanning `~/.local/share/applications` and `/usr/share/applications`, falling back to `application-x-executable-symbolic`.
- In `APP_SNAPSHOT` mode, bypass `gtk4_layer_shell::init_layer_shell` so `WidgetPaintable` captures the switcher card cleanly.

## Stories

```markdown
## M1 Core loop

### S-001 Parse and rank client list by focus history and fuzzy query
Acceptance:
- [unit] `WindowRanker::filter` ranks title prefix matches above substring matches and excludes hidden/unmapped scratchpads when configured.
Status: todo

### S-002 Render switcher list with icons, workspace badges, and keyboard navigation
Acceptance:
- [self] Arrow keys and search query update selection deterministically on seeded mock clients.
- [snap] Light, dark, and Omarchy snapshots pass 4 px grid checks.
Status: todo
```

## Gotchas

- Exclude `SwitchDeck`'s own window (`app.bala.switch_deck`) from the client list.
- Zero animations on filter keystrokes: instant redraw wins.

## Done when

Fuzzy filtering, keyboard navigation, and Hyprland `focuswindow` dispatch work in < 20 ms and all BALA checks pass.
