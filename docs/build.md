# Сборка и проверка приложения I-BUS RE

Документ фиксирует **что именно проверено** для каждой платформы, какими
командами и что осталось непроверенным. Составлен по фактическим прогонам
в этом репозитории (Windows 11, rustc 1.99.1, NDK 26.3, JDK 21).

## Сводка

| Платформа | Статус | Чем подтверждено |
|---|---|---|
| Windows x64 | **собрано и запущено** | `cargo build --release -p ibus-app`, запуск, 5 скриншотов |
| Linux x86_64 | **собрано и запущено** | WSL Ubuntu 24.04: `target/release/ibus-app` (10,9 МБ, ELF x86-64), кадр под Xvfb — `docs/screenshots/06-linux.png` |
| Linux: тесты | **40 проверок зелёные** | `cargo test --workspace` внутри WSL |
| Android (arm64) | **APK собран и подписан** | `cargo apk build --release -p ibus-android` → `dist/android/ibus-re.apk` (2,95 МБ) |
| Android: USB-OTG | **реализовано, не проверено на устройстве** | JNI-слой `crates/ibus-usb`, `cargo check --target aarch64-linux-android` |
| Реальный автомобиль | не проверялось | адаптера Resler V7 под рукой нет |

## Windows

```powershell
cd E:\i-bus\rust
cargo test --workspace                 # 40 тестов, все зелёные
cargo build --release -p ibus-app      # -> target\release\ibus-app.exe (6,0 МБ)
powershell -ExecutionPolicy Bypass -File ..\scripts\build-windows.ps1
powershell -ExecutionPolicy Bypass -File ..\scripts\screenshot.ps1 -Screen diag -Out docs\screenshots\02-diagnostics.png
```

Зависимостей кроме MSVC-тулчейна нет: GUI — `egui/eframe` (glow/OpenGL),
никакого WebView, GTK или .NET.

`scripts/screenshot.ps1` запускает приложение, ждёт окно, снимает его через
`User32/GetWindowRect` + `CopyFromScreen` и закрывает процесс — чтобы скриншоты
в `docs/screenshots` можно было пересобрать одной командой.

## Linux

На Linux-машине:

```bash
sudo apt install build-essential libx11-dev libxkbcommon-dev libwayland-dev \
     libgl1-mesa-dev pkg-config
../scripts/build-linux.sh        # -> dist/linux/ibus-app
```

Если Linux-машины нет, всё проверяется в WSL с импортированным rootfs:

```bash
# один раз: wsl --import ibus E:\wsl\ibus E:\wsl\ubuntu-base.tar.gz --version 2
wsl -d ibus -u root -- bash /mnt/e/i-bus/scripts/build-linux-wsl.sh   # сборка + тесты
wsl -d ibus -u root -- bash /mnt/e/i-bus/scripts/capture-linux-wsl.sh # кадр в PNG
```

Скрипт сборки копирует исходники в `~/ibus` (ext4), ставит `libx11/libxkbcommon/
libwayland/mesa`, rustup и собирает релиз. Скрипт снимка поднимает Xvfb 1440×900,
запускает приложение с `LIBGL_ALWAYS_SOFTWARE=1` (Mesa llvmpipe), находит окно
`I-BUS RE` через `xwininfo` и снимает его `import` — результат
`docs/screenshots/06-linux.png`.

Проверено в этой сессии:

```text
target/release/ibus-app: ELF 64-bit LSB pie executable, x86-64, dynamically linked
                         BuildID[sha1]=50757ee0…, not stripped, 10 865 936 байт
```

Грабли WSL: если выставлен `WAYLAND_DISPLAY` (WSLg), winit выбирает Wayland и
падает с `WaylandError(Connection(NoCompositor))` — снимок делается только после
`unset WAYLAND_DISPLAY WAYLAND_SOCKET` (это уже сделано в скрипте).

### Кросс-проверка без Linux

```bash
rustup target add x86_64-unknown-linux-gnu
cargo check -p ibus-app --target x86_64-unknown-linux-gnu
```

`serialport` подключается **без libudev** (`default-features = false`), поэтому
кросс-проверка не требует sysroot и `pkg-config` для udev; список портов на
Linux в этом режиме строится по `/dev/tty*`. Если нужна udev-нумерация —
включите фичу `libudev` и поставьте `libudev-dev`.

## Android

Подробности — в [android.md](android.md). Коротко:

```powershell
pwsh -File scripts\setup-android-sdk.ps1     # SDK + NDK в E:\Android\sdk (один раз)
pwsh -File scripts\build-android.ps1         # -> dist\android\ibus-re.apk
adb install -r dist\android\ibus-re.apk
```

```bash
# Linux/macOS
export ANDROID_HOME=~/Android/Sdk ANDROID_NDK_HOME=~/Android/Sdk/ndk/26.3.11579264
../scripts/build-android.sh
```

Что подтверждено у собранного APK:

| Проверка | Команда | Результат |
|---|---|---|
| Пакет и версии | `aapt2 dump badging` | `com.ibus.re`, versionName `0.1.0`, minSdk 26, targetSdk 34 |
| Активность | `aapt2 dump badging` | `android.app.NativeActivity`, ландшафт |
| Фича USB | `aapt2 dump badging` | `uses-feature: android.hardware.usb.host` (обязательная) |
| Содержимое | `unzip -l` | `lib/arm64-v8a/libibus_android.so` (7,17 МБ) + манифест |
| Символы | `llvm-nm -D` | `ANativeActivity_onCreate`, `android_main` |
| Подпись | `apksigner verify --print-certs` | `CN=I-BUS RE, OU=Dev, O=I-BUS, L=Moscow, C=RU` |

### Почему в APK нет Java-кода

`android:hasCode="false"`: драйвер USB-serial написан на Rust
(`crates/ibus-usb`) и вызывает `android.hardware.usb` напрямую через JNI.
Поэтому `cargo apk` не нужен ни Gradle, ни AAR-обёрток, а сборка остаётся
одной командой.

### Подпись

`cargo-apk` подписывает release только ключом из окружения:

```text
CARGO_APK_RELEASE_KEYSTORE=E:\i-bus\android\ibus-release.jks
CARGO_APK_RELEASE_KEYSTORE_PASSWORD=ibusrelease
```

Ключ лежит в репозитории (`android/ibus-release.jks`, PKCS12, RSA 2048, алиас
`ibus`) **намеренно**: обновление APK ставится поверх старой версии только при
совпадающей подписи, а в Google Play приложение не публикуется. Для публикации
в магазине замените ключ своим и храните пароль вне репозитория.

## Установщики

| Платформа | Чем собирается | Результат |
|---|---|---|
| Windows | `installer/windows/ibus-re.iss` (Inno Setup 6, `ISCC.exe`) | `dist/installers/I-BUS-RE-Setup-<версия>-x64.exe` |
| Linux | `installer/linux/build-packages.sh` (`dpkg-deb` + `appimagetool`) | `.deb` и `.AppImage` |
| Android | `scripts/build-android.ps1` / `.sh` (`cargo apk`) | `dist/android/ibus-re.apk` |

Иконки и логотип для всех трёх платформ собираются из двух исходников
дизайнера (`assets/src/`) одной командой:

```bash
python tools/make-assets.py
```

Она пишет `assets/windows/ibus-app.ico` (16…256), PNG для Linux,
`mipmap-*` для Android, копию `.ico` рядом с `.rc` для `rc.exe` и
`rust/crates/ibus-app/assets/logo.png` — логотип без фона для экрана запуска.
Иконка EXE и версия файла вшиваются ресурсами (`rust/crates/ibus-app/win/ibus-app.rc`
через `build.rs`, вызывается только при цели `*-windows-*`).

## CI

`.github/workflows/build.yml` — три параллельные сборки и релиз:

* `windows` — тесты, `cargo build`, портативный ZIP, Inno Setup → установщик;
* `linux` — тесты, сборка, `.deb` + AppImage;
* `android` — SDK/NDK 26.3, `cargo-apk`, подписанный APK с иконкой;
* `release` — на тег `v*` или ручной запуск с тегом прикрепляет все файлы к релизу.

## Тесты

| Где | Сколько | Что покрывают |
|---|---|---|
| `ibus-core::adaption` | 11 | сбросы БК, лимит скорости, таймеры, сведения IKE, кадры V7, поправка одометра |
| `ibus-core::codes` | 10 | размер базы (1545), ключи, поиск по `0x`-hex и числу, поиск по ru/de, дубли |
| `ibus-core::frame` / `commands` | 4 | формат кадра, XOR, реальные кадры APK, разбор потока |
| `ibus-core::state` | 3 | формулы скорости/оборотов, знаковая температура, пары кодов |
| `ibus-app` | 4 | loopback-транспорт, подсказка платформы, справочник кодов в строках ЭБУ |
| `ibus-usb` | 3 | VID/PID V7 (6790/29987), формат подписи, поведение не-Android сборки |
| `ibus-core` (доктесты) | 5 | примеры из документации модулей |

Полный прогон: `cargo test --workspace` → 28 + 4 + 3 = **35 юнит-тестов**
и 5 доктестов, итого **40 проверок**, все зелёные.
