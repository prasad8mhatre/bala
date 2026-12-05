# Bar & tray system stats

Monitor live CPU, memory, network throughput, disk space, and battery health from `/proc` and `/sys` in a calm dashboard and optional `StatusNotifierItem` bar indicator.

## Brief

```markdown
# PulseBar

A zero-bloat Linux system telemetry dashboard and tray monitor reading `/proc` and `/sys` directly in pure Rust.

## Replaces
Running heavy Electron monitors or leaving a terminal open just to check RAM pressure or network speed.

## Main jobs
1. Sample CPU (`~/.proc` `/proc/stat`), memory (`/proc/meminfo`), network rates (`/proc/net/dev`), disk (`statvfs`), and battery (`/sys/class/power_supply/BAT*`) with zero child processes.
2. Render clean sparkline cards on the 4 px grid, pausing UI redraws while minimized/hidden.
3. Expose an optional `StatusNotifierItem` tray summary.

## Data
- Ring-buffer history (60 samples) in memory; preferences (`interval_ms`, enabled cards) in `settings.json`.

## Shape
`AdwNavigationSplitView` (`Overview`, `Processes`, `Settings`) + optional `ksni` tray icon.

## System hooks
Linux `/proc` & `/sys` virtual filesystems, `ksni` D-Bus `StatusNotifierItem`.

## Look
Tabular numbers, Cairo sparklines tinted with `var(--accent-color)`, live Omarchy palette sync.

## Not in version one
- Root-privileged `kill -9` or kernel sysctl tuning
```

## How it works

- Parse `/proc/stat` deltas (`(total_d - idle_d) / total_d`) and `/proc/meminfo` (`MemTotal - MemAvailable`) in `pulse-bar-core` against fixture strings in `cargo test`.

## Stories

```markdown
## M1 Core loop

### S-001 Pure-Rust /proc/stat, /proc/meminfo, and /proc/net/dev parsers
Acceptance:
- [unit] Fixture tests verify CPU %, available RAM %, and RX/TX KB/s delta math including counter wrap safety.
Status: todo

### S-002 Sparkline telemetry cards and visibility-aware sampler
Acceptance:
- [self] Sampler populates 5 metric cards and pauses when suspended in Settings.
- [snap] Overview and Settings pages pass `grid-lint.sh` and `check-layout.sh`.
Status: todo
```

## Gotchas

- Never animate unit suffixes (`MB/s`, `%`): use `tabular-nums` CSS so numbers never jitter horizontally.

## Done when

Parsers, sparklines, and visibility-gated sampling pass all BALA tests with < 0.2% CPU while visible and 0.0% when hidden.
