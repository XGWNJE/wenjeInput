# wenjeInput

An AutoHotkey v2 input-rule script for **IDEs, AI Agents, and terminals**—keep typing Chinese normally while programming and path symbols stay half-width ASCII.

![Platform](https://img.shields.io/badge/platform-Windows%2010%2F11-475569?style=flat-square)
![AutoHotkey](https://img.shields.io/badge/AutoHotkey-v2.0%2B-334455?style=flat-square)
[![简体中文](https://img.shields.io/badge/lang-%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-2563eb?style=flat-square)](README.md)

When chatting with AI agents in Chinese, writing Markdown, or editing code, typing `/`, `()`, `[]`, `""`, or `` ` `` right after Chinese text often produces full-width punctuation like `、` or `（）`. Forgetting to switch back to English in a terminal breaks commands even faster. `wenjeInput` scopes its rules by window process, leaving your browser and chat apps untouched.

- **IDEs & writing apps (40+ presets)**: Keep Chinese IME active in Antigravity, VS Code, Cursor, JetBrains IDEs, Claude / ChatGPT desktop, Obsidian, and more, while forcing `( ) [ ] { } " ' ` : ; / \ < > | ~ ^` to half-width ASCII.
- **Terminals & SSH clients (20+ presets)**: Automatically attempt to switch IME to English when focusing Windows Terminal, pwsh, cmd, Git Bash, Xshell, etc., backed up by the same half-width symbol rules.
- **Code-block hotstrings**: Type `;cb`, `;sh`, `;ps`, `;py`, `;js`, `;ts`, `;json`, or `;md` in IDE and writing windows to expand fenced Markdown code blocks or `- [ ] ` checklists.

## Installation & Usage

### 1. Install AutoHotkey v2

```powershell
winget install --id AutoHotkey.AutoHotkey --exact
```

### 2. Set Up Autostart (Recommended)

If your IDE or terminal runs as Administrator, Windows UIPI blocks hooks from standard-privilege scripts. Open an **elevated** terminal in the repo root and register a highest-privilege scheduled task (starts silently at logon with no UAC prompt):

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup-autostart.ps1
```

> To try it once without scheduling, right-click [wenjeInput.ahk](wenjeInput.ahk) and run as Administrator. To remove the task, run `.\scripts\setup-autostart.ps1 -Uninstall`.

### 3. Hotkeys

- `Ctrl + Alt + R`: Reload the script after edits
- `Ctrl + Alt + P`: Pause / resume all rules
- `Ctrl + Alt + I`: Show the active window's process name (handy for adding apps to [wenjeInput.ahk](wenjeInput.ahk))

## Learn More

- [Full rules & supported apps](wenjeInput.ahk)
- [Autostart & uninstall script](scripts/setup-autostart.ps1)
- [Troubleshooting & field notes](docs/EXPERIENCE.md) (IME hooks, UIPI privilege isolation, and reload gotchas)
