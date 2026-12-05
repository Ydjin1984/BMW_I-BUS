#!/usr/bin/env bash
# Сборка APK I-BUS RE под Android (arm64; для эмулятора добавьте x86_64).
#
# Требуется:
#   * Android SDK: platforms;android-34, build-tools;34.0.0   → ANDROID_HOME
#   * Android NDK 26.x                                       → ANDROID_NDK_HOME
#   * rustup target add aarch64-linux-android
#   * cargo install cargo-apk --locked
#   * JDK 17+ (keytool и apksigner)
set -euo pipefail
cd "$(dirname "$0")/../rust"

: "${ANDROID_HOME:?задайте ANDROID_HOME на каталог Android SDK}"
: "${ANDROID_NDK_HOME:?задайте ANDROID_NDK_HOME на каталог NDK}"
export ANDROID_NDK_ROOT="$ANDROID_NDK_HOME"

rustup target add aarch64-linux-android
command -v cargo-apk >/dev/null || cargo install cargo-apk --locked

# cargo-apk подписывает release только по env-переменным. Ключ лежит в
# android/ и вшит в репозиторий намеренно: обновления APK должны ставиться
# поверх старых, значит подпись обязана совпадать.
DIST="$(cd .. && pwd)/dist/android"
KS="$(cd .. && pwd)/android/ibus-release.jks"
mkdir -p "$DIST" "$(dirname "$KS")"
if [ ! -f "$KS" ]; then
    echo "создаю ключ подписи: $KS"
    keytool -genkeypair -keystore "$KS" -alias ibus -keyalg RSA -keysize 2048 \
        -validity 10000 -storepass ibusrelease -keypass ibusrelease \
        -dname "CN=I-BUS RE, OU=Dev, O=I-BUS, L=Moscow, C=RU"
fi
export CARGO_APK_RELEASE_KEYSTORE="$KS"
export CARGO_APK_RELEASE_KEYSTORE_PASSWORD=ibusrelease

cargo apk build --release -p ibus-android

cp target/release/apk/ibus-re.apk "$DIST/ibus-re.apk"
ls -l "$DIST/ibus-re.apk"
echo "установка: adb install -r $DIST/ibus-re.apk"
