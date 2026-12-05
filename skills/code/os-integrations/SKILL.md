---
name: os-integrations
description: Native Linux, Wayland, Hyprland, and Omarchy desktop integrations for Rust + GTK 4 apps, including XDG Desktop Portals, gtk4-layer-shell panels/overlays, Hyprland IPC sockets, StatusNotifierItem tray icons, clipboard, PipeWire capture, notifications, autostart, and URL schemes. Use when an app reaches outside its own window or integrates with the desktop shell.
---

# Linux & Wayland OS Integrations

Wayland isolates clients by design: apps cannot arbitrarily read other windows,
grab global keys, or position themselves in screen coordinates through core
`wl_surface` alone. Use the sanctioned FreeDesktop Portal, Wayland protocol, or
compositor IPC for each capability.

Detailed Rust snippets live in:
- [recipes.md](recipes.md): XDG Desktop Portals (`ashpd`), `StatusNotifierItem`
  tray (`ksni`), `gdk::Clipboard`, notifications, single instance, URL schemes,
  and XDG autostart.
- [wayland-hyprland.md](wayland-hyprland.md): `gtk4-layer-shell` floating
  panels/HUDs, Hyprland UNIX sockets (`.socket.sock` commands & `.socket2.sock`
  live events), and live Omarchy theme/config hooks.

## Pick the Right Linux API

| Capability | Standard Wayland / Portal API | Hyprland / Omarchy Fast Path |
| --- | --- | --- |
| Open / Save files | `gtk4::FileDialog` (uses `org.freedesktop.portal.FileChooser` automatically) | Same — never use non-portal fallback dialogs |
| Global shortcuts | `ashpd::desktop::global_shortcuts::GlobalShortcuts` | User keybind in `~/.config/hypr/bindings.conf` calling `<slug> trigger <action>` |
| Spotlight / HUD / Bar panel | `gtk4-layer-shell` (`Layer::Overlay` or `Layer::Top`, keyboard `OnDemand` or `Exclusive`) | `gtk4-layer-shell` (supported natively by Hyprland, Sway, KDE, Cosmic) |
| Move / list / focus windows | Compositor-specific on Wayland | Hyprland IPC socket `$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket.sock` (`clients -j`, `dispatch movewindowpixel`, `dispatch focuswindow`) |
| Live window / workspace events | Compositor-specific | Subscribe to `.socket2.sock` stream (zero polling!) |
| Screenshot / Color pick | `ashpd::desktop::screenshot::Screenshot` (`pick_color` / `screenshot`) | Portal, or `grim` / `hyprpicker` via `Command` |
| Screen recording | `ashpd::desktop::screencast::ScreenCast` -> PipeWire fd -> GStreamer / `ffmpeg` | Same PipeWire portal (`xdg-desktop-portal-hyprland`) |
| System tray icon | `ksni` crate (`org.kde.StatusNotifierItem` over D-Bus) | Renders natively in Omarchy bar / Waybar / GNOME AppIndicator / KDE |
| Clipboard read/write | `gdk::Display::default().clipboard()` (when focused) | `wl-paste --watch` or `wayland-protocols-wlr` `zwlr_data_control_manager_v1` for background history |
| Desktop notifications | `gio::Notification` via `app.send_notification` (clicks route to `app.*` actions) | Same — works natively with Omarchy's Quickshell OSD / Mako / Dunst |
| Keep system awake | `app.inhibit(Some(&win), ApplicationInhibitFlags::IDLE, Some("Recording"))` | Same (`org.freedesktop.portal.Inhibit`) |
| Secrets / API keys | `oo7` crate (`org.freedesktop.secrets` / Secret portal) | Never store secrets in `settings.json` |
| Launch at login | `ashpd::desktop::background::Background` or `~/.config/autostart/<app-id>.desktop` | `~/.config/autostart/<app-id>.desktop` |
| Custom URL scheme (`myapp://`) | `MimeType=x-scheme-handler/myapp;` in `.desktop` + `gio::ApplicationFlags::HANDLES_OPEN` | `update-desktop-database ~/.local/share/applications` |

## Rules

1. **React to events, never poll**: listen to D-Bus signals, GIO `FileMonitor`
   events, `wl-paste --watch`, or Hyprland's `.socket2.sock` stream instead of
   spinning timers.
2. **Surface missing portals or compositor limits clearly in Settings**: show
   whether `HYPRLAND_INSTANCE_SIGNATURE`, `gtk4-layer-shell`, or a portal
   backend is active, with a one-click copyable fix or diagnostic line.
3. **Keep `--selftest` hermetic**: test window-snapping math and shortcut maps
   against pure structs or synthetic test windows, never moving the user's real
   open windows during automated runs.

## Done when

The integration uses the native portal or Wayland protocol above, degrades
gracefully with a clear message when a compositor lacks an extension, and
passes `./tools/selftest.sh`.
