# wenjeInput

面向 **IDE、AI Agent 与终端** 多场景的 AutoHotkey v2 输入规则脚本——中文照常打，写代码和路径时不再频繁切输入法。

![Platform](https://img.shields.io/badge/platform-Windows%2010%2F11-475569?style=flat-square)
![AutoHotkey](https://img.shields.io/badge/AutoHotkey-v2.0%2B-334455?style=flat-square)
[![English](https://img.shields.io/badge/lang-English-2563eb?style=flat-square)](README.en.md)

用中文和 AI Agent 对话、写 Markdown 或改代码时，刚打完一段中文紧接着敲 `/`、`()`、`[]`、`""` 或 `` ` ``，经常蹦出 `、`、`（）`、`“”`、`·`；切到终端忘了切英文更是直接报错。`wenjeInput` 按窗口进程自动分流，只在该管的地方出手，日常在浏览器、微信里打字不受影响。

- **开发与写作软件（40+ 款预设）**：在 Antigravity、VS Code、Cursor、JetBrains 全家桶、Claude / ChatGPT 桌面端、Obsidian 等窗口中保留中文输入，将 `( ) [ ] { } " ' ` : ; / \ < > | ~ ^` 强制输出为英文半角。
- **终端与 SSH 客户端（20+ 款预设）**：切入 Windows Terminal、pwsh、cmd、Git Bash、Xshell 等窗口时自动尝试切回英文输入状态，并用半角符号规则兜底。
- **代码块快捷短语**：在 IDE 与写作窗口输入 `;cb`、`;sh`、`;ps`、`;py`、`;js`、`;ts`、`;json` 或 `;md`，直接展开对应的 Markdown 代码块或待办复选框 `- [ ] `。

## 安装与使用

### 1. 安装 AutoHotkey v2

```powershell
winget install --id AutoHotkey.AutoHotkey --exact
```

### 2. 配置开机自启（推荐）

如果你的 IDE 或终端以管理员权限运行，普通权限脚本会被 Windows 权限隔离（UIPI）拦截。以**管理员身份**打开终端，在仓库根目录执行自启脚本，注册最高权限计划任务（开机静默启动，不弹 UAC 框）：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup-autostart.ps1
```

> 仅临时试用可直接右键以管理员身份运行 [wenjeInput.ahk](wenjeInput.ahk)；取消自启执行 `.\scripts\setup-autostart.ps1 -Uninstall`。

### 3. 日常控制快捷键

- `Ctrl + Alt + R`：修改脚本后一键重载
- `Ctrl + Alt + P`：临时暂停 / 恢复所有规则
- `Ctrl + Alt + I`：弹窗查看当前活动窗口的进程名（方便把新软件加进 [wenjeInput.ahk](wenjeInput.ahk) 顶部数组）

## 了解更多

- [完整规则与支持应用清单](wenjeInput.ahk)
- [开机自启与卸载脚本](scripts/setup-autostart.ps1)
- [实战经验与排障路径](docs/EXPERIENCE.md)（含输入法钩子、UIPI 权限隔离与重载失效等常见坑解法）
