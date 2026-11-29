# wenjeInput

面向 IDE、Agent 与终端多场景的中文输入自动规则工具（基于 **AutoHotkey v2**），解决中英文混排时频繁切换输入法打半角符号的问题。

## 分场景预设

1. **IDE、AI 工具与技术写作（`AgentAndIDE`）**
   - 覆盖：
     - **AI / 现代编辑器**：`Antigravity`、`VS Code`（含 Insiders）、`Cursor`、`Windsurf`、`Trae`、`Zed`、`Kiro`、`Void`
     - **桌面 AI Agent / 对话客户端**：`Claude`、`ChatGPT`、`Cherry Studio`、`Chatbox`、`LM Studio`、`Jan`、`NextChat`、`LobeHub`、`豆包`、`Kimi`（CLI 类 Agent 如 Claude Code / Codex / Gemini CLI 已由下方终端分组覆盖）
     - **JetBrains & 传统 IDE**：`IDEA`、`PyCharm`、`WebStorm`、`GoLand`、`CLion`、`RustRover`、`Rider`、`PhpStorm`、`DataGrip`、`RubyMine`、`Android Studio`、`Fleet`、`Visual Studio`、`Sublime Text`、`Notepad++`、`Eclipse`、`Qt Creator`、`DevEco Studio`、`HBuilderX`
     - **笔记 / API / 数据库**：`Obsidian`、`Typora`、`Notion`、`Postman`、`Apifox`、`DBeaver`、`Navicat`
   - 行为：保留中文打字体验，但常用编程/Markdown 符号 `( ) [ ] { } " ' ` : ; / \ < > | ~ ^` 强制输出英文半角。
   - 快捷短语：
     - `;cb` → ```` ``` ````
     - `;sh` / `;ps` / `;py` / `;js` / `;ts` / `;json` → 对应语言代码块头并换行
     - `;md` → `- [ ] `
2. **纯终端、Shell 与 SSH 客户端（`TerminalApps`）**
   - 覆盖：`Windows Terminal`、`pwsh`、`powershell`、`cmd`、`WezTerm`、`Alacritty`、`Kitty`、`Hyper`、`Tabby`、`Warp`、`Rio`、`Git Bash (mintty)`、`ConEmu`、`Cmder`、`Xshell`、`MobaXterm`、`SecureCRT`、`PuTTY`、`FinalShell`、`Electerm`、`WindTerm`
   - 行为：切入终端窗口时尝试自动切换为英文输入状态，同时复用半角符号强制规则兜底。
3. **日常办公与浏览器（默认放行）**
   - 不在以上两组中的软件（微信、浏览器、记事本等）完全不受影响，保留原生中文标点（`、`、`（）`、`“”`）。

## 快速开始

1. **安装 AutoHotkey v2**
   ```powershell
   winget install --id AutoHotkey.AutoHotkey --exact
   ```
2. **配置开机自启（推荐：最高权限静默自启，无 UAC 弹窗）**
   > 如果你的 IDE 或终端以管理员身份运行，普通权限的脚本会被 Windows 权限隔离（UIPI）拦截。使用计划任务以最高权限开机自启可彻底解决。

   以**管理员身份**打开终端，在仓库根目录执行：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup-autostart.ps1
   ```
   如需卸载自启任务：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup-autostart.ps1 -Uninstall
   ```

## 日常控制与调试快捷键

- `Ctrl + Alt + R`：**一键重载脚本**（修改 `wenjeInput.ahk` 后立即生效）
- `Ctrl + Alt + P`：**暂停 / 恢复**所有规则（临时排查冲突）
- `Ctrl + Alt + I`：**查看当前窗口进程名**（方便将新软件添加到分组中）

## 扩展更多软件

在 [wenjeInput.ahk](./wenjeInput.ahk) 顶部找到 `GroupAdd "AgentAndIDE", ...` 或 `GroupAdd "TerminalApps", ...`，按需追加即可：

```ahk
GroupAdd "AgentAndIDE", "ahk_exe 你的软件进程名.exe"
```
