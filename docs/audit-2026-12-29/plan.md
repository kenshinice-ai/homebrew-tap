# homebrew-tap 审计和方案（2026-12-29）

结论：现在能装，两个自家发布的清单版本和校验和都对。要先修的是一处会给用户留下报错的卸载，和一处已经过期的升级说明。

依据是代码、GitHub 记录和 Homebrew 的官方文档与源码。没有在 Mac 上跑过 `brew`。

## 进度（2026-12-29，都在单独的分支上，main 没动）

| 条目 | 状态 |
|---|---|
| 1、2、7 | 本仓库的两份清单改好了。同样的改动要进 AI Bar 和 Monitor 仓库，由那两个仓库的会话套补丁。 |
| 2（Monitor 的 README） | 没改，归 Monitor 的审计。 |
| 3、6 | 中英文 README 写好了。 |
| 4 | 两个自动检查写好了。Linux 那个在云端试跑过，Mac 那个没有跑过。 |
| 5 | 清单和 README 写好了（Lee 12-29 定：加，先留本地）。没有在 Mac 上试装过，步骤在 `HANDOFF.md`。 |
| 8 | 没做。仓库简介在 GitHub 设置里，LICENSE 是法律文件，都等 Lee 定。 |

> ⚠️ 先把补丁套进 AI Bar 和 Monitor 仓库，再发它们的下一版。
> 不套的话，发版脚本会用旧清单盖掉这里的改动。
> 原因：脚本把各自仓库里的清单整份复制过来。

下面是审计时的原文，「现状」指改之前。

![发布链路](distribution.svg)

![用户路径](user-path.svg)

## 问题一览

| # | 角度 | 问题 | 级别 | 负责人 |
|---|---|---|---|---|
| 1 | 用户 | 用 `--zap` 卸载 AI Bar 后，Claude Code 每次事件都会报错 | 高 | AI Bar 仓库 + 本仓库 |
| 2 | 两者 | 清单注释写「普通的 `brew upgrade` 不会动它」，Homebrew 6 起不成立 | 高 | Monitor、AI Bar 仓库 + 本仓库 |
| 3 | 用户 | README 漏了 Screen Encore，没写系统要求、升级、卸载 | 中 | 本仓库 |
| 4 | 维护者 | 没有任何自动检查 | 中 | 本仓库 |
| 5 | 用户 | Lumen Bar 不能用 Homebrew 装 | 中，要 Lee 定 | Lumen Bar 仓库 + 本仓库 |
| 6 | 维护者 | 同一份清单存在两处，改这里会被下次发版盖掉 | 中 | 写进 README |
| 7 | 用户 | AI Bar 的 `zap` 漏了自动更新的缓存文件夹 | 低 | AI Bar 仓库 + 本仓库 |
| 8 | 维护者 | 没有 LICENSE；仓库简介过期 | 低 | Lee（GitHub 设置） |

## 1. `--zap` 卸载 AI Bar 会弄坏 Claude Code 的钩子

现状：

- AI Bar 可以在 `~/.claude/settings.json` 里加三条钩子，都指向 `~/.cache/pwe-ai-bar/pwe-ai-bar-hook.sh`（`HookProvider.swift`）。
- 清单的 `zap` 会删掉整个 `~/.cache/pwe-ai-bar`，但有意不碰 `settings.json`。
- 所以脚本没了，三条钩子还在。我用一个不存在的脚本路径跑了同样的命令：退出码 127，「No such file or directory」。Claude Code 界面上会怎么显示，没有实测。
- 只影响装过钩子、又没先在设置里移除的人。不带 `--zap` 的卸载没有这个问题：脚本还在，会安静地退出。

方案：

1. 在 `pwe-ai-bar` 的 `Casks/pwe-ai-bar.rb` 里，把 `"~/.cache/pwe-ai-bar"` 换成它里面的 `events`、`events.jsonl` 和 `event-state.json`。留下脚本，钩子就不会报错。
2. 加一段安装说明：

   ```ruby
   caveats <<~EOS
     If you turned on session events, remove them before uninstalling:
     PWE AI Bar > Settings > Session events > Remove.
   EOS
   ```
3. 把同样的改动写进本仓库，不必等下次发版。

更彻底的做法是给 AI Bar 加一个 `--remove-hooks` 命令，让 `uninstall` 自动调用。它要改 app，放到以后。

## 2. 升级说明过期

现状：

- 两个清单都标了 `auto_updates true`。Monitor 清单的注释写「`brew upgrade` leaves the app alone unless --greedy」，Monitor 的 README 也这样写。
- Homebrew 6.0.0（2026-06-11）起，普通的 `brew upgrade` 会比较 app 自己的版本号，旧了就升级，新了或一样就跳过。
- 对用户是好事：不用 `--greedy` 也能升级。Homebrew 6 还会把升级时关掉的 app 重新打开。

> ⚠️ 验证 AI Bar 自动更新之前，不要在那台 Mac 上运行 `brew upgrade`。
> 运行了，Homebrew 会先把 1.7.0 升到 1.7.1，这次验证就做不成。
> 原因：普通的 `brew upgrade` 现在也会升级自带更新的 app。

方案：

1. 把 Monitor 清单的注释改成：「`brew upgrade` compares the app's own version and only upgrades a copy that is older than this cask.」
2. 把 Monitor 中英文 README 里的 `--greedy` 去掉。这一条交给 Monitor 的审计。

## 3. README

现状：

- 表里只有 AI Bar 和 Mac Monitor。Screen Encore 在 10-20 撤回时从表里删掉，10-28 回来时没有加回去。
- 开头写「formulae and casks」，实际只有 cask。
- 第一步教人 `brew tap`。Homebrew 6 起，只 `tap` 不信任，再用短名字安装会被拒绝。直接用全名安装，一条命令就够，也只信任那一个 app。
- 没有系统要求。Screen Encore 要两台 Mac，尤其需要先说。
- 没有中文。两个 app 自己的仓库都有中文 README。

方案：换成下面的内容，再配一份 `README.zh-Hans.md`。

```markdown
# PWE apps on Homebrew

| App | What it does | Needs | Install |
|---|---|---|---|
| PWE Monitor | Hardware monitor in the menu bar | macOS 14+, Apple Silicon | `brew install --cask kenshinice-ai/tap/pwe-mac-monitor` |
| PWE AI Bar | Quota meter for AI coding tools | macOS 13+, Apple Silicon | `brew install --cask kenshinice-ai/tap/pwe-ai-bar` |
| PWE Screen Encore | Use a 27-inch 5K iMac as a display | macOS 14+; macOS 11+ on the iMac; a Thunderbolt cable | `brew install --cask kenshinice-ai/tap/pwe-screen-encore` |

Use the full name, as above. Homebrew then trusts that one app and nothing else in this tap.

**Update:** `brew update && brew upgrade`. PWE Monitor and PWE AI Bar can also update themselves.

**Uninstall:** `brew uninstall --cask pwe-ai-bar`. Add `--zap` to remove settings and caches too.
In PWE AI Bar, first remove session events in Settings.

**Problems:** open an issue in the app's own repository.

Maintainers: `pwe-mac-monitor.rb` and `pwe-ai-bar.rb` are copied here by each app's release script.
Change them in the app's repository first, or the next release overwrites your edit.
```

## 4. 自动检查

现状：仓库没有 GitHub Actions。发版脚本直接推到 main，写错了要等用户安装失败才知道。这次的版本和校验和是我手工对的：

| 清单 | 清单版本 | 最新发布 | 校验和 |
|---|---|---|---|
| pwe-mac-monitor | 1.9.1 | 1.9.1 | 一致 |
| pwe-ai-bar | 1.7.1 | 1.7.1 | 一致 |
| pwe-screen-encore | 1.1.1 | 没核对，下载仓库不在这次范围内 | 没核对 |

方案，分两层：

1. **每次推送和每天一次，在 Linux 上：** 读每个清单的版本和校验和，和 GitHub 发布记录对。不一致就失败，GitHub 会发邮件。它也能抓到「app 发了新版，清单没跟上」。
2. **每周一次和收到改清单的 PR 时，在 Mac 上：** `brew style` 和 `brew audit --cask --online`。它会核对签名、最低系统版本和下载地址。

不把 Mac 检查放在每次推送上，所以发版脚本的直接推送不会触发它，要等下一次周检：12-17 和 12-22，另外两个仓库各有一次因为 15 分钟没排到 Mac 机器而显示失败。

## 5. Lumen Bar 要不要进 Homebrew（Lee 定）

结果：Lee 2026-12-29 定了加。清单在 `Casks/pwe-lumen-bar.rb`，安装时会提醒：卸载前点亮所有屏，移除强制 HiDPI。

Lumen Bar 仓库没有一键发版脚本，所以清单只放在本仓库。每次发版后，手工改 `version` 和 `sha256`；忘了改，每天的检查会失败。

现状：Lumen Bar 1.2.2 已签名、公证，也有 GitHub 发布和自动更新，条件都够。仓库里没有写为什么不在 Homebrew 里。

合并前要在 Mac 上试装一次，步骤在 `HANDOFF.md`。

## 6. 同一份清单存在两处

现状：Monitor 和 AI Bar 的清单以各自仓库的 `Casks/` 为准，发版脚本去掉开头的注释后整份复制过来。今天两边一致。Screen Encore 和 Lumen Bar 只有本仓库这一份，更新都是单独提交的。

方案：不合并，写清楚就够。README 末尾那两句说明，加第 4 条的每日核对。

## 7. AI Bar 的 `zap` 漏了一个文件夹

1.7.0 起 AI Bar 用 Sparkle 自动更新。Sparkle 把下载的更新放在 `~/Library/Caches/com.paradiseproduction.pweaibar/`，清单里只有 `~/Library/Caches/PWE AI Bar`。Monitor 的清单没有漏。

方案：加上 `"~/Library/Caches/com.paradiseproduction.pweaibar"`，和第 1 条一起改。

## 8. 仓库设置

1. 加一份 LICENSE。其他四个仓库都有。
2. 仓库简介改成列出全部 app，并把旧名 PWE MAC MONITOR 改成 PWE Monitor。

## 建议顺序

1. 第 1、2、7 条一起改，AI Bar、Monitor 和本仓库各一个小提交。
2. 第 3、6 条改 README。
3. 第 4 条加检查。
4. Lee 定第 5 条。
5. 第 8 条由 Lee 在 GitHub 设置里点。

## 依据

- Homebrew 6.0.0 发布说明（2026-06-11）：信任机制、`auto_updates` 的升级、升级后重新打开 app。
- Homebrew 文档 FAQ「How does `brew upgrade` handle apps that update themselves?」和 Tap Trust（2026-10-25 版），以及源码 `cask/auto_updates.rb`。
- Sparkle 源码 `SPULocalCacheDirectory.m`：缓存文件夹的位置。
- 本仓库 `a042fda`，`pwe-ai-bar` `1f05d60`，`pwemacmonitor` `f9828c2`，`pwe-lumen-bar` `fe0410e`。
