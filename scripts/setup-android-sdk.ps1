# Тихо ставит Android SDK + NDK в E:\Android\sdk (без Android Studio).
# Запуск:  pwsh -ExecutionPolicy Bypass -File scripts\setup-android-sdk.ps1
param(
    [string]$SdkRoot = 'E:\Android\sdk',
    [string]$NdkVersion = '26.3.11579264',
    [string]$Platform = 'android-34',
    [string]$BuildTools = '34.0.0'
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

function Step($m) { Write-Host "==> $m" -ForegroundColor Cyan }

Step "каталог SDK: $SdkRoot"
New-Item -ItemType Directory -Force $SdkRoot | Out-Null

$manager = Join-Path $SdkRoot 'cmdline-tools\latest\bin\sdkmanager.bat'
if (-not (Test-Path $manager)) {
    Step 'скачиваю command-line tools'
    $zip = Join-Path $env:TEMP 'cmdline-tools.zip'
    # Порядок = свежие сборки сначала; первый доступный URL и берём.
    $urls = @(
        'https://dl.google.com/android/repository/commandlinetools-win-13114758_latest.zip',
        'https://dl.google.com/android/repository/commandlinetools-win-11076708_latest.zip'
    )
    $ok = $false
    foreach ($u in $urls) {
        Write-Host "    $u"
        curl.exe -sS -L --retry 3 --retry-delay 2 -o $zip $u
        if ((Test-Path $zip) -and ((Get-Item $zip).Length -gt 50MB)) { $ok = $true; break }
    }
    if (-not $ok) { throw 'не удалось скачать command-line tools' }

    $tmp = Join-Path $env:TEMP ('ct-' + [guid]::NewGuid().ToString('N'))
    Expand-Archive -LiteralPath $zip -DestinationPath $tmp -Force
    New-Item -ItemType Directory -Force (Join-Path $SdkRoot 'cmdline-tools') | Out-Null
    $inner = Join-Path $tmp 'cmdline-tools'
    if (Test-Path $inner) {
        Move-Item -LiteralPath $inner -Destination (Join-Path $SdkRoot 'cmdline-tools\latest')
    } else {
        throw 'неожиданная структура архива cmdline-tools'
    }
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
    Remove-Item -Force $zip -ErrorAction SilentlyContinue
}

Step 'принимаю лицензии'
# 60 "y": с запасом на все пакеты, которые понадобятся CI и локальной сборке.
$yes = (1..60 | ForEach-Object { 'y' }) -join "`n"
$yes | & $manager --sdk_root=$SdkRoot --licenses | Out-Null

Step "ставлю platform-tools, $Platform, build-tools $BuildTools, ndk $NdkVersion"
$yes2 = (1..60 | ForEach-Object { 'y' }) -join "`n"
$yes2 | & $manager --sdk_root=$SdkRoot --install `
    'platform-tools' "platforms;$Platform" "build-tools;$BuildTools" "ndk;$NdkVersion"

Step 'итог'
& $manager --sdk_root=$SdkRoot --list_installed
Write-Host ''
Write-Host "ANDROID_HOME = $SdkRoot"
Write-Host "ANDROID_NDK_HOME = $(Join-Path $SdkRoot "ndk\$NdkVersion")"
