---
name: improve-architecture
description: Find tangled state, oversized files, and GTK-coupled business logic as a Linux app grows, and refactor one safe step per commit with behavior proven unchanged. Use when files exceed 350 lines, UI handlers duplicate SQLite/domain rules, or before adding a second milestone.
---

# Improve architecture

Refactor in small, reversible commits while every test and snapshot stays green.

## Hot Spots to Look For

1. **Business rules inside GTK callbacks**: parsing, filtering, shortcut conflict checks, or file formatting inside `pages/*.rs`. Move pure functions and structs into `crates/<slug>-core` and add a `#[test]` table.
2. **Files over 350 lines**: split each distinct pane, dialog, or OS hook into its own module (`pages/detail_pane.rs`, `integrations/tray.rs`).
3. **Scattered SQLite queries or JSON writes**: keep all SQL inside `<slug>-core::store` and atomic temp-file renames inside `<slug>-core::prefs`.
4. **Raw widget tree walks outside `self_test.rs`**: pass typed callbacks or `AppModel` methods instead of searching sibling widgets at runtime.

## Loop (One Step per Commit)

1. Run baseline checks: `cargo test -p <slug>-core && ./build.sh --dev && ./tools/selftest.sh && ./tools/snap.sh && ./tools/check-layout.sh`.
2. Perform **one** extraction or module split without changing behavior.
3. Re-run all checks above and verify zero diff in rendered behavior.
4. Commit with a clear imperative message (`Extract shortcut conflict rules into core`).

## Done when

Domain rules live in `<slug>-core` with unit tests, every UI module has one clear responsibility under ~350 lines, and `cargo test`, `selftest.sh`, `snap.sh`, and `check-layout.sh` all pass.
