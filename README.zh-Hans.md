# 用 Homebrew 安装 PWE 的 app

[English](README.md)

[Paradise Production · 天域文创](https://github.com/kenshinice-ai) 的 Mac app。

| App | 做什么 | 需要 |
|---|---|---|
| [PWE Monitor](https://github.com/kenshinice-ai/pwemacmonitor) | 菜单栏里的硬件监控 | macOS 14 或更新，Apple 芯片 |
| [PWE AI Bar](https://github.com/kenshinice-ai/pwe-ai-bar) | 菜单栏里的 AI 编码工具额度表 | macOS 13 或更新，Apple 芯片 |
| [PWE Lumen Bar](https://github.com/kenshinice-ai/pwe-lumen-bar) | 菜单栏里的显示器控制：亮度、分辨率、旋转、熄屏 | macOS 26 或更新，Apple 芯片 |
| [PWE Screen Encore](https://pwestudio.site/screenencore/) | 把 2014–2020 年的 27 英寸 5K iMac 当外接显示器 | macOS 14 或更新；iMac 上 macOS 11 或更新；一根雷雳线连接两台 Mac |

## 安装

```bash
brew install --cask kenshinice-ai/tap/pwe-mac-monitor
brew install --cask kenshinice-ai/tap/pwe-ai-bar
brew install --cask kenshinice-ai/tap/pwe-lumen-bar
brew install --cask kenshinice-ai/tap/pwe-screen-encore
```

照上面写全名。这样不用先运行 `brew tap`，Homebrew 也只信任你装的这一个 app。

## 更新

```bash
brew update && brew upgrade
```

PWE Monitor、PWE AI Bar 和 PWE Lumen Bar 也可以自己更新。已经是最新版的，Homebrew 不会动它。

## 卸载

```bash
brew uninstall --cask pwe-mac-monitor
```

加上 `--zap`，会连 app 的设置和缓存一起删掉。

有两个 app 要先做一步：

- **PWE AI Bar：** 装过会话事件的话，打开**设置**，在**会话事件**一行点**移除**。Homebrew 不会改你的 Claude Code 设置。
- **PWE Lumen Bar：** 把熄掉的屏都点亮。强制开启过 HiDPI 的话，对那块屏点**移除 HiDPI 覆盖…**。Homebrew 不会动那些文件。

## 遇到问题

到对应 app 的仓库开 issue，链接在上面的表里。
