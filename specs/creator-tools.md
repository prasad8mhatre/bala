# Creator tools

Floating Wayland teleprompter, recording chapter marker logger, and presentation timer built on `gtk4-layer-shell`.

## Brief

```markdown
# StageCue

A distraction-free Linux creator companion: scrollable floating teleprompter strip, live chapter-marker logger (exporting YouTube timestamps), and countdown cue timer.

## Replaces
Browser-tab teleprompters and jotting video chapter timestamps on paper.

## Main jobs
1. Load Markdown scripts into a smooth-scrolling top-edge teleprompter (`gtk4-layer-shell`) placed right below the webcam.
2. Start a session clock and press `Ctrl+M` to stamp named chapters, exporting `00:00 Intro` YouTube/Markdown chapters in one click.
3. Adjust font size, scroll WPM speed, and opacity in Settings.

## Data
- `Script` and `ChapterSession` tables in SQLite (`stage-cue-core`).

## Shape
`AdwNavigationSplitView` (`Scripts`, `Chapters`, `Settings`) + detachable `gtk4-layer-shell` prompter strip.

## System hooks
`gtk4-layer-shell`, `gdk::Clipboard`.

## Look
High-contrast prompter strip, calm studio main window with Omarchy live theme support.

## Not in version one
- Voice-activated auto-scroll ASR
```

## How it works

- Chapter export formats timestamps (`MM:SS` under 1 hour, `HH:MM:SS` over 1 hour) and guarantees `00:00` first marker per YouTube spec.

## Stories

```markdown
## M1 Core loop

### S-001 Script store and YouTube chapter timestamp formatter
Acceptance:
- [unit] Chapter exporter prepends `00:00` when missing and formats `3661s` as `01:01:01`.
Status: todo

### S-002 Script editor, live chapter logger, and floating prompter window
Acceptance:
- [self] Stamping chapters appends ordered rows and copies formatted YouTube text.
- [snap] Scripts, Chapters, and Settings pages pass 4 px grid checks.
Status: todo
```

## Gotchas

- Disable single-key prompter play/pause (`Space`) whenever the script `TextView` has focus.

## Done when

Script editing, chapter stamping, YouTube export, and layer-shell prompter pass all BALA gates.
