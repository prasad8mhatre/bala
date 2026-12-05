# Copyable GTK 4 + Libadwaita Patterns

## 1. Undo Toast (`adw::ToastOverlay`)

Wrap the main window content in `adw::ToastOverlay` so reversible actions show a calm bottom pill instead of a blocking dialog:

```rust
let toast_overlay = adw::ToastOverlay::new();
toast_overlay.set_child(Some(&split_view));

let toast = adw::Toast::builder()
    .title("Item deleted")
    .button_label("Undo")
    .timeout(4)
    .build();
toast_overlay.add_toast(toast);
```

## 2. Boxed List Card (`boxed-list`)

For grouped rows (shortcuts, metadata, recent files), prefer Libadwaita's `.boxed-list` `gtk4::ListBox` with `adw::ActionRow` children:

```rust
let list = gtk4::ListBox::builder()
    .selection_mode(gtk4::SelectionMode::None)
    .css_classes(["boxed-list"])
    .build();
let row = adw::ActionRow::builder()
    .title("Snap window left")
    .subtitle("Moves active client to left 50%")
    .build();
row.add_suffix(&gtk4::ShortcutLabel::new("<Control><Alt>Left"));
list.append(&row);
```

## 3. Destructive Confirmation (`adw::AlertDialog`)

```rust
let dialog = adw::AlertDialog::builder()
    .heading("Clear clipboard history?")
    .body("Pinned items stay untouched. This cannot be undone.")
    .default_response("cancel")
    .close_response("cancel")
    .build();
dialog.add_response("cancel", "Cancel");
dialog.add_response("clear", "Clear history");
dialog.set_response_appearance("clear", adw::ResponseAppearance::Destructive);
dialog.present(Some(&window));
```
