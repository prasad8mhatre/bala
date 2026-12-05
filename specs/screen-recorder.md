# Screen recorder

Record a Wayland monitor, window, or area via XDG ScreenCast Portal + PipeWire into crisp MP4/WebM with optional microphone audio.

## Brief

```markdown
# ReelCast

A calm native Linux screen recorder powered by PipeWire and the XDG ScreenCast Portal, with system/mic audio toggles and recent recordings library.

## Replaces
Heavy multi-scene OBS setups when recording a 30-second bug report or demo.

## Main jobs
1. Select source via `org.freedesktop.portal.ScreenCast` and record via PipeWire + GStreamer / `ffmpeg` off the UI thread.
2. Show elapsed timer, pause/resume, and stop controls, inhibiting idle sleep while recording.
3. Browse recent recordings with duration, file size, and open-in-folder action.

## Data
- `RecordingMeta` (`id`, `path`, `duration_secs`, `bytes`, `created_at`) in SQLite.

## Shape
Compact `AdwNavigationSplitView` (`Record`, `Library`, `Settings`).

## System hooks
`ashpd::desktop::screencast::ScreenCast`, PipeWire, `ApplicationInhibitFlags::IDLE`.

## Look
Native Libadwaita + Omarchy live theme with tabular timer digits (`font-variant-numeric: tabular-nums`).

## Not in version one
- Timeline nonlinear editing
```

## How it works

- Hold `gtk4::Application::hold()` while finalizing the MP4 container on stop so closing the window mid-mux never corrupts the MP4 `moov` atom.

## Stories

```markdown
## M1 Core loop

### S-001 Recording library store and duration/size formatters
Acceptance:
- [unit] Formatter outputs `01:05` and human byte units (`14.2 MB`) deterministically.
Status: todo

### S-002 Recorder controls, mockable pipeline runner, and library list
Acceptance:
- [self] Start/stop transitions states cleanly on a mock recorder backend and records metadata to SQLite.
- [snap] Record and Library pages pass 4 px grid checks in light and dark modes.
Status: todo
```

## Gotchas

- Probe hardware encoders lazily so window cold start stays under 100 ms even on NVIDIA GPUs.

## Done when

State machine, idle inhibit, container finalization, and library UI pass all BALA gates.
