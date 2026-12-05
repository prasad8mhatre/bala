---
name: user-stories
description: Turn docs/BRIEF.md and any clone screen index into a milestone backlog in docs/STORIES.md where every acceptance line names how an agent verifies it ([unit], [self], [snap], or [manual]). Use after app-brief or clone when no backlog exists, or when adding a new milestone.
---

# User stories

Write small, vertical stories in `docs/STORIES.md` ordered into milestones (`M1 Core loop`, `M2 Polish & OS hooks`, `M3 Ship`) so `improve-loop` can build and verify one story per commit.

## Format

```markdown
## M1 Core loop

### S-001 Create and persist a note from the header bar or Ctrl+N
As the user, I press Ctrl+N to create a note that saves immediately to SQLite and opens in the detail editor.
Acceptance:
- [unit] `NoteStore::upsert` persists title, body, and timestamp across reopen.
- [self] `win.new-note` has a tooltip and `<Control>n` accelerator, adds 1 note, and selects it.
- [snap] `all-light.png` and `all-dark.png` show the new note row and detail pane on the 4 px grid.
Status: todo
```

## Rules

1. **Vertical slices**: every story delivers user-visible behavior end to end (core logic + UI + test), never "create database layer" alone.
2. **Every acceptance bullet starts with its verification tag**:
   - `[unit]`: pure Rust check in `cargo test -p <slug>-core`
   - `[self]`: in-app check in `crates/<slug>/src/self_test.rs` (`./tools/selftest.sh`)
   - `[snap]`: visual + 4 px layout check via `./tools/snap.sh` and `./tools/check-layout.sh`
   - `[manual]`: physical compositor action an agent sandbox cannot fake (keep rare)
3. **Keep M1 to 5–8 stories** so milestone 1 reaches a daily-usable app fast.

## Done when

`docs/STORIES.md` exists with milestones, `S-001`..`S-0NN` IDs, tagged
acceptance criteria, and `Status: todo` on every unbuilt story, ready for
`new-linux-app` or `improve-loop`.
