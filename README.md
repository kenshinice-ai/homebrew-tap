# kenshinice-ai/homebrew-tap

Homebrew formulae and casks from [Paradise Production · 天域文创](https://github.com/kenshinice-ai).

```bash
brew tap kenshinice-ai/tap
```

## Casks

| Cask | Description |
|---|---|
| [`pwe-ai-bar`](Casks/pwe-ai-bar.rb) | Menu-bar quota meter and sentinel for AI coding tools — [source](https://github.com/kenshinice-ai/pwe-ai-bar) |
| [`pwe-lumen-bar`](Casks/pwe-lumen-bar.rb) | Menu-bar controls for each display: brightness, resolution, rotation, turning a display off. macOS 26 or later — [source](https://github.com/kenshinice-ai/pwe-lumen-bar) |
| [`pwe-mac-monitor`](Casks/pwe-mac-monitor.rb) | Menu-bar hardware monitor for Apple Silicon Macs — [source](https://github.com/kenshinice-ai/pwemacmonitor) |

```bash
brew install --cask kenshinice-ai/tap/pwe-mac-monitor
```

If the app is already in your Applications folder from a direct download, add `--adopt`.

Before you uninstall PWE Lumen Bar, turn every display back on. If you forced HiDPI on a display, remove
it in **Settings › Displays** first. Homebrew does not touch those files.
