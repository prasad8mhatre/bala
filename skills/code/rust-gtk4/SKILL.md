---
name: rust-gtk4
description: Rust 2024, gtk4-rs, libadwaita-rs, and rusqlite coding rules for native Linux apps, covering GLib main-thread ownership, async background work, RefCell borrow traps, SQLite WAL migrations, and compiler/runtime fixes. Use when writing, reviewing, or debugging Rust or GTK 4 code.
---

# Rust, GTK 4, and Libadwaita

The code is right when `RUSTFLAGS="-D warnings" cargo build` succeeds with zero
warnings, `cargo test -p <slug>-core` passes, `./tools/selftest.sh` passes, and
no `RefCell` or GTK critical warning fires at runtime.

## Threading & GLib Main Context

GTK 4 widgets (`gtk4::Widget`, `adw::ApplicationWindow`) are `!Send` and `!Sync`:
they live exclusively on the main UI thread.

| Work | Where it runs |
| --- | --- |
| Widgets, `AppModel` (`Rc<RefCell<...>>`), CSS providers | Main thread (`glib::MainContext::default()`) |
| Async I/O, D-Bus portals (`ashpd`, `zbus`), timers | `glib::MainContext::default().spawn_local(async move { ... })` |
| CPU-heavy work, large file hashing, `ffmpeg` / `Command` | `gio::spawn_blocking(move || ...)` awaited inside `spawn_local`, then update UI back on the main thread |
| Long-lived background thread (watcher, socket reader) | `std::thread::spawn` sending events over `async_channel::unbounded()`, received in `spawn_local` |

## State & `RefCell` Borrow Discipline

1. **Drop `borrow_mut()` before notifying listeners!** Re-entering a UI
   callback while holding a `RefCell::borrow_mut()` panics with
   `already borrowed: BorrowMutError`. Mutate state inside a block `{ let mut s = self.inner.borrow_mut(); ... }`, then call `self.notify()` outside the block.
2. **Guard bidirectional widget signals with a `Cell<bool>` (`syncing`)**:
   when `refresh()` updates `entry.set_text(...)` or `list_box.select_row(...)`,
   GTK fires `connect_changed` / `connect_row_selected` synchronously. Check
   `if syncing.get() { return; }` at the top of every input signal handler.
3. **Keep domain logic in `crates/<slug>-core` with zero GTK imports**:
   parsing, validation, sorting, search ranking, and SQLite live in `<slug>-core`
   so `cargo test -p <slug>-core` runs in milliseconds without a display.

## SQLite (`rusqlite`)

- Open once per app in WAL mode (`PRAGMA journal_mode = WAL; PRAGMA foreign_keys = ON;`).
- Key schema migrations by `PRAGMA user_version` using `i64` (`FromSql`/`ToSql`
  are implemented for `i64`, not `usize`). Never edit a shipped migration; append
  a new SQL string with `DEFAULT` values on added columns.
- Use `Uuid::new_v4().to_string()` primary keys, never row indices.
- Always honor `APP_STORE` and refuse `--selftest` or `APP_SNAPSHOT` unless
  `app_paths::is_test_store()` confirms a path under `/tmp` or `$TMPDIR`.

## GTK 4 & Libadwaita Gotchas

- **Ambiguous trait methods**: both `gtk4::prelude::GtkWindowExt` and
  `gtk4::prelude::WidgetExt` define `set_focus`. Disambiguate with
  `gtk4::prelude::GtkWindowExt::set_focus(&window, None::<&gtk4::Widget>)`.
- **Custom CLI flags on `adw::Application`**: `GApplication::run()` rejects
  unknown flags like `--selftest` unless registered or stripped. Filter custom
  flags before calling `app.run_with_args(&gtk_args)`.
- **Isolated parallel test instances**: pass `gio::ApplicationFlags::NON_UNIQUE`
  when `is_test_store()` is true so concurrent self-test and snapshot runs do
  not hand off over D-Bus to a running user instance.
- **Deprecated CSS `@define-color`**: GTK 4.16+ and Libadwaita 1.6+ use CSS
  custom properties (`:root { --accent-bg-color: #3584e4; }` and `var(--card-bg-color)`).
  Avoid `@define-color`, which logs deprecation warnings.

## Done when

`./build.sh --dev` compiles cleanly with `-D warnings`, `cargo test -p <slug>-core`
and `./tools/selftest.sh` pass, and no runtime `BorrowMutError` or GTK critical
logs appear.
