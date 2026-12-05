<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/banner-light.png">
  <img alt="BALA: Build Any Linux App" src="docs/assets/banner-light.png" width="860">
</picture>

### See an app you like. Rebuild it as your own native Linux app.

Agent skills that take a native Linux app from idea to your app launcher.<br>
Rust, GTK 4, and Libadwaita. Wayland, Hyprland, and Omarchy ready. Local SQLite data.

[![Linux Wayland](https://img.shields.io/badge/Linux-Wayland_&_Hyprland-FCC624?style=flat-square&logo=linux&logoColor=black)](#requirements)
[![Omarchy Ready](https://img.shields.io/badge/Omarchy-Live_Theme-3264EB?style=flat-square)](#why-this-stack)
[![Rust 2024](https://img.shields.io/badge/Rust-2024-000000?style=flat-square&logo=rust&logoColor=white)](#requirements)
[![GTK 4 + Libadwaita](https://img.shields.io/badge/GTK_4-Libadwaita-4A86CF?style=flat-square&logo=gnome&logoColor=white)](#requirements)
[![22 skills](https://img.shields.io/badge/skills-22-5E5CE6?style=flat-square)](#skills)
[![MIT license](https://img.shields.io/badge/license-MIT-F4C430?style=flat-square)](LICENSE)

**[Quick start](#quick-start) · [How it works](#how-it-works) · [Skills](#skills) · [Specs](#specs) · [Install](#install)**

**On a Mac? Use [BAMA: Build Any Mac App](https://github.com/daveebbelaar/bama). On Windows? Use [BAWA: Build Any Windows App](https://github.com/daveebbelaar/bawa).**

</div>

## Quick start

Link BALA's skills into your coding agent (Antigravity, Claude Code, Codex, Gemini CLI):

```bash
git clone https://github.com/prasad8mhatre/bala.git
./bala/scripts/link-skills.sh
```

Ensure Rust and the GTK 4 + Libadwaita headers are installed (on **Omarchy**, GTK 4 and Libadwaita are preinstalled; install Rust in one command):

```bash
omarchy install dev-env rust   # or: mise use --global rust@latest
```

Then ask your agent:

```text
Clone my to-do app as a native Linux app.
Screenshot every screen, write the user stories, and build milestone 1.
```

Not sure where to start? Invoke `bala` (`/bala`). It inspects your folder and calls the right skill.

BALA is the Linux sibling of [BAMA](https://github.com/daveebbelaar/bama) and [BAWA](https://github.com/daveebbelaar/bawa): the same 5-stage pipeline and skill names, built for **Rust, GTK 4, Libadwaita, Wayland, Hyprland, and Omarchy**.

## How it works

<table>
<tr>
<td width="33%" valign="top">

**1. Clone**

Your agent opens the app or web tool you like and captures every screen into a structured screen index.

</td>
<td width="33%" valign="top">

**2. Plan**

It turns the screens into user stories with checkable `[unit]`, `[self]`, `[snap]`, and `[manual]` acceptance criteria in milestones.

</td>
<td width="33%" valign="top">

**3. Build**

It builds one story per commit. Before each commit it runs unit tests, the in-app `--selftest`, offscreen light/dark snapshots, and 4 px grid checks.

</td>
</tr>
</table>

Every app BALA scaffolds can verify itself headlessly. It includes a pure-Rust `<slug>-core` crate for sub-second `cargo test` runs, an in-app `--selftest` that exercises real UI actions and checks shortcuts, an offscreen `gtk4-broadwayd` + GSK `WidgetPaintable` snapshot harness that captures every page in light, dark, and live Omarchy themes without stealing Wayland focus, and a 4 px layout probe that fails on misaligned edges.

## Skills

<table>
<tr><th>Stage</th><th>Skill</th><th>What it does</th></tr>
<tr><td rowspan="3" valign="top"><b>Start</b></td><td nowrap><a href="skills/start/bala/SKILL.md"><samp>bala</samp></a></td><td>Router: finds where you are on the pipeline and calls the next skill</td></tr>
<tr><td nowrap><a href="skills/start/app-brief/SKILL.md"><samp>app-brief</samp></a></td><td>Turns an idea or spec into a one-page <code>docs/BRIEF.md</code></td></tr>
<tr><td nowrap><a href="skills/start/new-linux-app/SKILL.md"><samp>new-linux-app</samp></a></td><td>Working Cargo workspace template: GTK 4, Libadwaita, SQLite, Omarchy live theme, snapshot mode, self-test, 4 px grid, git</td></tr>
<tr><td rowspan="3" valign="top"><b>Plan</b></td><td nowrap><a href="skills/plan/research/SKILL.md"><samp>research</samp></a></td><td>Parallel researcher agents: market, users, features, design, Wayland &amp; Portal APIs</td></tr>
<tr><td nowrap><a href="skills/plan/clone/SKILL.md"><samp>clone</samp></a></td><td>Screenshots every screen of any web or Linux app, writes a screen index</td></tr>
<tr><td nowrap><a href="skills/plan/user-stories/SKILL.md"><samp>user-stories</samp></a></td><td>A backlog in <code>docs/STORIES.md</code> with checkable acceptance criteria, in milestones</td></tr>
<tr><td rowspan="5" valign="top"><b>Code</b></td><td nowrap><a href="skills/code/rust-gtk4/SKILL.md"><samp>rust-gtk4</samp></a></td><td>Rust 2024, <code>gtk4-rs</code>, <code>libadwaita-rs</code>: GLib main loop, async channels, state, <code>rusqlite</code> WAL migrations, borrow traps</td></tr>
<tr><td nowrap><a href="skills/code/os-integrations/SKILL.md"><samp>os-integrations</samp></a></td><td>XDG Desktop Portals, Wayland <code>gtk4-layer-shell</code> overlays, Hyprland IPC sockets, StatusNotifierItem tray, clipboard, PipeWire capture, URL schemes</td></tr>
<tr><td nowrap><a href="skills/code/performance/SKILL.md"><samp>performance</samp></a></td><td>Measure, then fix: cold start, main-loop stalls, <code>GtkListView</code> virtualization, GSK GPU rendering, <code>perf</code> &amp; flamegraphs</td></tr>
<tr><td nowrap><a href="skills/code/improve-architecture/SKILL.md"><samp>improve-architecture</samp></a></td><td>Finds hot spots as the app grows and refactors one step per commit into <code>&lt;slug&gt;-core</code>, proven unchanged</td></tr>
<tr><td nowrap><a href="skills/code/agent-cli/SKILL.md"><samp>agent-cli</samp></a></td><td>Optional: companion CLI and stdio MCP server over a Unix domain socket in <code>$XDG_RUNTIME_DIR</code></td></tr>
<tr><td rowspan="7" valign="top"><b>Design</b></td><td nowrap><a href="skills/design/ux-design/SKILL.md"><samp>ux-design</samp></a></td><td>Names, flow, surface choice (inline, popover, dialog, window), sentence-case copy, AT-SPI / Orca accessibility</td></tr>
<tr><td nowrap><a href="skills/design/linux-design/SKILL.md"><samp>linux-design</samp></a></td><td>GNOME HIG + Libadwaita + Omarchy harmony: split views, header bars, calm launch, keyboard shortcuts, live Omarchy theme &amp; rounding</td></tr>
<tr><td nowrap><a href="skills/design/design-system/SKILL.md"><samp>design-system</samp></a></td><td>CSS custom property tokens, system &amp; Omarchy live accents, Settings picker, and <code>design/DESIGN-SYSTEM.md</code></td></tr>
<tr><td nowrap><a href="skills/design/layout-grid/SKILL.md"><samp>layout-grid</samp></a></td><td>A 4 px grid with three checks: <code>grid-lint.sh</code>, runtime <code>check-layout.sh</code> probes, and <code>APP_GRID=1</code> Cairo overlay</td></tr>
<tr><td nowrap><a href="skills/design/design-kit/SKILL.md"><samp>design-kit</samp></a></td><td>Your own widget kit beyond stock Adwaita: 3-layer CSS tokens, typography, symbolic SVGs, custom chrome, and a parts gallery</td></tr>
<tr><td nowrap><a href="skills/design/design-from-app/SKILL.md"><samp>design-from-app</samp></a></td><td>Rebuilds the look of a reference app from screenshots: measures sizes, type, and palette, then compares snapshots until matched</td></tr>
<tr><td nowrap><a href="skills/design/app-icon/SKILL.md"><samp>app-icon</samp></a></td><td>Vector <code>icon/AppIcon.svg</code> + hand-tuned 16/24 px icons rendered to FreeDesktop <code>hicolor</code> with a light/dark review sheet</td></tr>
<tr><td rowspan="4" valign="top"><b>Ship</b></td><td nowrap><a href="skills/ship/build-and-verify/SKILL.md"><samp>build-and-verify</samp></a></td><td>Build, install, capture offscreen light/dark/Omarchy snapshots of every page, verify grid, inspect PNGs</td></tr>
<tr><td nowrap><a href="skills/ship/test-linux-app/SKILL.md"><samp>test-linux-app</samp></a></td><td><code>cargo test</code>, in-app <code>--selftest</code>, AT-SPI accessibility checks, and Unix-socket debug bridge</td></tr>
<tr><td nowrap><a href="skills/ship/improve-loop/SKILL.md"><samp>improve-loop</samp></a></td><td>Works through the backlog one story per commit until a milestone is done</td></tr>
<tr><td nowrap><a href="skills/ship/distribute/SKILL.md"><samp>distribute</samp></a></td><td>Stripped LTO release binary, portable <code>.tar.gz</code>, Arch / Omarchy <code>PKGBUILD</code>, Flatpak, and AppImage</td></tr>
</table>

## Why this stack

Rust + GTK 4 + Libadwaita gives Linux apps memory safety, ~40 ms native cold start, crisp Wayland HiDPI rendering, built-in AT-SPI accessibility, and adaptive split views out of the box. On **Omarchy** (Arch + Hyprland), BALA apps also watch `~/.local/state/omarchy/current/theme/colors.toml` via GIO file events (zero polling) and query `hyprctl` `decoration:rounding`, so switching desktop themes updates your running app live while staying 100% compatible with GNOME, KDE Plasma, and Sway via XDG Desktop Portals.

## Specs

Not sure what to build? [specs/](specs/) has 12 build plans for small native Linux apps: a Wayland window snapper, a window switcher, an app & file launcher, clipboard history, text snippets, a screen color picker, screenshots & markup, a PipeWire screen recorder, bar/tray system stats, a system toolbox, creator overlays, and a developer toolkit. Copy one into an empty folder and tell your agent:

```text
Build the app in specs/clipboard-history.md with BALA.
```

## Install

Pick one route per agent:

<details open>
<summary><b>Antigravity / Gemini CLI / Claude Code / Codex (Local Link)</b></summary>

```bash
./scripts/link-skills.sh
```

Links every skill into `~/.gemini/config/skills`, `~/.agents/skills`, and `~/.claude/skills`.

</details>

<details>
<summary><b>Claude Code Plugin</b></summary>

```text
/plugin marketplace add prasad8mhatre/bala
/plugin install bala@bala
```

</details>

<details>
<summary><b>Codex Plugin</b></summary>

```bash
codex plugin marketplace add prasad8mhatre/bala
codex plugin add bala@bala
```

</details>

## Requirements

- **Omarchy / Arch Linux**: `omarchy install dev-env rust` (GTK 4, Libadwaita, `gtk4-layer-shell`, `librsvg`, `imagemagick`, and `sqlite` are already installed; otherwise `pacman -S base-devel gtk4 libadwaita gtk4-layer-shell sqlite librsvg imagemagick`).
- **Fedora**: `sudo dnf install rust cargo gcc pkg-config gtk4-devel libadwaita-devel gtk4-layer-shell-devel sqlite-devel librsvg2-tools ImageMagick`
- **Ubuntu / Debian**: `sudo apt install rustc cargo build-essential pkg-config libgtk-4-dev libadwaita-1-dev libgtk4-layer-shell-dev libsqlite3-dev librsvg2-bin imagemagick gtk-4-examples`

## Credits

- Inspired directly by [BAMA: Build Any Mac App](https://github.com/daveebbelaar/bama) and [BAWA: Build Any Windows App](https://github.com/daveebbelaar/bawa) by Dave Ebbelaar, and [REA: Reverse Engineer Anything](https://github.com/morluto/rea) by morluto.
- Skill format and writing rules follow Matt Pocock's [skills](https://github.com/mattpocock/skills) and `writing-for-agents`.
- Desktop conventions draw from the [GNOME Human Interface Guidelines](https://developer.gnome.org/hig/) and [Omarchy](https://omarchy.org/).

## License

[MIT](LICENSE)
