# homebrew-tap · 交接（2026-12-29）

改动都在分支 `claude/project-thread-45v4q2`。用户从 main 安装，所以合并之前，用户看到的什么都没变。

审计和理由在 `docs/audit-2026-12-29/plan.md`。这里只写改了什么、怎么试、怎么合并。

## 等 Lee

- **[动手] 在 Mac 上试装 Lumen Bar** — 照下面「在 Mac 上试」第 5 到 7 步 · 推荐：试过再合并 · 不试则不知道用 Homebrew 卸载时，熄掉的屏会不会亮回来 · 自 2026-12-29
- **[决定] 合并到 main** — 照下面「合并」· 推荐：试装通过后合并 · 不合并则用户看不到这些改动 · 自 2026-12-29
- **[决定] 要不要加 LICENSE** — 其他四个仓库是 MIT 加品牌保留，本仓库没有 · 推荐：照样加一份 · 不加则别人没有得到使用这些文件的许可 · 自 2026-12-29
- **[动手] 改 GitHub 上的仓库简介** — 现在只写了两个 app，还用旧名 PWE MAC MONITOR · 推荐改成：`Homebrew casks for PWE's Mac apps: PWE Monitor, PWE AI Bar, PWE Lumen Bar and PWE Screen Encore.` · 自 2026-12-29

## 改了什么

一件事一个提交。不要哪一件，就对那个提交运行 `git revert`。

| 提交标题 | 改动 | 试过没有 |
|---|---|---|
| Keep the hook script when AI Bar is zapped | `--zap` 留下钩子脚本，Claude Code 里剩下的钩子不会报错；多清一个更新缓存；安装时提醒先移除会话事件 | Ruby 语法通过。没有在 Mac 上装过 |
| Say what brew upgrade does to self-updating apps | 只改 Monitor 清单里的注释 | 不影响行为 |
| Check casks against their releases | 每次推到 main 和每天一次，核对版本和校验和；每周一次在 Mac 上运行 `brew style` 和 `brew audit` | 核对脚本试跑过：AI Bar、Monitor、Lumen Bar 通过，Screen Encore 在云端读不到。两个工作流都没有运行过 |
| Rewrite the README, in English and Chinese | 列全 app、系统要求、更新、卸载 | 命令没有在 Mac 上跑过 |
| Add pwe-lumen-bar 1.2.2 | 新清单，加 README 里的几行 | 校验和与 GitHub 一致。没有试装过 |
| Audit, plan and handoff | 审计、两张图、本文件 | – |

## 在 Mac 上试

负责人：Mac 上的会话做第 1 到 4 步和第 8 步，Lee 做第 5 到 7 步。需要 macOS 26 或更新、Homebrew 6 或更新。

> ⚠️ 如果这台 Mac 的 PWE AI Bar 还是 1.7.0，不要运行 `brew upgrade`。
> 运行了，Homebrew 会把它升到 1.7.1，AI Bar 自己更新的验证就做不成。
> 原因：Homebrew 6 起，普通的 `brew upgrade` 也升级自带更新的 app。

1. 运行 `git clone -b claude/project-thread-45v4q2 https://github.com/kenshinice-ai/homebrew-tap.git ~/pwe-tap-trial`，再 `cd ~/pwe-tap-trial`。
   期望：`ls Casks` 列出四个 `.rb`。
2. 运行 `python3 scripts/check-casks.py`。
   期望：四行都是 `✓`。
3. 运行 `brew style Casks/*.rb`。
   期望：最后一行有 `no offenses detected`。
4. 建一个临时的 tap，在里面审计：
   ```bash
   brew tap-new --no-git pwe/trial
   cp Casks/*.rb "$(brew --repository pwe/trial)/Casks/"
   brew trust --tap pwe/trial
   brew audit --cask --online --tap pwe/trial
   ```
   期望：没有以 `error` 或 `*` 开头的行。
   如果有，把整段输出贴给写清单的会话。
5. 退出 PWE Lumen Bar，把它从「应用程序」移到桌面。运行 `brew install --cask pwe/trial/pwe-lumen-bar`。
   期望：终端里出现「Before you uninstall」提醒；app 能打开，「关于」写 1.2.2。
6. 接一块外接屏。在 Lumen Bar 里熄掉外接的那块，再运行 `brew uninstall --cask pwe-lumen-bar`。
   期望：约 10 秒内，外接屏自己亮回来。

   > ⚠️ 熄外接的那块，留着内建屏。
   > 熄了内建屏又没亮回来，你可能看不到画面。
   > 原因：从 Homebrew 退出时，点亮的步骤还没有验证过。
7. 如果外接屏没亮，打开桌面上的 PWE Lumen Bar，在它的菜单里点亮。然后告诉写清单的会话「没亮」，先不要合并。
   期望：外接屏恢复画面。
8. 运行 `brew untap pwe/trial`，删掉 `~/pwe-tap-trial`，把桌面上的 app 移回「应用程序」。
   期望：`brew tap` 的输出里没有 `pwe/trial`。

## 合并

负责人：Lee 点头后，Mac 上的会话做。

1. 在本仓库运行 `git fetch origin && git switch main && git pull --ff-only`。
   期望：`git status` 写 `up to date with 'origin/main'`。
2. 运行 `git merge --no-ff origin/claude/project-thread-45v4q2`。
   期望：没有冲突。如果 `Casks/` 冲突，说明期间发过新版：保留 main 的 `version` 和 `sha256`，其余用分支的。
3. 运行 `python3 scripts/check-casks.py`。
   期望：四行都是 `✓`。
4. 运行 `git push origin main`。
   期望：GitHub 的 Actions 页面里，「Check casks」变绿。
5. 在 Actions 页面手动运行一次「Homebrew audit」。
   期望：变绿。如果写 `not acquired by Runner`，是没排到 Mac 机器，过一会儿重跑。

回滚：运行 `git revert -m 1 <合并提交>`，再 `git push origin main`。期望：`git diff <合并提交>^1 HEAD` 没有输出。

> ⚠️ AI Bar 和 Monitor 发下一版之前，先把同样的改动放进它们自己仓库的 `Casks/`。
> 不放的话，发版脚本会用旧清单盖掉这里的改动。
> 原因：脚本把各自仓库里的清单整份复制过来。
> 2026-12-29 已请那两个仓库的会话套补丁；套好没有，看它们的 HANDOFF。

## 以后每次发 Lumen Bar

Lumen Bar 没有一键发版脚本，清单要手工改。负责人：发版的会话。

1. GitHub release 发出后，把 `Casks/pwe-lumen-bar.rb` 的 `version` 和 `sha256` 改成新的。`sha256` 取自 release 里的 `SHA256SUMS.txt`。
2. 运行 `python3 scripts/check-casks.py pwe-lumen-bar`。
   期望：`✓ pwe-lumen-bar`。
3. 提交并推到 main。
   期望：「Check casks」变绿。

## 贴给 Mac 上的会话

```text
homebrew-tap 有一个分支 claude/project-thread-45v4q2，等着在这台 Mac 上试。
先读那个分支里的 HANDOFF.md，照「在 Mac 上试」做第 1 到 4 步，把每一步的输出给我看。
第 5 到 7 步要动屏幕，我自己来，你把命令备好，一步一步告诉我。
不要运行 brew upgrade。不要合并，也不要推送，等我说「合并」。
```
