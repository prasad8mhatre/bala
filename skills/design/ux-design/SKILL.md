---
name: ux-design
description: Interaction design, surface selection (inline, GtkPopover, AdwDialog, AdwAlertDialog, or separate window), sentence-case UX writing, and AT-SPI / Orca accessibility for Linux apps before writing widget code. Use when designing a feature flow, naming commands, writing empty or error states, or checking keyboard and screen-reader usability.
---

# UX Design for Linux Apps

Settle how a feature works, where it opens, and every word it shows before writing GTK 4 widgets.

## 1. Choose the Lightest Surface

| Job | Surface |
| --- | --- |
| Quick edit, toggle, or inline filter | **Inline** in the row or detail pane (zero modal interruption) |
| Contextual choices, sort order, color swatch | **`gtk4::Popover` / `gtk4::PopoverMenu`** anchored to the trigger button |
| Focused multi-field creation or sub-flow | **`adw::Dialog`** (sheets cleanly inside the parent window and adapts on narrow widths) |
| Destructive confirmation or irreversible warning | **`adw::AlertDialog`** with explicit verb buttons (`Delete note`, never `OK` / `Yes`) |
| Independent workspace or floating quick-capture | Separate **`adw::Window`** (or `gtk4-layer-shell` overlay for global launchers) |

## 2. Linux UX Copywriting

- **Sentence case everywhere** (GNOME HIG & Omarchy standard): `New item`, `Clear history`, `Follow desktop`, never Title Case (`New Item`).
- **Actionable errors**: state what failed and how to fix it (`Clipboard watcher requires wl-clipboard. Install it with: omarchy pkg add wl-clipboard`).
- **Undo over confirmation**: for reversible deletes, remove immediately and show an `adw::ToastOverlay` toast with an `Undo` action (`adw::Toast`) instead of nagging with a modal dialog.

## 3. Keyboard & AT-SPI Accessibility

- Every icon-only `gtk4::Button` sets `tooltip_text` ("Toggle star (Ctrl+D)") and updates its accessible label (`widget.update_property(&[gtk4::accessible::Property::Label("Toggle star")])` when needed).
- Tab order flows top-to-bottom, left-to-right; `Escape` always closes popovers, dialogs, and transient panels without losing data.
- Core domain types implement `Display` with clean human text for screen readers (Orca).

## Done when

Every action's surface, sentence-case label, shortcut, empty/error text, and accessible label are chosen and reflected in the UI.
