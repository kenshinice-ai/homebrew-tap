# PWE apps on Homebrew

[简体中文](README.zh-Hans.md)

Mac apps from [Paradise Production · 天域文创](https://github.com/kenshinice-ai).

| App | What it does | Needs |
|---|---|---|
| [PWE Monitor](https://github.com/kenshinice-ai/pwemacmonitor) | Hardware monitor in the menu bar | macOS 14 or later, Apple Silicon |
| [PWE AI Bar](https://github.com/kenshinice-ai/pwe-ai-bar) | Quota meter for AI coding tools, in the menu bar | macOS 13 or later, Apple Silicon |
| [PWE Screen Encore](https://pwestudio.site/screenencore/) | Use a 2014–2020 27-inch 5K iMac as an external display | macOS 14 or later; macOS 11 or later on the iMac; a Thunderbolt cable between them |

## Install

```bash
brew install --cask kenshinice-ai/tap/pwe-mac-monitor
brew install --cask kenshinice-ai/tap/pwe-ai-bar
brew install --cask kenshinice-ai/tap/pwe-screen-encore
```

Use the full name, as above. You do not need `brew tap` first, and Homebrew then trusts that one app
and nothing else here.

## Update

```bash
brew update && brew upgrade
```

PWE Monitor and PWE AI Bar can also update themselves. Homebrew leaves a copy alone when it is already
up to date.

## Uninstall

```bash
brew uninstall --cask pwe-mac-monitor
```

Add `--zap` to remove the app's settings and caches too.

If you turned on session events in PWE AI Bar, first open its **Settings**, find **Session events** and
choose **Remove**. Homebrew does not edit your Claude Code settings.

## Help

Open an issue in the app's own repository, linked in the table.

## For maintainers

- `pwe-mac-monitor.rb` and `pwe-ai-bar.rb` are copied here by each app's release script. Change the copy in
  the app's repository too, or the next release overwrites your edit.
- `pwe-screen-encore.rb` lives only here.
- `scripts/check-casks.py` compares every cask with its GitHub release. It runs on each push and once a day.
