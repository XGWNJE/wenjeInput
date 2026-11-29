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

; --- 场景分组定义（按需增删进程名） ---
; 1. IDE 与 Agent 混排场景：保留中文输入，常用编程/Markdown 符号强制半角 + 代码块短语
GroupAdd "AgentAndIDE", "ahk_exe Antigravity.exe"
GroupAdd "AgentAndIDE", "ahk_exe Code.exe"
GroupAdd "AgentAndIDE", "ahk_exe Cursor.exe"
GroupAdd "AgentAndIDE", "ahk_exe Windsurf.exe"
GroupAdd "AgentAndIDE", "ahk_exe Trae.exe"
GroupAdd "AgentAndIDE", "ahk_exe zed.exe"
GroupAdd "AgentAndIDE", "ahk_exe idea64.exe"
GroupAdd "AgentAndIDE", "ahk_exe pycharm64.exe"
GroupAdd "AgentAndIDE", "ahk_exe clion64.exe"
GroupAdd "AgentAndIDE", "ahk_exe rustrover64.exe"

; 2. 纯终端与命令行场景：切入时尝试自动切英文，并强制高频符号半角兜底
GroupAdd "TerminalApps", "ahk_exe WindowsTerminal.exe"
GroupAdd "TerminalApps", "ahk_exe pwsh.exe"
GroupAdd "TerminalApps", "ahk_exe powershell.exe"
GroupAdd "TerminalApps", "ahk_exe cmd.exe"
GroupAdd "TerminalApps", "ahk_exe mintty.exe"
GroupAdd "TerminalApps", "ahk_exe wezterm-gui.exe"
GroupAdd "TerminalApps", "ahk_exe alacritty.exe"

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
