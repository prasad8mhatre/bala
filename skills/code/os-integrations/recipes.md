# Linux Portal & D-Bus Recipes

## 1. Portal File Picker (`gtk4::FileDialog`)

`gtk4::FileDialog` talks to `org.freedesktop.portal.FileChooser` automatically:

```rust
let dialog = gtk4::FileDialog::builder()
    .title("Export items")
    .initial_name("items.json")
    .build();
dialog.save(Some(&window), gio::Cancellable::NONE, move |res| {
    if let Ok(file) = res
        && let Some(path) = file.path()
    {
        // Write atomically via temp file + rename
    }
});
```

## 2. Color Picker & Screenshot (`ashpd`)

Add `ashpd = { version = "0.11", features = ["gtk4"] }`:

```rust
let root = window.native().unwrap();
let id = ashpd::WindowIdentifier::from_native(&root).await;
let color = ashpd::desktop::screenshot::ColorRequest::default()
    .identifier(id)
    .send()
    .await?
    .response()?;
```

## 3. System Tray (`ksni` StatusNotifierItem)

Add `ksni = "0.3"` and bridge clicks back to GLib via `async_channel`:

```rust
// Send TrayAction::ToggleWindow over async_channel::Sender to glib::MainContext::default().spawn_local(...)
```

Always provide every tray action in the main window and CLI too, so desktop
environments without a tray still access 100% of features.

## 4. Sensitive Clipboard Filtering

When building a clipboard manager, skip entries that advertise MIME type
`x-kde-passwordManagerHint` (`secret`) or `org.nspasteboard.ConcealedType` so
passwords from 1Password, Bitwarden, or KeePassXC are never persisted to SQLite.
