# Android: сборка APK и доступ к адаптеру по USB-OTG

Документ описывает, как I-BUS RE собирается под Android, как он получает доступ
к адаптеру Resler V7 и что в этой цепочке **проверено**, а что осталось
непроверенным. Факты об оригинальном приложении — из
[resler-interface.md](resler-interface.md), здесь только реализация.

## 1. Состояние платформы

| Что | Статус | Чем подтверждено |
|---|---|---|
| Крейты `ibus-core`, `ibus-app`, `ibus-usb` под `aarch64-linux-android` | компилируются | `cargo check --target aarch64-linux-android` → exit 0 |
| APK (release, arm64) | **собран и подписан** | `cargo apk build --release -p ibus-android` → `dist/android/ibus-re.apk`, 2,95 МБ |
| Установка на телефон | не проверялась | устройства под рукой нет |
| Обмен с реальным V7 по OTG | не проверялся | адаптера нет; последовательности взяты из APK |
| Экран, шрифты, egui на устройстве | не проверялись | нужен запуск на телефоне |

### 1.1 Что именно лежит в собранном APK

| Проверка | Команда | Результат |
|---|---|---|
| Пакет, версия | `aapt2 dump badging` | `com.ibus.re`, `versionName='0.1.0'`, `versionCode='16777472'` |
| SDK | `aapt2 dump badging` | `sdkVersion:'26'`, `targetSdkVersion:'34'` |
| Активность | `aapt2 dump badging` | `launchable-activity: android.app.NativeActivity` |
| Фичи | `aapt2 dump badging` | `uses-feature: android.hardware.usb.host` (обязательная) |
| Содержимое | `unzip -l` | `AndroidManifest.xml` 2,8 КБ, `lib/arm64-v8a/libibus_android.so` 7,17 МБ, `META-INF/*` |
| Символы .so | `llvm-nm -D --defined-only` | `ANativeActivity_onCreate`, `android_main` |
| Подпись | `apksigner verify --print-certs` | `CN=I-BUS RE, OU=Dev, O=I-BUS, L=Moscow, C=RU` |

7,17 МБ нативного кода при 2,95 МБ APK — `zipalign` + сжатие deflate; никакого
Java/DEX внутри нет вообще (`hasCode=false`).

## 2. Что нужно один раз поставить

| Компонент | Версия в этой сборке | Куда ставится |
|---|---|---|
| JDK | 21 (Temurin) | `JAVA_HOME` |
| Android SDK Platform | android-34 | `E:\Android\sdk\platforms\android-34` |
| Build-Tools | 34.0.0 | `E:\Android\sdk\build-tools\34.0.0` |
| Platform-Tools (`adb`) | 37.0.3 | `E:\Android\sdk\platform-tools` |
| NDK | 26.3.11579264 (r26d) | `E:\Android\sdk\ndk\26.3.11579264` |
| `cargo-apk` | 0.10.0 | `~/.cargo/bin` |
| Rust target | `aarch64-linux-android` | rustup |

Всё, кроме Rust-части, ставит один скрипт:

```powershell
pwsh -ExecutionPolicy Bypass -File scripts\setup-android-sdk.ps1
rustup target add aarch64-linux-android
cargo install cargo-apk --locked
```

## 3. Сборка APK

```powershell
pwsh -ExecutionPolicy Bypass -File scripts\build-android.ps1
# -> dist\android\ibus-re.apk
adb install -r dist\android\ibus-re.apk
```

Под Linux/macOS — `scripts/build-android.sh`, он делает то же через
`ANDROID_NDK_HOME`.

### 3.1 Особенности `cargo-apk` 0.10

Схема `[package.metadata.android]` в 0.10 — это структура `ndk-build`, она
заметно отличается от старых примеров из интернета. Три вещи, на которых
сборка спотыкается:

| Симптом | Причина | Как сделано здесь |
|---|---|---|
| `invalid type: map, expected a string for key package.metadata.android` | ключи старой схемы (`target_sdk_version`, `min_sdk_version` в корне) | SDK-версии вынесены в `[package.metadata.android.sdk]` |
| `version_name should not be set in TOML` | `cargo-apk` сам ставит `versionName` из версии пакета | `version_name` не задаётся |
| `version_code should not be set in TOML` | то же для `versionCode` (`to_code(1)`) | `version_code` не задаётся |

Активность описывается **одной таблицей** `[package.metadata.android.application.activity]`,
а не массивом `[[...activity]]`.

### 3.2 Подпись

`cargo-apk` подписывает release только ключом из окружения — иначе
`Error: Configure a release keystore via [package.metadata.android.signing.release]`:

| Переменная | Значение по умолчанию в скриптах |
|---|---|
| `CARGO_APK_RELEASE_KEYSTORE` | `dist/android/ibus-release.jks` |
| `CARGO_APK_RELEASE_KEYSTORE_PASSWORD` | `ibusrelease` |

Ключ создаётся скриптом при первой сборке:

```text
keytool -genkeypair -keystore dist/android/ibus-release.jks -alias ibus \
        -keyalg RSA -keysize 2048 -validity 10000 \
        -storepass ibusrelease -keypass ibusrelease \
        -dname "CN=I-BUS RE, OU=Dev, O=I-BUS, L=Moscow, C=RU"
```

Каталог `dist/` — вне репозитория: ключ и пароль в исходники не попадают.
Перед публикацией в магазине замените ключ своим.

## 4. Как устроена сборка

```mermaid
flowchart TB
    subgraph Крейты
        CORE["ibus-core<br/>кадры, команды, 1545 кодов"]
        APP["ibus-app<br/>egui UI, 7 экранов"]
        USB["ibus-usb<br/>JNI к android.hardware.usb"]
        AND["ibus-android<br/>cdylib + android_main"]
    end
    APP --> CORE
    APP -. "cfg(target_os=android)" .-> USB
    AND --> APP
    AND --> WINIT["winit<br/>android-native-activity"]
    AND -->|"cargo apk build"| NDK["NDK 26.3 clang<br/>aarch64-linux-android"]
    NDK --> SO["libibus_android.so"]
    SO --> APK["ibus-re.apk"]
    APK --> DEV(("Телефон<br/>Android 8+"))
```

`cargo-apk` сам вызывает `cargo ndk`, забирает `libibus_android.so`, генерирует
`AndroidManifest.xml` из `[package.metadata.android]`, выравнивает (`zipalign`)
и подписывает ключом из `CARGO_APK_RELEASE_KEYSTORE`.

## 5. Доступ к адаптеру: JNI без Java-кода

Оригинал ходит на адаптер библиотекой usb-serial-for-android
(`d3/b/*.java`). Здесь тот же путь, но без единой строки Java в APK:
`UsbManager`, `UsbDeviceConnection`, `UsbEndpoint` вызываются из Rust через JNI.
Поэтому в манифесте `android:hasCode="false"`, а весь «драйвер» — это
`rust/crates/ibus-usb/src/lib.rs`.

```mermaid
sequenceDiagram
    participant UI as Экран «Настройки»
    participant TR as transport.rs
    participant U as ibus-usb (JNI)
    participant SYS as Android UsbManager
    participant V7 as Resler V7 (CH340)
    UI->>TR: Подключиться
    TR->>U: open(20 000 мс)
    U->>SYS: getDeviceList()
    SYS-->>U: список USB-устройств
    U->>U: фильтр VID/PID (1A86:7523 и др.)
    U->>SYS: hasPermission(device)?
    alt разрешения нет
        U->>SYS: requestPermission(device, PendingIntent)
        SYS-->>UI: системный диалог «Разрешить?»
        loop опрос каждые 120 мс
            U->>SYS: hasPermission(device)
        end
    end
    U->>SYS: openDevice / claimInterface(0)
    U->>V7: controlTransfer 0x40 0xA1 0xC29C 0xB2B9
    U->>V7: 0x95 0x0706 (статус), 0x9A 0x2727/0x1312/0x0F2C/0x2518
    U->>V7: 0x9A 0x2518 = 219 (8E1), 0xA4 (DTR/RTS), RTS/CTS
    U-->>TR: Box<dyn Port>
    TR-->>UI: «порт открыт, 9600 8E1»
```

### 5.1 Инициализация CH340 — по строкам декомпилированного драйвера

Все запросы — `controlTransfer` с `requestType` `0x40` (запись) или `0xC0`
(чтение), взяты из `work/src2/com/e39/ak/e39ibus/app/d3/b/c.java` (методы
`Q()`, `S()`, `U()`, `T()`, `Z()`):

| # | requestType | request | value | index | Откуда в APK |
|---|---|---|---|---|---|
| 1 | `0x40` | `0xA1` | `0xC29C` | `0xB2B9` | `Q()` init #1 |
| 2 | `0xC0` | `0x95` | `0x0706` | 0 | `O()` — читать 2 байта статуса |
| 3 | `0x40` | `0x9A` | `0x2727` | 0 | handshake = 0 |
| 4 | `0x40` | `0x9A` | `0x1312` | 45698 | делитель 9600 (`0xB282`) |
| 5 | `0x40` | `0x9A` | `0x0F2C` | 8 | коэффициент делителя |
| 6 | `0x40` | `0x9A` | `0x2518` | 195 (`0xC3`) | LCR: 8 бит, 1 стоп, без чётности |
| 7 | `0xC0` | `0x95` | `0x0706` | 0 | статус |
| 8 | `0x40` | `0x9A` | `0x2727` | 0 | handshake = 0 |
| 9 | `0x40` | `0x9A` | `0x1312` | 25731 | `u(9600)` → `S(25731, 7)` |
| 10 | `0x40` | `0x9A` | `0x0F2C` | 7 | коэффициент |
| 11 | `0x40` | `0x9A` | `0x2518` | 219 (`0xDB`) | чётность EVEN (`y(2)` → `U(219)`) |
| 12 | `0x40` | `0xA4` | `0xFFFF` | 0 | DTR=0, RTS=0 (`b(false)`) |
| 13 | `0x40` | `0x9A` | `0x2727` | 257 | аппаратный RTS/CTS (`x(1)` → `T(257)`) |

Итог тот же, что у оригинала: **9600, 8 бит данных, 1 стоп-бит, чётность EVEN**.
Это не 8N1 — расхождение с распространённым мнением разобрано в
[resler-interface.md](resler-interface.md), раздел 1.4.

### 5.2 Обмен

| Направление | Метод JNI | Что делает |
|---|---|---|
| Чтение | `UsbDeviceConnection.bulkTransfer(epIn, byte[], 0, 512, 100)` | возвращает `0` при таймауте — верхний уровень видит «нет данных» |
| Запись | `bulkTransfer(epOut, byte[], 0, len, 1000)` | кадр I-Bus целиком, повтор при недописанном хвосте |
| Закрытие | `releaseInterface` + `close` | в `Drop` открытого порта |

Эндпоинты ищутся так же, как в оригинале: тип `2` (bulk), направление `128` (IN)
и `0` (OUT), первый найденный на интерфейсе 0.

## 6. Разрешение USB и что видит пользователь

1. Приложение не требует root и не просит `android.permission.USB_PERMISSION`
   (такого разрешения не существует — доступ выдаётся диалогом системы).
2. В манифесте объявлена фича `android.hardware.usb.host` (`required=true`):
   без OTG приложение в магазине не установится.
3. При первом подключении система показывает диалог; выбор запоминается для
   этого устройства до переподключения.
4. Пока порт не открыт, приложение работает в демо-режиме — интерфейс не
   блокируется.

## 7. Ограничения

| Ограничение | Причина | Что будет |
|---|---|---|
| Инициализация линии реализована только для CH34x (`1A86:xxxx`) | у CP210x/FTDI/PL2303 свои vendor-запросы | для них устройство открывается, но режим линии может не совпасть; в списке поддерживаемых они есть |
| Прошивка адаптера (bootloader `0xF0`) | требует DTR-импульса и таймингов | на Android не реализована, есть только на десктопе через COM-порт |
| Проверка на реальном телефоне | нет устройства | код компилируется и проходит `cargo check`, но не проверен на живой шине |
| Скриншоты Android-экранов | нет эмулятора/телефона | UI тот же, что на Windows (общий код `ibus-app`) |

## 8. Диагностика на телефоне

```bash
adb install -r dist/android/ibus-re.apk
adb logcat -s ibus:V RustStdoutStderr:V | grep -i -E "ibus|usb|ch340"
```

`ibus-usb` возвращает человекочитаемые ошибки, они попадают в журнал
приложения строкой «ошибка шины»:

| Сообщение | Что значит |
|---|---|
| `адаптер не найден: подключите Resler V7 (1A86:7523)` | OTG не подключён, кабель «только зарядка» или устройство не в списке |
| `разрешение на USB-устройство не выдано` | пользователь нажал «Запретить» или диалог не успел за 20 с |
| `openDevice вернул null` | устройство уже занято другим приложением |
| `у интерфейса нет bulk-эндпоинтов IN/OUT` | подключён не USB-serial, а другое устройство |
| `CH340: шаг инициализации «…» не удался` | адаптер не отвечает на vendor-запросы (неисправен или это CP210x) |
