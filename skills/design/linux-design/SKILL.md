---
name: linux-design
description: Visual and interaction rules that make a Rust + GTK 4 + Libadwaita app feel native across Omarchy, Hyprland, GNOME, and KDE, covering AdwNavigationSplitView, AdwToolbarView, calm startup, keyboard-first shortcuts, and live Omarchy theme + rounding harmony. Use when building or reviewing any window, header bar, sidebar, list, preferences page, or shortcut map.
---

# Native Linux & Omarchy Design

Libadwaita and Omarchy share the same core philosophy: **calm chrome, crisp hierarchy, keyboard-first speed, and instant respect for the user's theme**. Use standard Libadwaita containers first; customize only where the app earns a signature surface.

Copyable Rust widget patterns live in [patterns.md](patterns.md).

## Core Principles

1. **Windows open calm**: never auto-focus a `SearchEntry` on startup (no blinking caret nobody asked for), use `PolicyType::Automatic` on `ScrolledWindow` so scrollbars hide when content fits, and avoid empty white/gray bands below short lists.
2. **Adaptive split chrome**:
   - Multi-page or master-detail apps use `adw::NavigationSplitView` (`sidebar` width 220–260 px + `content`), each wrapped in `adw::ToolbarView` with an `adw::HeaderBar`.
   - Single-purpose utilities (calculator, color picker, timer) skip the sidebar completely: one `adw::ToolbarView` + `adw::HeaderBar` + content.
   - Tiling WM friendliness (Hyprland / Sway): hide redundant window buttons on the sidebar header (`set_show_end_title_buttons(false)`), keep `WINDOW_MIN_WIDTH = 360` (never lock `width_request >= 800`), attach `adw::Breakpoint` (`max-width: 780sp`) to collapse `AdwNavigationSplitView` into a drawer, use `adw::OverlaySplitView` for right-side inspectors, and verify narrow half-tile snapshots (`APP_WINDOW_WIDTH=680 ./tools/snap.sh`) alongside wide snapshots so side-by-side splits never clip controls.
3. **Omarchy + Freedesktop harmony**:
   - Follow system light/dark (`adw::StyleManager`) by default, and expose **Omarchy live theme** (`~/.local/state/omarchy/current/theme/colors.toml` + `hyprctl` corner rounding) in Settings so tiling desktop users get seamless palette and corner-radius matching.
4. **Keyboard-first**:
   - `Ctrl+N` primary create, `Ctrl+F` focus search, `Ctrl+,` Settings, `F1` / `Ctrl+?` shortcuts sheet, `Ctrl+Q` quit, `Escape` dismiss transient UI.
   - Single-letter shortcuts (like `?` or `Space`) must only fire when no text entry (`gtk4::Editable` / `gtk4::TextView`) holds focus.
5. **Progressive disclosure**:
   - Empty collections render `adw::StatusPage` with a symbolic icon, one-line explanation, and a `suggested-action pill` button.
   - Settings pages use `adw::PreferencesGroup`, `adw::ComboRow`, `adw::SwitchRow`, and `adw::ActionRow`.

## Done when

Every page follows calm-launch, adaptive split/toolbar structure, sentence-case labels, keyboard accelerators, and passes visual inspection in light, dark, and Omarchy themes via `./tools/snap.sh`.
