# Снимок окна I-BUS RE: запускает приложение, ждёт отрисовки и сохраняет PNG.
# Запуск: pwsh -File scripts\screenshot.ps1 -Screen overview -Out docs\screenshots\01-overview.png
param(
    [ValidateSet('overview', 'data', 'diag', 'service', 'sport', 'settings', 'log')]
    [string]$Screen = 'overview',
    [string]$Out = 'docs\screenshots\shot.png',
    [int]$Width = 1440,
    [int]$Height = 900,
    [int]$SettleMs = 2200
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32Shot {
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
    [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr after, int x, int y, int cx, int cy, uint flags);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int cmd);
    [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
    [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left, Top, Right, Bottom; }
    [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X, Y; }
}
"@
$HWND_TOPMOST = [IntPtr](-1)
$SW_RESTORE = 9
$SWP_NOMOVE = 0x0002
$SWP_NOSIZE = 0x0001
$SWP_SHOWWINDOW = 0x0040

$root = Split-Path -Parent $PSScriptRoot
$exe = Join-Path $root 'rust\target\release\ibus-app.exe'
if (-not (Test-Path $exe)) { throw "нет бинарника: $exe (соберите scripts\build-windows.ps1)" }

$env:IBUS_SCREEN = $Screen
$proc = Start-Process -FilePath $exe -PassThru
try {
    Start-Sleep -Milliseconds $SettleMs
    $proc.Refresh()
    $h = $proc.MainWindowHandle
    for ($i = 0; $i -lt 40 -and $h -eq [IntPtr]::Zero; $i++) {
        Start-Sleep -Milliseconds 250
        $proc.Refresh()
        $h = $proc.MainWindowHandle
    }
    if ($h -eq [IntPtr]::Zero) { throw 'окно не появилось' }
    # Поднимаем окно поверх остальных: без TOPMOST чужое окно может оказаться
    # поверх и в снимок попадёт не приложение (CopyFromScreen копирует экран).
    [void][Win32Shot]::ShowWindow($h, $SW_RESTORE)
    [void][Win32Shot]::SetWindowPos($h, $HWND_TOPMOST, 0, 0, 0, 0, ($SWP_NOMOVE -bor $SWP_NOSIZE -bor $SWP_SHOWWINDOW))
    [void][Win32Shot]::SetForegroundWindow($h)
    # Размер окна задаётся снаружи: страница «Обзора» выше окна 1360x860,
    # и без этого в снимок не попадёт нижний ряд карточек.
    [void][Win32Shot]::SetWindowPos($h, $HWND_TOPMOST, 0, 0, $Width, $Height, ($SWP_NOMOVE -bor $SWP_SHOWWINDOW))
    Start-Sleep -Milliseconds 700
    # Клиентская область, без рамки и тени окна: CopyFromScreen иначе захватывает
    # пиксели рабочего стола по краям (в снимок попадали чужие окна).
    $rc = New-Object Win32Shot+RECT
    [void][Win32Shot]::GetClientRect($h, [ref]$rc)
    $pt = New-Object Win32Shot+POINT
    [void][Win32Shot]::ClientToScreen($h, [ref]$pt)
    $w = [math]::Min($rc.Right - $rc.Left, $Width)
    $ht = [math]::Min($rc.Bottom - $rc.Top, $Height)
    $bmp = New-Object System.Drawing.Bitmap $w, $ht
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($pt.X, $pt.Y, 0, 0, (New-Object System.Drawing.Size $w, $ht))
    $dst = Join-Path $root $Out
    New-Item -ItemType Directory -Force (Split-Path -Parent $dst) | Out-Null
    $bmp.Save($dst, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
    Write-Host "снимок: $dst (${w}x${ht})"
} finally {
    if (-not $proc.HasExited) { $proc.Kill() }
}
