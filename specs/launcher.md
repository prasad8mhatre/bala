# App & math launcher

Open desktop apps, evaluate inline math/unit expressions, and run quick actions from one centered Wayland bar.

## Brief

```markdown
# LaunchBar

A fast native Linux launcher for opening `.desktop` apps, computing math expressions inline, and running pinned shell or URL shortcuts.

## Replaces
Slow Electron launchers and unstyled dmenu prompts.

## Main jobs
1. Index FreeDesktop `.desktop` entries across `$XDG_DATA_DIRS` and rank by frecency in SQLite.
2. Evaluate math expressions (`(48 * 1.18) / 3`, hex/binary conversions) inline as the top row with Enter-to-copy.
3. Manage custom quick-links (`gh pr`, `docs`) in Settings.

## Data
- SQLite `launches` table (`desktop_id`, `count`, `last_used`) and `quick_links` table in `launch-bar-core`.

## Shape
640 px `gtk4-layer-shell` panel + `AdwApplicationWindow` Settings view.

## System hooks
`gtk4-layer-shell`, `gio::DesktopAppInfo`, `gdk::Clipboard`.

## Look
Clean Adwaita / Omarchy live palette with crisp 32 px app icons and `ShortcutLabel` hints.

## Not in version one
- Full filesystem content indexing
- Third-party plugin store
```

## How it works

- Parse `.desktop` entries omitting `NoDisplay=true` and `Hidden=true`.
- Launch apps detached via `DesktopAppInfo::launch_uris_as_manager` or `uwsm app --` on UWSM/Omarchy sessions so child processes survive after `LaunchBar` closes!

## Stories

```markdown
## M1 Core loop

### S-001 Frecency desktop app index and inline math evaluator
Acceptance:
- [unit] Math parser evaluates arithmetic, parentheses, percentages, and `0xff` hex accurately and rejects prose queries.
- [unit] Frecency store boosts recently launched apps in SQLite.
Status: todo

### S-002 Instant search UI, Enter to launch/copy, and Quick Links Settings
Acceptance:
- [self] Typing `24 * 4` surfaces `96` as the top result; selecting an app increments frecency.
- [snap] Launcher and Settings pages pass `grid-lint.sh` and `check-layout.sh`.
Status: todo
```

## Gotchas

- If `LaunchBar` exits immediately after `Command::spawn`, clipboard ownership on Wayland dies with the process! When copying a math result, pipe to `wl-copy` or stay resident in the background (`ApplicationHoldGuard`).

## Done when

Apps launch cleanly into the session, math copies reliably on Wayland, and all unit, self-test, snapshot, and grid checks pass.
