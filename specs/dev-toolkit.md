# Developer toolkit

Offline Swiss-army workbench for Linux developers: JSON formatter/query, JWT inspector, Base64/URL/Hash converter, and local listening TCP port inspector.

## Brief

```markdown
# DevBench

An offline, zero-telemetry native Linux developer workbench for formatting JSON, decoding JWTs, computing SHA-256/Base64, and inspecting local listening ports.

## Replaces
Pasting production tokens into shady web formatters and running `ss -tlpn` by hand.

## Main jobs
1. Format, minify, and validate JSON with instant line/column error pinpointing.
2. Decode JWT header + payload + `exp` human relative expiry completely offline.
3. Encode/decode Base64 & URL strings, compute SHA-256, and list user-owned listening TCP ports from `/proc/net/tcp` + `/proc/<pid>/fd`.

## Data
- `SavedTransform` favorites in SQLite; zero automatic persistence of unstarred sensitive tokens!

## Shape
`AdwNavigationSplitView` (`JSON`, `JWT`, `Encode & Hash`, `Ports`, `Settings`).

## System hooks
Linux `/proc/net/tcp`, `/proc/net/tcp6`, `gdk::Clipboard`.

## Look
Monospace code panes following Omarchy font/theme palette, crisp 4 px grid alignment.

## Not in version one
- Arbitrary network HTTP client
```

## How it works

- Every transformer (`json_fmt`, `jwt_decode`, `base64_codec`, `sha256_hex`, `proc_net_tcp_parse`) is a pure function in `dev-bench-core` with zero GTK imports and exhaustive unit tests.

## Stories

```markdown
## M1 Core loop

### S-001 Pure-Rust JSON formatter, JWT decoder, Base64/URL codec, and /proc/net/tcp parser
Acceptance:
- [unit] Invalid JSON reports exact line and column; JWT decoder handles base64url without padding and reports expired vs active `exp`.
- [unit] `/proc/net/tcp` hex `0100007F:1F90` parses to `127.0.0.1:8080` in `LISTEN` state (`0A`).
Status: todo

### S-002 Multi-tool split workspace with instant live transforms and copy shortcuts
Acceptance:
- [self] Every tool page renders its title, transforms sample input accurately, and binds shortcuts on every action button.
- [snap] All pages pass `grid-lint.sh` and `check-layout.sh` in light, dark, and Omarchy modes.
Status: todo
```

## Gotchas

- Never auto-save raw JWTs or pasted payloads to disk unless the user explicitly clicks `Save sample`.

## Done when

All four developer tools, unit tests, `--selftest`, snapshots, and 4 px grid checks pass cleanly.
