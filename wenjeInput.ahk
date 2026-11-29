#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook true

; ============================================================================
; wenjeInput - 面向 IDE 与 Agent 多场景的中文输入自动规则脚本 (AutoHotkey v2)
; ============================================================================

; --- 全局调试快捷键 ---
^!r::Reload()   ; Ctrl + Alt + R：修改脚本后一键重载
^!p::Suspend()  ; Ctrl + Alt + P：临时暂停/恢复所有热键与规则
^!i::MsgBox("当前窗口进程名: " WinGetProcessName("A")) ; Ctrl + Alt + I：查看当前窗口进程名

; --- 场景分组定义（可按需增删进程名） ---
; 1. IDE 与 Agent 混排场景：保留中文输入，但常用符号强制输出英文半角
GroupAdd "AgentAndIDE", "ahk_exe Antigravity.exe"
GroupAdd "AgentAndIDE", "ahk_exe Code.exe"
GroupAdd "AgentAndIDE", "ahk_exe Cursor.exe"

; 2. 纯终端场景：需要时可扩展自动切英文等规则
GroupAdd "TerminalApps", "ahk_exe WindowsTerminal.exe"
GroupAdd "TerminalApps", "ahk_exe pwsh.exe"
GroupAdd "TerminalApps", "ahk_exe powershell.exe"
GroupAdd "TerminalApps", "ahk_exe cmd.exe"

; ============================================================================
; 规则一：IDE & Agent 场景下，常用编程/Markdown 符号强制输出半角
; 说明：使用 SendText 直接发送半角字符，减少输入法全角标点干扰
; ============================================================================
#HotIf WinActive("ahk_group AgentAndIDE")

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

; 常用分隔与路径符号
:::SendText(":")
;::SendText(";")
/::SendText("/")
\::SendText("\")
<::SendText("<")
>::SendText(">")

; ============================================================================
; 规则二：快捷短语展开 (Hotstrings)
; ============================================================================
:*:;cb::```
:*:;sh::```bash`n

#HotIf
