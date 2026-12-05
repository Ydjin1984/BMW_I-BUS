# I-BUS RE

<p align="center">
  <img src="assets/logo.png" alt="I-BUS RE" width="420">
</p>

<p align="center">
  <a href="https://github.com/Ydjin1984/BMW_I-BUS/actions/workflows/build.yml"><img alt="build" src="https://github.com/Ydjin1984/BMW_I-BUS/actions/workflows/build.yml/badge.svg"></a>
  <img alt="platforms" src="https://img.shields.io/badge/Windows%20·%20Linux%20·%20Android-x64%20%2F%20arm64-3D8BFF">
  <img alt="rust" src="https://img.shields.io/badge/Rust-1.80%2B-black?logo=rust">
</p>

Реверс-инжиниринг оригинального Android-приложения **I-BUS App 2.2.1.4**
(`com.e39.ak.e39ibus.app`) до уровня исходного кода и новое кроссплатформенное
приложение **I-BUS RE** на Rust: ядро протокола шины BMW I-Bus, USB-интерфейс
Resler V7 и нативный интерфейс на Windows, Linux и Android.

## Установка

Готовые установщики лежат в [релизах](https://github.com/Ydjin1984/BMW_I-BUS/releases)
(их собирает GitHub Actions из этого репозитория).

| Платформа | Файл | Как поставить |
|---|---|---|
| **Windows 10/11 x64** | `I-BUS-RE-Setup-<версия>-x64.exe` | запустить мастер: ярлык в «Пуск», установка в `Program Files`, удаление через «Программы и компоненты» |
| Windows x64 без установки | `I-BUS-RE_<версия>_windows-x64-portable.zip` | распаковать, запустить `ibus-app.exe` |
| **Linux x64** | `I-BUS-RE_<версия>_amd64.deb` | `sudo apt install ./I-BUS-RE_<версия>_amd64.deb` — появится в меню приложений |
| Linux x64 без установки | `I-BUS-RE_<версия>_amd64.AppImage` | `chmod +x` и запустить |
| **Android** (магнитола, телефон, планшет) arm64 | `I-BUS-RE_<версия>_android-arm64.apk` | открыть файл на устройстве, разрешить установку из этого источника |

Иконка одна и та же во всех сборках — `assets/windows/ibus-app.ico` для Windows,
PNG в `assets/linux/` для Linux, `mipmap-*` в `assets/android/` для Android.
При запуске сначала показывается логотип без фона (2 секунды, пропускается
клавишей или кликом), затем открывается интерфейс.

<p align="center">
  <img src="docs/screenshots/00-splash.png" alt="Экран запуска" width="720">
</p>

## 1. Что уже сделано

| Направление | Результат |
|---|---|
| DEX → исходники | JADX 1.5.6, 1695 файлов; строки расшифрованы (5109 подстановок, 4884 уникальные строки) |
| Имена классов | восстановлены из `compiled from:` — 145 классов (`docs/class-map.md`) |
| Протокол шины | формат кадра, XOR, подтверждение эхом, повторы, CTS (`docs/protocol-ibus.md`) |
| Исходящие команды | ~150 кадров + шаблоны (`docs/ibus-outgoing.md`) |
| Входящие сообщения | 17 адресов, ~50 команд, формулы пересчёта (`docs/ibus-incoming.md`) |
| USB-интерфейс Resler V7 | открытие порта, 20 команд, статусы, прошивка (`docs/resler-interface.md`) |
| Диагностика | память ошибок, 1545 кодов в 38 таблицах (`docs/diagnostics.md`, `docs/diagnostics-codes.md`) |
| UI/настройки | 13 экранов, 302 настройки, полнота русского 47,9 % (`docs/ui-inventory.md`) |
| Приложение | Rust: `ibus-core` (протокол, адаптации, 1545 кодов) + `ibus-app` (GUI) + `ibus-usb` (USB-OTG) + `ibus-android` (APK), 7 экранов, демо-режим и реальная шина |
| Установщики | Inno Setup (Windows), `.deb` + AppImage (Linux), подписанный APK (Android) — сборка в GitHub Actions |

## 2. Структура репозитория

```
├─ rust/                        новый клиент на Rust
│  ├─ crates/ibus-core/         протокол: кадры, адреса, команды, адаптации, база кодов
│  ├─ crates/ibus-app/          GUI (egui/eframe): экраны, тема, заставка, транспорт
│  ├─ crates/ibus-usb/          USB-OTG на Android: JNI к android.hardware.usb, CH340
│  └─ crates/ibus-android/      точка входа APK: NativeActivity + cdylib
├─ assets/                      исходники иконок и готовые наборы:
│  ├─ src/                      ico-256.png, splash-original.png (от дизайнера)
│  ├─ windows/ibus-app.ico      иконка EXE и установщика (16…256)
│  ├─ linux/ibus-re-*.png       иконки для .desktop / AppImage
│  ├─ android/mipmap-*/         значки APK
│  └─ logo.png                  логотип без фона (экран запуска)
├─ installer/                   установщики: windows/ibus-re.iss,
│                               linux/ibus-re.desktop + build-packages.sh
├─ android/ibus-release.jks     ключ подписи APK (обновления ставятся поверх)
├─ tools/make-assets.py         пересборка всех иконок и логотипа из assets/src
├─ scripts/                     сборка под Windows/Linux/Android, снимки экрана
├─ docs/                        отчёт по реверс-инжинирингу
├─ sources/                     декомпилированный оригинал (читаемый, со строками)
└─ work/                        рабочие материалы: JADX, apktool, инструменты
```

## 3. Как собрать

```powershell
# Windows (x64) + установщик Inno Setup
pwsh -File scripts\build-windows.ps1
# результат: dist\ibus-app.exe, dist\installers\I-BUS-RE-Setup-0.1.0-x64.exe
```

```bash
# Linux: .deb + AppImage (нужен dpkg-dev)
sudo apt install libx11-dev libxkbcommon-dev libwayland-dev libgl1-mesa-dev libudev-dev dpkg-dev
cargo build --release -p ibus-app --manifest-path rust/Cargo.toml
cp rust/target/release/ibus-app dist/ibus-app
bash installer/linux/build-packages.sh dist/ibus-app
# без Linux-машины: WSL + scripts/build-linux-wsl.sh (сборка и тесты),
# scripts/capture-linux-wsl.sh (снимок окна под Xvfb)
```

```bash
# Android (APK arm64). Скрипт сам собирает недостающий ключ подписи.
pwsh -File scripts\build-android.ps1      # Windows: SDK/NDK ставит setup-android-sdk.ps1
bash scripts/build-android.sh             # Linux/macOS
adb install -r dist/android/ibus-re.apk
```

Иконки и логотип пересобираются одной командой (нужны Python 3 и Pillow):

```bash
python tools/make-assets.py
```

Требования: Rust 1.80+; для Windows ничего дополнительно (WebView/GTK не нужны —
egui рисует сам), для установщика — Inno Setup 6.

## 4. Как пользоваться

1. Подключите USB-адаптер Resler (CH340, `1A86:7523`) к компьютеру или магнитоле.
2. `Настройки → Порт` — выберите COM-порт, скорость 9600, поток RTS/CTS.
3. «Подключиться». Приложение само начнёт опрос: скорость/обороты (каждые 400 мс),
   температура ОЖ (2 с), LCM/напряжение (1 с), температура БК (3 с).
4. Без адаптера работает **демо-режим** — весь интерфейс с имитацией данных.

### Порты и параметры линии

| Параметр | Значение | Источник |
|---|---|---|
| Скорость | 9600 | `UsbService.java:1008` |
| Данные | 8 бит | `UsbService.java:1009` |
| Чётность | **Even (8E1)** | `x.y(2)` → PARITY_EVEN, `UsbService.java:1011` |
| Стоп-биты | 1 | `UsbService.java:1010` |
| Поток | RTS/CTS (по умолчанию) | `key_flowcontrol`, `UsbService.java:1013-1018` |
| Подтверждение | эхо кадра, ≤3 повтора по 50 мс | `UsbService.java:682-737` |

## 5. Что делает приложение

* **Обзор** — приборы (скорость, обороты, передача), температуры, запас хода,
  напряжение, график скорости за 2 минуты, быстрые действия.
* **Данные** — таблица живых значений и «эксперт»: ручная отправка любого кадра
  с автоматическим расчётом длины и контрольной суммы.
* **Ошибки** — чтение/стирание памяти ошибок по ЭБУ (`3F 04 <ЭБУ> 04|05 <i>`),
  сводка по блокам, активные/спорадические коды.
* **Сервис** — интервалы ТО, сведения IKE (`0x54`), реальные сбросы БК (расход 1/2,
  средняя скорость), лимит скорости, адаптация одометра, сброс счётчиков V7.
* **0–100** — замер разгона по скорости из IKE, сплиты 30/50/60/80/100, история.
* **Настройки** — порт, скорость, поток, язык (RU/EN/DE), единицы, режим.
* **Журнал** — обмен в hex, пауза, экспорт в файл.

## 6. Ключевые находки реверса

* Шина: `[src][len][dst][cmd][data…][xor]`, `len = всего−2`, XOR всех байт кроме
  последнего — подтверждено тестами на реальных кадрах из APK.
* Приложение общается с IKE через «виртуальное устройство» **0xBF** (запросы
  `BF 03 80 16` / `BF 03 80 1D`), а данные БК запрашивает как **GT 0x3B**.
* Диагностика: запросы уходят с адреса **0x3F**, ответы приходят на **0x3F**
  командой **0xA0**; «пусто» у GM — отдельная команда **0xB0**.
* В оригинале **ветки разбора кодов ошибок недостижимы**: флаги `r1.c.i0/j0/k0/g0`
  нигде не выставляются в `true` — экран памяти ошибок фактически не работал.
* Интерфейс Resler V7 = CH340 `1A86:7523`; режим V7 включается только после
  ответа адаптера на DTR-импульс.
* Русский перевод в оригинале покрывает лишь 47,9 % используемых строк,
  с смысловыми ошибками («Control» → «Вентиляция»).

## 7. Ограничения и что дальше

* Проверка на реальном автомобиле не выполнялась — протокол восстановлен из кода;
  первое подключение стоит делать с открытым журналом.
* Формат ответов БК (текстовый) разобран частично: температура/расход/запас
  показываются из кадров IKE/LCM и демо-данных.
* **Сброс адаптаций АКПП/движка через I-Bus невозможен** — таких команд нет ни
  в оригинале, ни в шине: нужен доступ к ЭБУ по диагностической линии (разбор
  доказательств — `docs/adaption-reset.md`). В приложении вместо фиктивных
  кнопок стоят реальные операции: сбросы расхода 1/2 и средней скорости,
  лимит скорости, запрос сведений об автомобиле, адаптация одометра.
* Не реализованы: экран статуса V7 (данные разобраны в
  `docs/resler-interface.md`) и прошивка адаптера. USB-OTG на Android
  **реализован** — JNI-слой `crates/ibus-usb` (без Java-кода в APK), см.
  `docs/android.md`.
* Linux: бинарник собран и запущен (Ubuntu в WSL, Xvfb) — см.
  `docs/screenshots/06-linux.png`. Android: APK собирается и подписывается,
  установка на магнитолу и обмен с живым адаптером ещё не проверялись.

## 8. Документация

Начните с [`docs/00-index.md`](docs/00-index.md).

* [`docs/adaption-reset.md`](docs/adaption-reset.md) — сбросы, адаптация
  одометра, сведения о ТО и что через I-Bus в принципе недоступно.
* [`docs/build.md`](docs/build.md) — что проверено по платформам (Windows,
  Linux, Android), команды сборки, состав тестов.
* [`docs/android.md`](docs/android.md) — APK: NDK, ключ подписи, USB-OTG.

## 9. Скриншоты

| Обзор | Память ошибок |
|---|---|
| ![Обзор](docs/screenshots/01-overview.png) | ![Ошибки](docs/screenshots/02-diagnostics.png) |

| 0–100 | Данные и «эксперт» |
|---|---|
| ![0-100](docs/screenshots/03-sport.png) | ![Данные](docs/screenshots/04-data.png) |

| Сервис | Настройки |
|---|---|
| ![Сервис](docs/screenshots/05-service.png) | ![Настройки](docs/screenshots/07-settings.png) |

| Журнал обмена |
|---|
| ![Журнал](docs/screenshots/08-log.png) |

Снимки сделаны скриптом `scripts/screenshot.ps1` (окно поднимается поверх,
снимается клиентская область, размер окна задаётся параметрами). Снимок
Linux-сборки под Xvfb — `docs/screenshots/06-linux.png`; он сделан на более
ранней версии интерфейса и оставлен как доказательство запуска на Linux.

## 10. Лицензия и правовая оговорка

Код нового приложения — MIT. Материалы разбора (`sources/`, `work/`, оригинальный
APK) принадлежат правообладателю I-BUS App и выложены исключительно как результаты
исследования для совместимости; для коммерческого использования требуется
разрешение правообладателя.
