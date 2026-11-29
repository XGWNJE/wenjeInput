# wenjeInput

面向 IDE 与 Agent 多场景的中文输入自动规则工具（基于 **AutoHotkey v2**），解决中英文混排时频繁切换输入法打半角符号的问题。

## 快速开始

1. **安装 AutoHotkey v2**
   - 前往 [AutoHotkey 官网](https://www.autohotkey.com/) 下载并安装 **v2.0+** 版本（或通过 `winget install AutoHotkey.AutoHotkey` 安装）。
2. **启动脚本**
   - 双击运行 [wenjeInput.ahk](./wenjeInput.ahk)，系统托盘会出现绿色的 `H` 图标。
3. **开机自启（可选）**
   - 按 `Win + R` 输入 `shell:startup` 回车，将 `wenjeInput.ahk` 的快捷方式放进去即可。

## 日常调试快捷键

- `Ctrl + Alt + R`：**一键重载脚本**（改完 `.ahk` 保存后按一下立即生效）
- `Ctrl + Alt + P`：**暂停 / 恢复**所有规则（遇到冲突时临时关闭排查）

## 如何扩展更多软件场景

在 `wenjeInput.ahk` 顶部找到 `GroupAdd "AgentAndIDE", ...`，把你常用的软件进程名加进去即可，例如：

```ahk
GroupAdd "AgentAndIDE", "ahk_exe 你的软件进程名.exe"
```

> **怎么查进程名？**
> 右键托盘里的 AutoHotkey 绿色 `H` 图标 -> 选择 **Window Spy**，然后点一下目标软件窗口，顶部显示的 `ahk_exe xxx.exe` 就是进程名。
