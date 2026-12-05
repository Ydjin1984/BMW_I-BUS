# Сборка I-BUS RE под Windows (x64) и установщика.
# Запуск:  powershell -ExecutionPolicy Bypass -File .\scripts\build-windows.ps1
#
# Установщик собирается, если найден ISCC.exe (Inno Setup 6); без него
# останется только dist\ibus-app.exe.
param(
    [string]$Version = '0.1.0',
    [switch]$SkipInstaller
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Push-Location (Join-Path $root 'rust')
try {
    cargo build --release -p ibus-app
    $exe = 'target\release\ibus-app.exe'
    if (-not (Test-Path $exe)) { throw "сборка не дала $exe" }
    $dist = Join-Path $root 'dist'
    New-Item -ItemType Directory -Force -Path $dist | Out-Null
    Copy-Item $exe (Join-Path $dist 'ibus-app.exe') -Force
    Write-Host "готово: $((Resolve-Path (Join-Path $dist 'ibus-app.exe')))"
} finally {
    Pop-Location
}

if ($SkipInstaller) { return }

$iscc = @(
    "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe",
    'C:\Program Files (x86)\Inno Setup 6\ISCC.exe',
    'C:\Program Files\Inno Setup 6\ISCC.exe'
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $iscc) {
    Write-Warning 'ISCC.exe не найден — установщик не собран (winget install JRSoftware.InnoSetup)'
    return
}

& $iscc "/DAppVersion=$Version" (Join-Path $root 'installer\windows\ibus-re.iss')
if ($LASTEXITCODE -ne 0) { throw "ISCC завершился с кодом $LASTEXITCODE" }
Get-ChildItem (Join-Path $root 'dist\installers') | Select-Object Name, Length
