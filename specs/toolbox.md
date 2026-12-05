# Desktop toolbox

One small native panel for everyday Linux toggles: keep the display awake (Caffeine), switch PipeWire default audio sinks/sources, and toggle power profiles.

## Brief

```markdown
# DeskKit

A single clean Linux utility window for keeping the session awake with timed auto-off, switching PipeWire audio devices, and toggling power profiles.

## Replaces
Juggling `pavucontrol`, `powerprofilesctl`, and idle-inhibit CLI flags.

## Main jobs
1. Toggle idle/sleep inhibitor (`15 min`, `1 hr`, `Until turned off`) via `Application::inhibit` / `org.freedesktop.portal.Inhibit`.
2. List and switch default PipeWire audio output and input via `wpctl` (`WirePlumber`).
3. Switch system power profile (`performance`, `balanced`, `power-saver`) via D-Bus `net.hadess.PowerProfiles` / `upower`.

## Data
- `ToolboxPrefs`: default awake duration, favorite audio sink (`settings.json`).

## Shape
Single-page `AdwToolbarView` with crisp `AdwPreferencesGroup` cards (no sidebar needed!).

## System hooks
`org.freedesktop.portal.Inhibit`, `wpctl` (WirePlumber), `powerprofilesctl` / D-Bus.

## Look
Calm native toggles and segmented pills following Libadwaita and live Omarchy theme.

## Not in version one
- Per-stream 10-band equalizer
```

## How it works

- Wrap `wpctl status` parsing and command execution behind a `SystemCtl` trait in `desk-kit-core` so unit tests and `--selftest` verify parsing and state transitions without altering the user's real speakers or power profile!

## Stories

```markdown
## M1 Core loop

### S-001 Parse WirePlumber status and timed-inhibitor countdown logic
Acceptance:
- [unit] `WpParser::parse` extracts sinks, sources, active `*` marker, and volume % from real `wpctl status` output.
Status: todo

### S-002 Single-page toggle cards with graceful missing-daemon banners
Acceptance:
- [self] Toggling Awake sets countdown state cleanly against the mock backend; all buttons carry shortcuts.
- [snap] Light and dark snapshots pass 4 px grid checks.
Status: todo
```

## Gotchas

- Always release any active inhibit cookie on `CloseRequest` or quit.

## Done when

`wpctl` parsing, inhibitor timer, and UI cards pass all BALA checks without mutating host state during `--selftest`.
