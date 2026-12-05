---
name: agent-cli
description: Add a companion command line and stdio MCP server over a Unix domain socket in $XDG_RUNTIME_DIR so Claude Code, Codex, Antigravity, and shell scripts can drive the running Linux app live. Use when the user asks for a CLI, an MCP server, or agent/script automation for their app.
argument-hint: "<cli-name>"
---

# Agent CLI & MCP Server

Give the app a fast CLI (`<slug> items list --json`, `<slug> items add --title "..."`) and optional stdio MCP server (`<slug> mcp`) that forward commands over `$XDG_RUNTIME_DIR/<slug>.sock` to the running GTK 4 app so SQLite keeps a single writer and the window updates live.

Read [rules.md](rules.md) for JSON output envelopes, short-ID prefix matching, and destructive-command `--yes` guards.

## Architecture

```text
Agent / Shell ---> <slug> items add ...  --Unix socket--> running <slug> GTK app (mutates AppModel, saves, redraws)
MCP Client   ---> <slug> mcp (stdio)     --Unix socket--> same handlers, same live window
```

Unlike Windows GUI Subsystem binaries, a Linux Rust binary has full, reliable `stdout`, `stderr`, and exit codes! You can ship the CLI and MCP subcommands inside the **same** `<slug>` binary before `adw::Application::run()` starts (no display required for CLI/MCP calls!).

## Steps

1. **Map every M1 story to `<noun> <verb>` commands**, tagged `read` (`status`, `items list`), `write` (`items add`, `open <page>`), or `destructive` (`items delete`, requiring `--yes`).
2. **Start a Unix domain socket listener** at `$XDG_RUNTIME_DIR/<slug>.sock` (or `/tmp/<slug>-$UID.sock`; override with `APP_SOCKET` in tests) when the GUI activates, dispatching newline-delimited JSON requests onto `glib::MainContext::default()` against `AppModel`.
3. **Intercept CLI subcommands at the top of `main.rs`**:
   - Connect to `$XDG_RUNTIME_DIR/<slug>.sock`. If the GUI is not running and `--no-launch` is not passed, operate cleanly against `ItemStore` (for read/headless commands) or spawn the background GUI first.
   - Support `--json` on every command and exit `0` on success, `1` on actionable error.
4. **Add `<slug> mcp`** speaking JSON-RPC 2.0 over stdin/stdout, exposing each command from the shared command registry as an MCP tool.
5. **Test end-to-end** against a `/tmp` `APP_STORE` and `/tmp` `APP_SOCKET`, verifying live UI updates and exit codes.

## Done when

`<slug> --help` lists every command, `<slug> status --json` and write commands update the running window over the Unix socket, `<slug> mcp` answers `tools/list`, and `./tools/selftest.sh` passes.
