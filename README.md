<p align="center">
  <img src="assets/icon.png" width="160" alt="TESSA app icon">
</p>

<h1 align="center">TESSA</h1>

<p align="center">
  <b>A desktop HUD and notch alerts for macOS — for people who work with AI coding agents.</b><br>
  System stats, power, dev status and your next meeting on the desktop. A tap in the notch when Claude Code needs you.
</p>

<p align="center">
  <a href="https://github.com/Anandu-tr/tessa/releases/latest"><img src="https://img.shields.io/github/v/release/Anandu-tr/tessa?style=flat-square&label=download" alt="Latest release"></a>
  <a href="https://github.com/Anandu-tr/tessa/releases"><img src="https://img.shields.io/github/downloads/Anandu-tr/tessa/total?style=flat-square" alt="Total downloads"></a>
  <img src="https://img.shields.io/badge/macOS-15%2B-black?style=flat-square&logo=apple" alt="macOS 15 or later">
  <img src="https://img.shields.io/badge/price-free-2ea44f?style=flat-square" alt="Free">
</p>

<p align="center">
  <a href="https://github.com/Anandu-tr/tessa/releases/latest"><b>⬇ Download TESSA for macOS</b></a>
</p>

<p align="center">
  <img src="assets/hero-island.gif" width="860" alt="TESSA notch island alert: an agent needs you">
</p>

<p align="center">
  <img src="assets/desktop.png" width="860" alt="TESSA desktop widgets: clock, system monitor, power and thermal, agent sessions">
</p>

TESSA (*Tracks Every Session, Signal & Alert*) is a free macOS app that turns your desktop into a quiet heads-up
display. Widgets sit on the desktop layer, under your windows: a clock with time zones, CPU / GPU / memory /
network, power in watts with temperatures and fans, top processes, git and CI status, a focus timer and your next
meeting. When a coding agent — Claude Code, Codex, Gemini CLI, Cursor or Copilot — needs you or finishes, the notch
opens into an island alert with an animation and sound you choose.

Everything runs on your Mac. No account, no analytics, no tracking.

> [!NOTE]
> **About this repository.** This repository holds TESSA's releases only; the source code is private.
> Report bugs in [Issues](https://github.com/Anandu-tr/tessa/issues). The only official download is
> [Releases](https://github.com/Anandu-tr/tessa/releases) on this page — every release lists a SHA-256 checksum.
> The *Source code* archives GitHub adds to each release contain only this README.

## Install

**Requirements:** macOS 15 Sequoia or later.

### Homebrew

```sh
brew tap anandu-tr/tessa https://github.com/Anandu-tr/tessa
brew trust anandu-tr/tessa
brew install --cask anandu-tr/tessa/tessa
```

On the first launch macOS blocks the app once: choose **Open Anyway** in System Settings → Privacy & Security, or run `xattr -dr com.apple.quarantine /Applications/TESSA.app`.

Update from inside TESSA (see below), or with `brew upgrade --cask --greedy tessa`; remove with `brew uninstall --cask tessa` (add `--zap` to also delete its settings).

### Manual

1. Download `TESSA-<version>.zip` from the [latest release](https://github.com/Anandu-tr/tessa/releases/latest).
2. Unzip it and move **TESSA.app** to **Applications**.
3. Before the first launch, run `xattr -dr com.apple.quarantine /Applications/TESSA.app`
   (or open it and choose **Open Anyway** in Privacy & Security).

**Check your download (optional):** `shasum -a 256 TESSA-<version>.zip` must match the `.sha256` file in the release.

## Features

### Desktop widgets
Place, size and stack widgets anywhere on each display; every monitor keeps its own layout.

- **Clock** with time zones and alignment options
- **System** — CPU, GPU, memory, disk and network, with history
- **Power & thermal** — whole-Mac watts with a CPU / GPU / Neural Engine split, temperatures, fans, battery health
- **Top processes** — by CPU or memory
- **Dev** — git branches and changes, open ports, connected devices, GitHub Actions status, long terminal tasks
- **Status** — online / offline, Wi-Fi or Ethernet, VPN, Docker containers
- **Focus** — time at the Mac since your last break, and your day at a glance
- **Next meeting** — from your calendar

<p align="center"><img src="assets/widgets.png" width="720" alt="TESSA widget gallery"></p>

### Notch island alerts
When an agent needs you, finishes or fails, the notch opens into an island. Alerts also cover long terminal
commands, meetings starting soon, breaks, a hot Mac, low battery, memory or disk, and late nights.

- Choose the island, a full-screen animation, or both, for each alert
- Animations: pixel characters, glows, embers, fireflies, confetti — or your own GIF, APNG or Lottie file
- Sounds cued to moments in the animation
- Quiet during meetings and screen sharing; respects Reduce motion

### AI coding agents
- Live sessions for **Claude Code**, **Codex**, **Gemini CLI**, **Cursor** and **Copilot**: working, waiting for you, done
- Tokens used today and how close each Claude Code session is to auto-compact
- Long terminal commands (zsh) — tells you when a build or test run finishes

## Privacy

TESSA works entirely on your Mac. It has no account, sends no analytics and never uploads anything.

| It reads | Why |
|---|---|
| Calendar (with your permission) | Shows your next meeting and keeps alerts quiet while you're in one |
| Accessibility (optional) | Tells editor windows apart, so an alert doesn't interrupt the window you're working in |
| Agent hooks and session logs on this Mac | Session states, token counts and context use — numbers only, never message text |
| A line in `~/.zshrc` (only if you connect the terminal) | Notices when a long command finishes |

The only network requests are ones you turn on: the update check (this repository's releases) and GitHub Actions
status through your own `gh` login.

## FAQ

<details>
<summary><b>Is it really free?</b></summary>

Yes. No trial, no account, no ads.
</details>

<details>
<summary><b>Does it slow my Mac down?</b></summary>

No. Widgets update every few seconds, and the costly readings (watts, processes) only run while a widget showing
them is on screen.
</details>

<details>
<summary><b>How do I update?</b></summary>

**Settings → Backup & about → Check now** looks at this repository's releases. From 1.0.1, **Install** downloads
the new version, checks its signature, replaces the app and reopens it; your settings stay. Nothing is installed
without your click. Version 1.0.0 opens the release page instead.
</details>

<details>
<summary><b>How do I uninstall?</b></summary>

In TESSA's settings, disconnect agents and the terminal first, so nothing is left calling it. Then quit TESSA and
move it to the Bin. Settings are in `~/Library/Application Support/TESSA`.
</details>

## Feedback

Found a bug or have an idea? [Open an issue](https://github.com/Anandu-tr/tessa/issues/new/choose).

## Credits

Characters from *Pixel Adventure* by Pixel Frog (CC0) · [Lottie](https://github.com/airbnb/lottie-ios) by Airbnb
(Apache 2.0) · Onest and JetBrains Mono fonts (SIL Open Font License 1.1).

## License

TESSA is free to download and use, for personal or work use. See [LICENSE](LICENSE). Provided as is, without
warranty.

© 2026 Anandu
