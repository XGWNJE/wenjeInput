#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook true

; ============================================================================
; wenjeInput - 面向 IDE、Agent 与终端多场景的中文输入自动规则脚本 (AutoHotkey v2)
; ============================================================================

; --- 全局控制与调试快捷键 ---
^!r::Reload()   ; Ctrl + Alt + R：修改脚本后一键重载
^!p::Suspend()  ; Ctrl + Alt + P：临时暂停/恢复所有热键与规则
^!i::MsgBox("当前窗口进程名: " WinGetProcessName("A")) ; Ctrl + Alt + I：查看当前窗口进程名

; --- 场景分组定义（按需在数组内增删进程名） ---
; 1. IDE、AI 工具、代码编辑器与技术写作/调试工具：保留中文输入，强制编程/Markdown 符号半角 + 代码块短语
AgentAndIDEApps := [
    ; AI IDE 与现代编辑器
    "Antigravity.exe", "Code.exe", "Code - Insiders.exe", "Cursor.exe",
    "Windsurf.exe", "Trae.exe", "Trae CN.exe", "zed.exe", "Kiro.exe", "Void.exe",
    ; 桌面 AI Agent / 对话客户端（CLI 类 Agent 如 Claude Code / Codex / Gemini CLI 已由 TerminalApps 覆盖）
    "Claude.exe", "ChatGPT.exe", "Cherry Studio.exe", "Chatbox.exe",
    "LM Studio.exe", "Jan.exe", "NextChat.exe", "LobeHub.exe",
    "Doubao.exe", "Kimi.exe",
    ; JetBrains 全家桶 & Android Studio
    "idea64.exe", "pycharm64.exe", "webstorm64.exe", "goland64.exe", "clion64.exe",
    "rustrover64.exe", "rider64.exe", "phpstorm64.exe", "datagrip64.exe", "rubymine64.exe",
    "studio64.exe", "fleet.exe",
    ; 主流传统 IDE & 轻量编辑器
    "devenv.exe", "sublime_text.exe", "notepad++.exe", "eclipse.exe",
    "qtcreator.exe", "DevEco Studio64.exe", "HBuilderX.exe",
    ; Markdown 笔记 / API / 数据库工具
    "Obsidian.exe", "Typora.exe", "Notion.exe", "Postman.exe", "Apifox.exe",
    "DBeaver.exe", "navicat.exe"
]
for app in AgentAndIDEApps
    GroupAdd "AgentAndIDE", "ahk_exe " app

; 2. 纯终端、Shell 与 SSH 客户端：切入时尝试自动切英文，并强制高频符号半角兜底
TerminalAppList := [
    ; 系统与现代终端
    "WindowsTerminal.exe", "pwsh.exe", "powershell.exe", "cmd.exe",
    "wezterm-gui.exe", "alacritty.exe", "kitty.exe", "hyper.exe",
    "Tabby.exe", "Warp.exe", "rio.exe",
    ; Git Bash / SSH 客户端
    "mintty.exe", "ConEmu64.exe", "Cmder.exe", "Xshell.exe",
    "MobaXterm.exe", "SecureCRT.exe", "putty.exe", "FinalShell.exe",
    "electerm.exe", "WindTerm.exe"
]
for app in TerminalAppList
    GroupAdd "TerminalApps", "ahk_exe " app

; --- 终端窗口激活时自动尝试切换为英文输入状态 ---
global _lastActiveHwnd := 0
SetTimer(WatchTerminalFocus, 250)

WatchTerminalFocus() {
    global _lastActiveHwnd
    hwnd := WinExist("A")
    if !hwnd || hwnd = _lastActiveHwnd
        return
    _lastActiveHwnd := hwnd
    if WinActive("ahk_group TerminalApps")
        SetImeEnglish(hwnd)
}

SetImeEnglish(hwnd) {
    imeWnd := DllCall("imm32\ImmGetDefaultIMEWnd", "Ptr", hwnd, "Ptr")
    if !imeWnd
        return
    ; WM_IME_CONTROL (0x283), IMC_SETOPENSTATUS (0x006), lParam=0 (关闭中文输入状态)
    try SendMessage(0x283, 0x006, 0, , "ahk_id " imeWnd)
}

; ============================================================================
; 规则一：IDE / Agent / 终端共用 —— 高频编程与路径符号强制半角
; 说明：使用底层键盘钩子 + SendText，绕过中文输入法全角标点转换
; ============================================================================
#HotIf WinActive("ahk_group AgentAndIDE") || WinActive("ahk_group TerminalApps")

; 括号与引号
(::SendText("(")
)::SendText(")")
[::SendText("[")
]::SendText("]")
{::SendText("{")
}::SendText("}")
"::SendText('"')
'::SendText("'")
`::SendText("``")

; 路径、分隔与常用代码符号
:::SendText(":")
;::SendText(";")
/::SendText("/")
\::SendText("\")
<::SendText("<")
>::SendText(">")
|::SendText("|")
~::SendText("~")
^::SendText("^")

; ============================================================================
; 规则二：仅 IDE 与 Agent 场景 —— Markdown / 代码块快捷短语 (Hotstrings)
; ============================================================================
#HotIf WinActive("ahk_group AgentAndIDE")

:*:;cb::``````
:*:;sh::``````bash`n
:*:;ps::``````powershell`n
:*:;py::``````python`n
:*:;js::``````javascript`n
:*:;ts::``````typescript`n
:*:;json::``````json`n
:*:;md::- [ ] 

#HotIf
