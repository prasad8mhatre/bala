---
name: improve-loop
description: Work autonomously through docs/STORIES.md one user story per git commit, running UX, code, unit tests, in-app self-test, light/dark snapshots, and 4 px grid checks before marking each story done. Use when building a milestone or when the user says "build milestone 1" or "keep going until M1 is done".
---

# Improve loop

Deliver an entire milestone cleanly, **one vertical story per commit**, with full verification before every commit.

## Loop per Story (`Status: todo`)

1. **Pick the first `Status: todo` story** in the active milestone of `docs/STORIES.md` whose dependencies are `done`.
2. **Design & Core first**:
   - Settle surface, labels, and shortcuts (`ux-design`, `linux-design`).
   - Implement domain types and SQLite queries in `crates/<slug>-core` and write `[unit]` tests (`cargo test -p <slug>-core`).
3. **Wire GTK 4 / Libadwaita UI**:
   - Build or update views in `crates/<slug>/src/` using `Space` tokens (`layout-grid`) and semantic CSS custom properties (`design-system`).
   - Add `grid::mark_area` / `grid::mark_probe` on new custom sections.
   - Add `[self]` assertions in `crates/<slug>/src/self_test.rs` and expand `seed_data.rs` so new states appear in snapshots.
4. **Verify all four gates (`build-and-verify`)**:
   ```bash
   cargo test -p <slug>-core
   ./build.sh --dev
   ./tools/selftest.sh
   ./tools/snap.sh
   ./tools/grid-lint.sh
   ./tools/check-layout.sh
   ```
   Open the light and dark PNGs with `read_file` and fix any visual defect before proceeding.
5. **Mark `Status: done`** in `docs/STORIES.md` and commit (`git add -A && git commit -m "<S-ID>: <imperative summary>"`).
6. **Repeat** until every story in the requested milestone is `done`.

## Done when

Every story in the target milestone is marked `Status: done` in `docs/STORIES.md`, each has its own verified git commit, and the final `./build.sh` leaves the release binary installed in `~/.local/bin/<slug>`.
