# Сборка APK I-BUS RE под Windows (arm64).
#
# Что нужно (ставится один раз):
#   pwsh -ExecutionPolicy Bypass -File scripts\setup-android-sdk.ps1   # SDK + NDK в E:\Android\sdk
#   rustup target add aarch64-linux-android
#   cargo install cargo-apk --locked
#
# Запуск:  pwsh -ExecutionPolicy Bypass -File scripts\build-android.ps1
param(
    [string]$SdkRoot = 'E:\Android\sdk',
    [string]$NdkVersion = '26.3.11579264'
)
$ErrorActionPreference = 'Stop'
$env:ANDROID_HOME = $SdkRoot
$env:ANDROID_NDK_HOME = Join-Path $SdkRoot "ndk\$NdkVersion"
$env:ANDROID_NDK_ROOT = $env:ANDROID_NDK_HOME
if (-not $env:JAVA_HOME -or -not (Test-Path $env:JAVA_HOME)) {
    $jdk = 'C:\Program Files\Eclipse Adoptium\jdk-21.0.12.101-hotspot'
    if (Test-Path $jdk) { $env:JAVA_HOME = $jdk }
}

foreach ($p in @($env:ANDROID_HOME, $env:ANDROID_NDK_HOME)) {
    if (-not (Test-Path $p)) { throw "нет каталога: $p (сначала scripts\setup-android-sdk.ps1)" }
}

# Release-ключ: cargo-apk подписывает только по env-переменным
# CARGO_APK_RELEASE_KEYSTORE / ..._PASSWORD. Ключ лежит в android/ и вшит в
# репозиторий намеренно: обновления APK должны ставиться поверх старых, а для
# этого подпись обязана совпадать (в Play Маркет приложение не публикуется).
$ks = Join-Path $PSScriptRoot '..\android\ibus-release.jks'
$ksPass = 'ibusrelease'
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $ks) | Out-Null
if (-not (Test-Path $ks)) {
    $keytool = Join-Path $env:JAVA_HOME 'bin\keytool.exe'
    if (-not (Test-Path $keytool)) { throw "нет keytool: $keytool" }
    Write-Host "создаю ключ подписи: $ks"
    & $keytool -genkeypair -keystore $ks -alias ibus -keyalg RSA -keysize 2048 `
        -validity 10000 -storepass $ksPass -keypass $ksPass `
        -dname "CN=I-BUS RE, OU=Dev, O=I-BUS, L=Moscow, C=RU" | Out-Null
}
$env:CARGO_APK_RELEASE_KEYSTORE = $ks
$env:CARGO_APK_RELEASE_KEYSTORE_PASSWORD = $ksPass
$dist = Join-Path $PSScriptRoot '..\dist\android'
New-Item -ItemType Directory -Force -Path $dist | Out-Null

Push-Location (Join-Path $PSScriptRoot '..\rust')
try {
    rustup target add aarch64-linux-android | Out-Null
    cargo apk build --release -p ibus-android
    if ($LASTEXITCODE -ne 0) { throw "cargo apk завершился с кодом $LASTEXITCODE" }

    $apk = Get-ChildItem 'target\release\apk\*.apk' -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -notmatch 'unaligned' } |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $apk) { throw 'APK не найден в target\release\apk' }

    $dst = Join-Path $dist $apk.Name
    Copy-Item $apk.FullName $dst -Force
    Write-Host ("готово: {0} ({1:N1} МБ)" -f $dst, ($apk.Length / 1MB))
    Write-Host "установка на устройство: adb install -r `"$dst`""
} finally {
    Pop-Location
}
