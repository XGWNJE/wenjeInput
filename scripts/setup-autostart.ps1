<#
.SYNOPSIS
    为 wenjeInput 配置或移除 Windows 开机自启计划任务（以最高权限静默启动，避免 UAC 弹窗及权限隔离）。
.EXAMPLE
    .\scripts\setup-autostart.ps1
    .\scripts\setup-autostart.ps1 -Uninstall
#>
param(
    [switch]$Uninstall
)

$ErrorActionPreference = 'Stop'
$TaskName = 'wenjeInput'
$RepoRoot = Split-Path -Parent $PSScriptRoot
$ScriptPath = Join-Path $RepoRoot 'wenjeInput.ahk'

$IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator
)

if (-not $IsAdmin) {
    Write-Warning "注册/删除最高权限计划任务需要管理员权限。请右键以管理员身份打开终端后执行："
    Write-Host "  powershell -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit 1
}

if ($Uninstall) {
    if (Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue) {
        Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
        Write-Host "已移除开机自启计划任务: $TaskName"
    } else {
        Write-Host "未找到计划任务: $TaskName"
    }
    exit 0
}

$AhkExe = @(
    "$env:ProgramFiles\AutoHotkey\v2\AutoHotkey64.exe",
    "$env:LOCALAPPDATA\Programs\AutoHotkey\v2\AutoHotkey64.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $AhkExe) {
    throw "未找到 AutoHotkey v2 (AutoHotkey64.exe)，请先安装 AutoHotkey v2。"
}

if (-not (Test-Path $ScriptPath)) {
    throw "未找到脚本文件: $ScriptPath"
}

$Action = New-ScheduledTaskAction -Execute $AhkExe -Argument "`"$ScriptPath`"" -WorkingDirectory $RepoRoot
$Trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$Principal = New-ScheduledTaskPrincipal -UserId $env:USERNAME -LogonType Interactive -RunLevel Highest
$Settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -ExecutionTimeLimit ([TimeSpan]::Zero) `
    -MultipleInstances IgnoreNew

Register-ScheduledTask `
    -TaskName $TaskName `
    -Action $Action `
    -Trigger $Trigger `
    -Principal $Principal `
    -Settings $Settings `
    -Force | Out-Null

Write-Host "已成功配置开机自启计划任务: $TaskName (RunLevel: Highest)"
Write-Host "可执行文件: $AhkExe"
Write-Host "脚本路径:   $ScriptPath"
