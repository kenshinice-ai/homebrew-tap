# PWE apps on Homebrew

[简体中文](README.zh-Hans.md)

Mac apps from [Paradise Production · 天域文创](https://github.com/kenshinice-ai).

| App | What it does | Needs |
|---|---|---|
| [PWE Monitor](https://github.com/kenshinice-ai/pwemacmonitor) | Hardware monitor in the menu bar | macOS 14 or later, Apple Silicon |
| [PWE AI Bar](https://github.com/kenshinice-ai/pwe-ai-bar) | Quota meter for AI coding tools, in the menu bar | macOS 13 or later, Apple Silicon |
| [PWE Lumen Bar](https://github.com/kenshinice-ai/pwe-lumen-bar) | Display controls in the menu bar: brightness, resolution, rotation, turning a display off | macOS 26 or later, Apple Silicon |
| [PWE Screen Encore](https://pwestudio.site/screenencore/) | Use a 2014–2020 27-inch 5K iMac as an external display | macOS 14 or later; macOS 11 or later on the iMac; a Thunderbolt cable between them |

## Install

```bash
brew install --cask kenshinice-ai/tap/pwe-mac-monitor
brew install --cask kenshinice-ai/tap/pwe-ai-bar
brew install --cask kenshinice-ai/tap/pwe-lumen-bar
brew install --cask kenshinice-ai/tap/pwe-screen-encore
```

Use the full name, as above. You do not need `brew tap` first, and Homebrew then trusts that one app
and nothing else here.

## Update

```bash
brew update && brew upgrade
```

PWE Monitor, PWE AI Bar and PWE Lumen Bar can also update themselves. Homebrew leaves a copy alone when it is already
up to date.

## Uninstall

```bash
brew uninstall --cask pwe-mac-monitor
```

Add `--zap` to remove the app's settings and caches too.

Two apps need a step first:

- **PWE AI Bar:** if you turned on session events, open **Settings**, find **Session events** and choose
  **Remove**. Homebrew does not edit your Claude Code settings.
- **PWE Lumen Bar:** turn every display back on. If you forced HiDPI on a display, choose **Remove the HiDPI
  override…** for it. Homebrew does not touch those files.

## Help

Open an issue in the app's own repository, linked in the table.

## For maintainers

- `pwe-mac-monitor.rb` and `pwe-ai-bar.rb` are copied here by each app's release script. Change the copy in
  the app's repository too, or the next release overwrites your edit.
- `pwe-lumen-bar.rb` and `pwe-screen-encore.rb` live only here. After a release, change `version` and
  `sha256` by hand.
- `scripts/check-casks.py` compares every cask with its GitHub release. It runs on each push and once a day.
