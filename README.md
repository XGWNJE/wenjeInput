# wenjeInput

![Windows](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D6?style=flat-square)
![AutoHotkey v2](https://img.shields.io/badge/AutoHotkey-v2.0%2B-334455?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

一个面向 **IDE、AI Agent 与终端** 多场景的 AutoHotkey v2 输入规则脚本——中文照常打，写代码和路径时再也不用频繁切输入法。

## 为什么做它

用中文和 AI Agent 对话、写 Markdown 或在编辑器里改代码时，经常刚打完一段中文，紧接着敲 `/`、`()`、`[]`、`""` 或 `` ` ``，结果蹦出来 `、`、`（）`、`“”`、`·`。来回切中英文很打断思路；而切到终端敲命令时，忘记切回英文更是直接报错。

`wenjeInput` 按窗口场景自动分流，只在该管的地方出手，不影响你在微信、浏览器里正常打中文标点。

## 核心体验

- **写代码与对 Agent 说话互不打架**：在 Antigravity、VS Code、Cursor、JetBrains 全家桶、Claude / ChatGPT 桌面端、Obsidian 等 40+ 款开发与写作工具里，中文照常输入，高频符号 `( ) [ ] { } " ' ` : ; / \ < > | ~ ^` 强制输出英文半角。
- **常用代码块顺手展开**：在 IDE 与写作分组里输入 `;cb`、`;sh`、`;ps`、`;py`、`;js`、`;ts`、`;json` 或 `;md`，直接展开对应的 Markdown 代码块或待办复选框。
- **进终端自动省心**：切入 Windows Terminal、pwsh、cmd、Git Bash、Xshell 等终端时，自动尝试切回英文输入状态，并用半角符号规则双保险兜底。
- **日常软件零打扰**：浏览器、即时通讯和普通文档不在规则组内，顿号 `、` 和中文引号原样保留。

## 快速开始

### 1. 安装运行环境

```powershell
winget install --id AutoHotkey.AutoHotkey --exact
```

### 2. 配置开机自启（推荐）

如果你的 IDE 或终端以管理员权限运行，普通权限脚本会被 Windows 权限隔离（UIPI）拦截。推荐以**管理员身份**打开终端，在仓库根目录运行一次自启脚本，注册最高权限计划任务（以后开机静默启动，不弹 UAC 确认框）：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup-autostart.ps1
```

> 仅需临时试用时，可直接右键用管理员权限运行 [wenjeInput.ahk](./wenjeInput.ahk)；如需取消自启，执行 `.\scripts\setup-autostart.ps1 -Uninstall`。

## 日常控制与扩展

- `Ctrl + Alt + R`：修改脚本后一键重载
- `Ctrl + Alt + P`：临时暂停 / 恢复所有规则
- `Ctrl + Alt + I`：弹窗查看当前活动窗口的进程名（方便把新软件加进 [wenjeInput.ahk](./wenjeInput.ahk) 顶部的数组里）

## 了解更多

- [完整规则与支持应用清单](./wenjeInput.ahk)
- [开机自启与卸载脚本](./scripts/setup-autostart.ps1)
- [实战经验与排障路径](./docs/EXPERIENCE.md)（包含中文输入法钩子、UIPI 权限隔离与重载失效等常见坑的解法）
