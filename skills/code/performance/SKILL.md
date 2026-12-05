---
name: performance
description: Measure and optimize native Rust + GTK 4 apps for <100 ms Wayland cold start, zero GLib main-loop stalls, GtkListView virtualization on 10,000+ items, GSK GPU rendering, and CLI profiling with perf and flamegraphs. Use when startup feels slow, scrolling stutters, CPU idles above 0%, or memory grows.
---

# Performance

Measure first, change one bottleneck per commit, and record before/after numbers.

## 1. Cold Start (< 100 ms to Mapped Window)

Time first-frame readiness in release mode:
```bash
./build.sh
hyperfine --warmup 2 'APP_STORE=/tmp/perf.db ~/.local/bin/<slug> --version'
```
- Defer heavy media backends (GStreamer / PipeWire / FFmpeg subprocess discovery) until the user opens the recording or playback view.
- Load only the initial page's rows at launch (`LIMIT 200` if history holds tens of thousands of entries).

## 2. Zero Idle CPU ("React, Never Poll")

Verify idle wakeups while the window sits open:
```bash
pid=$(pgrep -x <slug>) && top -b -n 3 -d 1 -p "$pid"
```
- Idle CPU must be `0.0%`. Replace polling `glib::timeout_add_local` loops with `gio::FileMonitor`, `zbus` signal streams, `wl-paste --watch`, or Hyprland `.socket2.sock` reads.
- If a live system-stats view requires sampling `/proc/stat`, pause the timer whenever `!window.is_active()` and `!window.is_visible()`.

## 3. Virtualize Lists Past 150 Rows

`gtk4::ListBox` instantiates one widget row per item — great up to ~150 rows, slow at 5,000.
When a list can exceed 150 rows (clipboard history, file launcher, logs), switch to `gtk4::ListView` + `gio::ListStore` + `gtk4::SignalListItemFactory`, which recycles ~25 row widgets regardless of dataset size.

## 4. Offload Blocking Work from the Main Context

Any SQLite query > 3 ms, image decode (`gdk_pixbuf`), or subprocess call belongs in `gio::spawn_blocking`, sending plain Rust structs back to `glib::MainContext::default().spawn_local` to update widgets.

## Done when

You measured baseline numbers, applied the targeted fix, proved behavior unchanged with `./tools/selftest.sh` and `./tools/snap.sh`, and verified faster startup, 0% idle CPU, or smooth 60/120 Hz scrolling.
