# Wayland Layer-Shell, Hyprland IPC, and Omarchy Hooks

## 1. Floating Spotlight / Overlay Panel (`gtk4-layer-shell`)

Add `gtk4-layer-shell = "0.9"`. Initialize layer-shell **before** the window is realized:

```rust
use gtk4_layer_shell::{Edge, KeyboardMode, Layer, LayerShell};

let panel = adw::Window::builder()
    .application(app)
    .default_width(640)
    .default_height(420)
    .build();

if gtk4_layer_shell::is_supported() {
    panel.init_layer_shell();
    panel.set_layer(Layer::Overlay);
    panel.set_keyboard_mode(KeyboardMode::OnDemand);
    panel.set_anchor(Edge::Top, true);
    panel.set_margin(Edge::Top, 96);
}
```

> Note: In `APP_SNAPSHOT` mode, skip `init_layer_shell()` so `WidgetPaintable`
> captures the panel as a normal offscreen/floating window without covering the
> user's top layer.

## 2. Hyprland IPC Sockets (Zero Subprocess Overhead)

When `HYPRLAND_INSTANCE_SIGNATURE` and `XDG_RUNTIME_DIR` are set:
- **Command socket**: `$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket.sock`
  Write `"j/clients"` or `"dispatch movewindowpixel exact 0 0,address:0x..."` over `std::os::unix::net::UnixStream` for sub-millisecond JSON responses without spawning `hyprctl`.
- **Event stream**: `$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock`
  Read newline-delimited `EVENT>>DATA` lines (`activewindowv2>>`, `workspacev2>>`, `configreloaded>>`) on a background thread and forward parsed events via `async_channel` to the GTK main context.

## 3. Omarchy Integration

- **Live palette**: `~/.local/state/omarchy/current/theme/colors.toml` (already wired in the template's `ui::theme::read_omarchy_palette` and `watch_omarchy_live`).
- **Launcher visibility**: installing `~/.local/share/applications/<app-id>.desktop` via `./build.sh` makes the app immediately searchable in Omarchy's `Super + Space` launcher.
