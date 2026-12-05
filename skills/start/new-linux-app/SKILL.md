---
name: new-linux-app
description: Create a native Linux app in Rust, GTK 4, and Libadwaita from a working Cargo workspace template (SQLite WAL store, live Omarchy theme sync, build script, icon pipeline, offscreen snapshot mode, self-test, 4 px grid checks, git). Use when starting a new Linux desktop app or scaffolding a GTK 4 / Libadwaita project.
argument-hint: "<AppName> [parent-folder]"
---

# New Linux app

The template compiles, passes unit tests and its in-app `--selftest`, captures
offscreen light and dark PNGs, and passes 4 px grid checks before you write
any feature code.

## What the template creates

```text
<AppName>/
  Cargo.toml                      workspace: <slug>-core (pure Rust) + <slug> (GTK 4 / Libadwaita)
  build.sh                        cargo build -> ~/.local/bin/<slug> + .desktop entry + hicolor icons
  AGENTS.md, CLAUDE.md            build, verification, and 4 px grid rules
  data/<app-id>.desktop           XDG desktop entry (appears in Omarchy Super+Space, GNOME, KDE)
  icon/AppIcon.svg, AppIcon-16.svg
  crates/<slug>-core/             Pure Rust domain & SQLite WAL store (zero GTK dependencies)
  crates/<slug>/                  adw::ApplicationWindow, NavigationSplitView, ToolbarView, pages
    src/
      main.rs                     --selftest / --help / --version + GApplication setup
      model.rs                    Reactive AppModel + SidebarPage
      window.rs                   Split view, HeaderBar, actions & keyboard shortcuts
      snapshot.rs                 APP_SNAPSHOT mode via WidgetPaintable + GSK renderer -> PNG + layout JSON
      self_test.rs                --selftest mode: exercises real model + checks every action's shortcut
      seed_data.rs                APP_SEED=1 realistic sample items
      pages/items_page.rs         List + detail split, StatusPage empty state, calm search
      pages/settings_page.rs      PreferencesGroup: Color scheme, Omarchy live sync, Accent picker, About
      ui/space.rs                 4 px grid tokens (XS=4..SECTION=48, PAGE_MARGIN=36, CARD_PADDING=16)
      ui/theme.rs                 Libadwaita ColorScheme + CSS custom properties + live Omarchy colors.toml watcher
      ui/grid.rs                  mark_area / mark_probe bounds collector + APP_GRID=1 Cairo overlay
  tools/
    common.sh                     Offscreen gtk4-broadwayd runner with timeout + APP_LOG capture
    snap.sh                       Light & dark PNGs + *-layout.json on a fresh seeded /tmp DB
    selftest.sh                   In-app --selftest on a fresh seeded /tmp DB
    grid-lint.sh                  Flags spacing literals off the 4 px grid
    check-layout.sh               Verifies pixel alignment, 4 px gaps, insets, shared leading edges, no overlaps
    make-icon.sh                  SVG -> FreeDesktop hicolor PNGs + light/dark review sheet
    publish.sh                    Stripped LTO release tarball + Arch/Omarchy PKGBUILD + Flatpak manifest
```

## Steps

1. **Check the toolchain**:
   ```bash
   rustc --version && cargo --version
   pkg-config --modversion gtk4 libadwaita-1 sqlite3
   ```
   Missing Rust on Omarchy? Run `omarchy install dev-env rust` (or `mise use --global rust@latest`).
   Missing GTK 4 / Libadwaita headers on Arch? `omarchy pkg add base-devel gtk4 libadwaita sqlite librsvg imagemagick`.
   - Check: `cargo --version` and `pkg-config --modversion gtk4 libadwaita-1` succeed.

2. **Pick the `UpperCamelCase` name**: if `docs/BRIEF.md` exists, use its title (`QuickNotes`, `ClipVault`).

3. **Run `scripts/new-app.sh`**:
   ```bash
   "<path-to-bala>/skills/start/new-linux-app/scripts/new-app.sh" QuickNotes ~/Work
   ```
   It substitutes `__APP_NAME__`, `__APP_SLUG__` (`quick-notes`), `__APP_CRATE__` (`quick_notes`), and `__APP_ID__` (`app.bala.quick_notes`), preserves any existing `docs/`, initializes `git`, and creates the initial commit.
   - Check: `<parent>/<AppName>/Cargo.toml` and initial git commit exist.

4. **Build and run all baseline checks**:
   ```bash
   cd ~/Work/QuickNotes
   cargo test -p quick-notes-core
   ./build.sh --dev
   ./tools/selftest.sh
   ./tools/snap.sh
   ./tools/grid-lint.sh
   ./tools/check-layout.sh
   ```
   - Check: every command exits `0` and prints `PASS`.

5. **Adapt domain nouns if `docs/BRIEF.md` exists**: rename `Item` or `SidebarPage` variants to match the brief's primary noun and pages, rerun the checks above, and commit before starting stories in `improve-loop`.

Building a multi-feature tray or panel suite from several specs? Read [suite.md](suite.md) first.

## Done when

The binary is installed in `~/.local/bin/<slug>` with its `.desktop` launcher entry, `cargo test`, `selftest.sh`, `snap.sh`, `grid-lint.sh`, and `check-layout.sh` all pass, and the clean baseline commit exists.
