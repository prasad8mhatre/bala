---
name: test-linux-app
description: Test a Rust + GTK 4 Linux app across four levels: pure-Rust core unit tests, in-app --selftest on a seeded /tmp SQLite store, AT-SPI accessibility verification, and Unix-socket live driving. Use when adding domain logic, fixing bugs, or proving acceptance criteria before a commit or release.
---

# Test a Linux app

Pick the fastest level that proves each acceptance line. Start every bug fix with a failing test.

| Level | Command | What it proves | Speed |
| --- | --- | --- | --- |
| 1. Core unit tests | `cargo test -p <slug>-core` | Domain rules, parsers, formatting, SQLite WAL migrations & round-trips | < 0.2 s |
| 2. In-app self-test | `./tools/selftest.sh` | Real `AppModel` + GTK 4 widget tree, page titles, action shortcuts, `/tmp` SQLite persistence | ~ 0.8 s |
| 3. Snapshots + layout | `./tools/snap.sh && ./tools/check-layout.sh` | Visual rendering in light/dark + 4 px grid bounds | ~ 1.5 s |
| 4. Agent CLI / socket | `<slug> status --json` (`agent-cli` skill) | End-to-end IPC driving the live running app | ~ 1.0 s |

## Rules for Safe, Non-Flaky Tests

1. **Never touch `~/.local/share/<slug>/` or `~/.config/<slug>/`**: always pass `APP_STORE=/tmp/...` (enforced by `app_paths::is_test_store()`), and remove `.db`, `-wal`, `-shm`, and `.settings.json` in `remove_store`.
2. **Inject clocks (`now_epoch_secs: i64`)**: never call `SystemTime::now()` inside `<slug>-core` parsers or sorting functions so unit tests are 100% deterministic.
3. **Every new command gets a `--selftest` check**: `self_test.rs` automatically verifies that every `win.*` and `app.*` `gtk4::Button` has a non-empty label/tooltip and at least one keyboard accelerator. Add behavioral assertions to `self_test.rs` for every `[self]` story criterion.
4. **Hard timeouts**: `tools/common.sh` wraps every app invocation in `timeout 90s` so an unclosed modal dialog never hangs an agent session.

## Done when

Every `[unit]` and `[self]` criterion has a real assertion, `cargo test -p <slug>-core` and `./tools/selftest.sh` exit `0`, and zero files in the user's home data directory were touched.
