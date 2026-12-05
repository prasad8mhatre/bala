# Multi-feature Linux Suite

When combining several `specs/*.md` into one desktop utility (like Raycast or PowerToys for Wayland/Hyprland):

1. **One host process, modular feature crates or submodules**:
   - Host owns the single `adw::Application`, `StatusNotifierItem` tray icon, Settings window, Unix-socket agent IPC, and `--selftest` / `APP_SNAPSHOT` harnesses.
   - Each feature implements a common `Feature` trait: `id()`, `title()`, `start()`, `stop()` (`stop` cleanly disconnects every signal, portal session, and watcher started in `start`), `settings_group()`, `snapshot_pages()`, and `self_test(&mut Runner)`.
2. **Non-colliding default shortcuts**:
   - Route global shortcuts through `org.freedesktop.portal.GlobalShortcuts` or user-configured Hyprland bindings (`~/.config/hypr/bindings.conf` invoking `<slug> trigger <feature>`), never hard-coded grabs that conflict with window manager `Super` keys.
3. **One worktree per feature agent**:
   - Scaffold and commit the host shell first.
   - Spawn one agent per feature in its own `git worktree`, touching only `crates/<slug>/src/features/<feature>/` and `crates/<slug>-core/src/<feature>.rs`.
   - Merge one feature at a time and run `./tools/selftest.sh && ./tools/snap.sh && ./tools/check-layout.sh` after each merge.
