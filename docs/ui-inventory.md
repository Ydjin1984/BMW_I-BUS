# Инвентарь интерфейса и настроек I-BUS App 2.2.1.4

Разбор приложения `com.e39.ak.e39ibus.app` (BMW E39, Android, управление шиной I-BUS через USB‑адаптер Resler). Документ описывает то, что реально есть в APK: экраны, вкладки, 302 настройки, локализацию и графику. Всё взято из распакованных ресурсов и декомпилированного кода, ссылки вида `файл:строка` даны по месту.

Главный вывод: приложение — это один экран с ящиком навигации и четырьмя «табами», плюс 12 второстепенных экранов и 302 настройки в двух независимых деревьях. Русский перевод покрывает **596 из 1245** строк, которые реально использует интерфейс (47,9 %), при этом часть названий экранов осталась на английском.

## 1. Обзор: как устроен интерфейс

```mermaid
flowchart TD
    MA["MainActivity<br/>ящик навигации + Toolbar 30 dp"]
    MA --> OBC["TabFragment (x2)<br/>4 вкладки: BC / Control / PDC / OBD"]
    MA --> SP["SportMode (u2)<br/>7 стрелочных приборов"]
    MA --> FM["FaultMemory (r1.c)<br/>память ошибок"]
    MA --> COD["CodingFragment (c1)<br/>кодирование блоков"]
    MA --> VI["TabFragmentVehicleInfo (z2)<br/>3–4 вкладки"]
    MA --> LC["LightControl (v1)<br/>ручное управление светом"]
    MA --> DSP["TabFragmentDSP (y2)<br/>3 вкладки эквалайзера"]
    MA --> EXP["ExpertFragment (m1.a)<br/>лог I-BUS и отправка"]
    MA --> SET["ActivityA → PrefsFragment<br/>два дерева настроек"]
    MA --> UNL["TestActivity<br/>активация"]
    MA --> ABT["ActivityE<br/>о программе"]
    OBC --> BC["Bordcomputer (j2.a)"]
    OBC --> CTL["Control (j2.b)"]
    OBC --> PDC["PDC (j2.e)"]
    OBC --> OBD["OBDFragment (j2.d)"]
    VI --> INFO["VehicleInfo (r1.g)"]
    VI --> SERV["ServiceInfo (r1.f)"]
    VI --> CC["CheckControl (r1.a)"]
    VI --> LI["LightsInfo (r1.d)"]
```

Три вещи, которые задают всю компоновку:

1. **Один хост.** `MainActivity` — единственный «настоящий» экран (`AndroidManifest.xml`,`<activity android:name=".MainActivity"`); всё остальное подставляется в `R.id.container` (`MainActivity.java:2704`, `:2715`, `:2744`, `:2755`, `:2767`, `:2781`, `:2809`).
2. **Ящик навигации всегда один и тот же файл** — `activity_main_drawer_expert.xml` (`MainActivity.java:3098`), а пункты не «собираются по темам», а скрываются/показываются кодом.
3. **Toolbar фактически декоративный**: высота 30 dp, цвет заголовка прозрачный, текст-заглушка по-немецки `Hier sollte kein Text stehen` (`res/layout/activity_main.xml:6`). Заголовок каждого экрана ставится вручную через `((MainActivity) o()).J().y(...)` — например, `c1.java:2062`, `v1.java:1864`, `r1/c.java:1274`.

## 2. Источники и методика

| Что | Где лежит | Замечание |
|---|---|---|
| Манифест | `work/apktool/AndroidManifest.xml` | 13 объявленных activity (включая тестовые и ACRA), 5 service, 2 receiver, 18 разрешений |
| Ресурсы | `work/apktool/res/` | имена файлов обфусцированы, содержимое — нормальный XML |
| Код | `work/src2/com/e39/ak/e39ibus/app/` | JADX-комментарии `compiled from:` сохранили исходные имена классов |
| Строки | `res/values/strings.xml` (1428), `values-de` (1029), `values-ru` (719) | базовый язык — английский |
| Настройки | `res/xml/preferences.xml`, `preferences_interface.xml`, `preferences_sport_mode.xml`, `preferences_mfl.xml`, `preferences_widget.xml` | найдены по содержимому (`<PreferenceScreen>`), а не по имени |

Классы сопоставлены с экранами по комментариям JADX: `x2` → `TabFragment`, `u2` → `SportMode.kt`, `r1/c` → `FaultMemory`, `c1` → `CodingFragment`, `z2` → `TabFragmentVehicleInfo`, `j2/a` → `Bordcomputer`, `j2/b` → `Control`, `j2/e` → `PDC`, `j2/d` → `OBDFragment`, `v1` → `LightControl`, `y2` → `TabFragmentDSP`, `m1/a` → `ExpertFragment`, `n1` → `HeightControl`, `o2` → `PDCView`, `k2` → `OpenedDoors`, `y0` → `CD_Changer_Fragment`, `a2` → `MIDFragment`.

Объём графики: 248 файлов в `res/layout/`, 891 уникальное имя drawable в `drawable`, `drawable-nodpi`, `drawable-xhdpi`.

## 3. Карта экранов

### 3.1 Пункты бокового меню

Порядок — как в `res/menu/activity_main_drawer_expert.xml:4-21`. Первая группа (8 пунктов) — функциональные экраны, вторая (4) — служебные.

| № | id пункта | Подпись (EN / RU из ресурсов) | Класс | Что показывает |
|---|---|---|---|---|
| 1 | `nav_mainscreen` | OBC Screen / Борткомпьютер | `x2` TabFragment | 4 вкладки: бортовой компьютер, управление, парктроник, OBD |
| 2 | `nav_sportmode` | Sport mode / Спорт модуль | `u2` SportMode | 7 стрелочных приборов: ОЖ, наддув, масло, скорость, мощность, момент, обороты (`res/layout/sport_mode.xml:5-9`) |
| 3 | `nav_faultmemory` | Fault Memory / — (не переведено) | `r1.c` FaultMemory | список блоков, коды ошибок, счётчики, удаление (`res/layout/fragment_fault_memory.xml`) |
| 4 | `nav_coding` | Coding / Кодирование | `c1` CodingFragment | кодирование LCM, DSP, PDC, GM; чтение/запись кодировки (`res/layout/fragment_coding_lcm.xml`, `fragment_coding_dsp.xml`, `fragment_coding_pdc.xml`, `fragment_coding_box.xml`) |
| 5 | `nav_vehicle_info` | Vehicle information / Информация об автомобиле | `z2` + `r1.*` | 3–4 вкладки: Info, Service, CheckControl, Lights |
| 6 | `nav_light_control` | Light control / Управление освещением(режим стробоскопов) | `v1` LightControl | ручное включение света, запись сцен CH/LH, сохранение в памяти (`res/layout/fragment_light_control.xml`) |
| 7 | `nav_dsp` | DSP / DSP | `y2` TabFragmentDSP | 3 вкладки: эквалайзер, зал, тон (`res/layout/fragment_tab_dsp.xml`) |
| 8 | `nav_update` | Update / Обновление | `p028.h` UpdateCheck | проверка обновлений приложения (`MainActivity.java:2786`) |
| — | `nav_v7update` | Firmware Update (захардкожено, скрыт) | `p028.e` FirmwareUpdateCheck | прошивка модуля Resler (`MainActivity.java:2788`) |
| 9 | `nav_settings` | Settings / Настройка | `ActivityA` + `PrefsFragment` | два дерева настроек (`MainActivity.java:2798-2800`) |
| 10 | `nav_expert` | Expert mode / Expert mode (не переведено) | `m1.a` ExpertFragment | лог I-BUS, отправка лога письмом (`res/layout/fragment_expert.xml`) |
| 11 | `nav_unlock` | Unlock / Активировать | `TestActivity` | активация приложения по VIN (`p028/TestActivity.java`) |
| 12 | `nav_about` | About / О Программе | `ActivityE` | версия, VIN, статус активации, письмо разработчику, лицензии OSS (`res/layout/about.xml`) |

Пункты 1–8 иконки имеют, 9–12 — тоже; иконки перечислены в разделе 7.

Условия видимости (важно для повторения логики):

| Пункт | Условие | Код |
|---|---|---|
| `nav_faultmemory` | удаляется, если ЭБУ не поддерживается | `MainActivity.java:3115-3116` |
| `nav_dsp` | удаляется, если модуль не готов (`CHECK_READY`) | `MainActivity.java:305-306` |
| `nav_expert` | виден при включённой настройке Expert mode | `MainActivity.java:3325`, ключ `Expert mode` (по умолчанию `false`) |
| `nav_v7update` | виден при наличии модуля Resler | `MainActivity.java:3326` |

### 3.2 Вкладки главного экрана (OBC Screen)

Адаптер `g2` (`g2.java:18-55`) отдаёт 4 страницы; названия — `Tab1`, `Tab2`, `Tab3` и жёстко зашитое `"OBD"`.

| Индекс | Подпись EN / RU | Фрагмент | Содержимое |
|---|---|---|---|
| 0 | On-board computer / Борткомпьютер | `j2.a` Bordcomputer | таблица значений БК (раздел 4) |
| 1 | Control / Вентиляция (ошибка перевода) | `j2.b` Control | таймеры 1–2, aux heat/vent, складывание зеркал, кабриолет, ограничитель скорости, CD‑чейнджер, кнопка «в серию» (`res/layout/fragment_control.xml`) |
| 2 | PDC / Парктроник | `j2.e` PDC | картинка авто с зонами парктроника (`res/layout/fragment_pdc.xml`, `fragment_pdc_vert.xml`, `fragment_pdc_no_gradient.xml`) |
| 3 | OBD | `j2.d` OBDFragment | страницы OBD-данных, импорт, удаление (`res/layout/fragment_obd.xml`) |

Вкладки не статичны: индексы пересчитываются в `x2.z0()` по настройкам `Show Control screen`, `Show PDC screen`, `Show OBD Screen`, а отключённая вкладка получает индекс-заглушку `10` (`x2.java:272-286`).

### 3.3 Вкладки «Информация об автомобиле»

Адаптер `i2` (`i2.java:18-60`) даёт 4 вкладки для машин с Check-Control и 3 — без него.

| Индекс | Подпись EN / RU | Фрагмент | Содержимое |
|---|---|---|---|
| 0 | Info / Информация | `r1.g` VehicleInfoFragment | VIN, пробег, язык, служебные данные (`res/layout/fragment_vehicleinfo.xml`) |
| 1 | Service / Сервис | `r1.f` ServiceInfoFragment | тормозная жидкость, масло, ОЖ, Vehicle Check + дата следующего ТО (`res/layout/fragment_serviceinfo.xml:5-16`) |
| 2 | CheckControl / — (не переведено) | `r1.a` CheckControlFragment | активные сообщения Check-Control (`res/layout/fragment_check_control.xml`) |
| 3 | Lights / Свет | `r1.d` LightsInfoFragment | активные источники света (`res/layout/fragment_lightsinfo.xml`) |

### 3.4 Вкладки DSP

Адаптер `h2` (`h2.java:18-44`): Equalizer / Room-Echo / Tone → `f1.b.a`, `f1.b.b`, `f1.b.c` (`res/layout/fragment_dsp_equalizer.xml`, `fragment_hall.xml`, `fragment_tone.xml`).

### 3.5 Экраны вне меню

| Класс | Как открывается | Что показывает |
|---|---|---|
| `n1` HeightControl | из настроек (пункт «Height in calculation») и из БК | ползунок/кнопки подъёма-спуска, предупреждение об эксперименте (`res/layout/height_control.xml`) |
| `o2` PDCView | по broadcast от парктроника (`n2.java:196`) | всплывающая картинка парктроника |
| `k2` OpenedDoors | рисуется поверх БК-экрана | открытые двери/капот/багажник поверх фото авто |
| `y0` CD_Changer_Fragment | кнопка «CD changer» во вкладке Control | управление CD‑чейнджером (`res/layout/fragment_cd_changer.xml`) |
| `a2` MIDFragment | кнопка MID во вкладке Control, пункт настроек | эмуляция MID-запросов, 14 кнопок (`res/layout/mid_view.xml`) |
| `s1.a` AppListFragment | кнопка AppOverview на БК (`MainActivity.java:2234`) | сетка установленных приложений для быстрого запуска (`res/layout/fragment_applist.xml`) |
| `t1.d` V7StatusFragment | пункт меню «Resler Module States» | статус модуля, чтение времени/последовательностей (`res/layout/interface_settings.xml`) |
| `z1` MFLPreference | пункт «Steering Wheel Button Settings» | настройка кнопок руля (`res/layout/app_list_.xml`) |
| `r2` PreferencesSportMode | меню на экране Sport mode | настройки приборов (`preferences_sport_mode.xml`) |
| `t1.a.a` PreferencesV7 | из «Resler Module Settings» | настройки модуля (`preferences_interface.xml`) |
| `Widget.ActivityWidget` | конфигурация виджета | выбор значений виджета (`preferences_widget.xml`) |
| `ListFileActivity` | выбор файла при импорте | файловый менеджер |
| `b3` TimePickerFragment | диалог выбора времени | таймеры, время CH/LH |

## 4. Что показывает главный экран

Экран БК выбирает один из шести layout по настройке `On-board computer` (`j2/a.java:7420-7435`), значение по умолчанию — `0`.

| Значение настройки | Подпись в списке | Layout |
|---|---|---|
| `0` | BC High | `res/layout/fragment_high_bc.xml` |
| `5` | BC High wide | `res/layout/fragment_high_bc_wide.xml` |
| `1` | BC Low | `res/layout/fragment_low_bc2.xml` |
| `2` | Old BC high design | `res/layout/fragment_high_bc_old.xml` |
| `3` | Old BC low design | `res/layout/fragment_low_bc.xml` |
| `4` | Splitscreen | `res/layout/splitscreen.xml` |

Вариант «BC High» (`res/layout/fragment_high_bc.xml`) показывает:

| Строка | Что за значение | Ссылка |
|---|---|---|
| Range | запас хода, с прогресс-баром | `fragment_high_bc.xml:16` |
| Speed | текущая скорость | `:23` |
| Outd. temp. | наружная температура | `:32` |
| Eng. speed | обороты + полоса | `:39` |
| Cons. 1 | средний расход 1 + кнопка сброса | `:49` |
| Fuel level | уровень топлива + полоса | `:57` |
| Cons. 2 | средний расход 2 + кнопка сброса | `:67` |
| Voltage | напряжение бортсети | `:75` |
| Aver. speed | средняя скорость + сброс | `:84` |
| Oil temp. | температура масла + полоса | `:92` |
| Mileage | пробег | `:102` |
| Coolant | температура ОЖ + полоса | `:109` |
| Engine / boost / power | готовность двигателя, наддув, мощность | `:119` |
| Doors | фото авто с открытыми дверями (`Door_FL/FR/RL/RR/TR/BO/SD`) | `res/layout/fragment_low_bc.xml:39-46` |
| indicators / lights_front / lights_back | значки индикации и активных ламп | `fragment_high_bc.xml:157-159` |
| internal_temp | температура в салоне (настройка «Indoor temperature») | `fragment_high_bc.xml:156` |
| Track info | исполнитель/трек, кнопки перелистывания, прогресс | `:9` |
| textClock / location / cpu_info | часы, координаты, загрузка CPU | `res/layout/fragment_low_bc.xml:61-64` |
| dspbutton / lock / appoverview | кнопка DSP, замок, обзор приложений | `fragment_high_bc.xml:162`, `:163`, `:171` |

«BC Low» (`fragment_low_bc.xml`) — тот же набор в виде двух колонок с абсолютными отступами (`marginStart="180.0dp"`, `layout_marginEnd="260.0dp"` и т.п., `fragment_low_bc.xml:13-16`) и повёрнутым на 90° фото авто (`:39`).

Дополнительно на БК накладываются: открытые двери (`k2`), активные источники света (`s0` ActiveLights — `s0.java:38-42`), снег в «Christmas Mode» (`res/layout/snowfall.xml`, `j2/a.java:3044`) и всплывающее окно расхода (`res/layout/alert_consumption.xml`, `j2/a.java:6924`).

## 5. Настройки

### 5.1 Как устроено дерево

Настроек два независимых корня, и это не версии одного файла, а два разных дерева: `preferences.xml` (192 записи, общие настройки приложения) и `preferences_interface.xml` (81 запись, настройки модуля Resler). Оба грузятся одним классом `PrefsFragment`, какой именно — решает `rootKey` в Bundle (`PrefsFragment.java:3473-3481`, `ActivityA.java:84-93`).

```mermaid
flowchart LR
    A["ActivityA — экран Настройки"] --> B["PrefsFragment"]
    B --> C{"rootKey из Bundle"}
    C -->|"main screen"| D["res/xml/preferences.xml<br/>192 настройки, 30 разделов"]
    C -->|"Resler Module Settings"| E["res/xml/preferences_interface.xml<br/>81 настройка"]
    C -->|"main screen (MFL)"| F["res/xml/preferences_mfl.xml<br/>10 настроек"]
    S["SportMode → меню"] --> G["res/xml/preferences_sport_mode.xml<br/>18 настроек"]
    W["Конфигурация виджета"] --> H["res/xml/preferences_widget.xml<br/>1 настройка"]
    B --> I["Поиск по настройкам<br/>SearchPreference"]
    I --> D
    I --> E
    I --> F
```

Поиск индексирует три дерева сразу (`PrefsFragment.java:3490-3492`), поэтому найденная настройка может находиться в любом из них.

### 5.2 Сводка по типам

| Тип | Кол-во | Комментарий |
|---|---|---|
| `CheckBoxPreference` | 117 | основной тип |
| `ListPreference` | 51 | часть списков заполняется кодом (USB-устройства, модели, языки) |
| `Preference` | 46 | кнопки-переходы и диалоги (время, размеры, импорт) |
| `EditTextPreference` | 38 | числа, коэффициенты |
| `MultiSelectListPreference` | 27 | наборы флагов |
| `SwitchPreference` | 21 | те же чекбоксы, но другого вида |
| `ColorPickerPreference` | 1 | `Background color` |
| `SearchPreference` | 1 | строка поиска |
| **Всего** | **302** | из них 289 уникальных ключей |

Отдельно: **13 ключей встречаются дважды** — одна и та же настройка показана на двух экранах (см. 5.7).

### 5.3 Главные настройки приложения (`preferences.xml`)

Раздел открывается пунктом меню «Settings». Внутри — 11 верхнеуровневых разделов: General app settings, Resler Module Settings (переход), On-board computer, IKE Settings, Light functions, PDC and reverse, GPS data, Central locking system, Coming/Leaving Home, DSP, Other (`preferences.xml:5-252`).

#### 5.3.1 General app settings — 21 + 8 (Units)

Файл: `res/xml/preferences.xml:5-41`. Подпись раздела «General app settings», summary «Settings that change the entire app».

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `USB connected` | switch | USB Connection | `false` | ✓ | статус подключения адаптера; переключатель открывает/закрывает USB |
| `USB device` | list | USB device | — | ✓ | выбор конкретного USB-устройства из списка |
| `Ignore USB Port` | check | Ignore USB Port | `false` | — | не реагировать на порт USB |
| `language` | list | Change language | — | ✓ | язык интерфейса, 22 варианта (`arrays.xml:728`) |
| `Font size` | list | Font size | `22` | ✓ | размер шрифта БК |
| `Theme` | list | Themes | `Dark` | ✓ | тема: Dark, Light, White, Red, Blue, Green, Yellow (`arrays.xml:810`) |
| `Automatic theme change` | check | Automatic theme change | `false` | — | переключать тему по времени суток |
| `Fullscreen` | check | App fullscreen | `false` | ✓ | полноэкранный режим |
| `Force Landscape Mode` | check | Force Landscape Mode | `true` | — | принудительный ландшафт |
| `BootStart` | check | Automatic start at reboot | `false` | ✓ | старт при загрузке ГУ |
| `Automatic App Start from USB` | check | Automatic App Start from USB | `true` | — | запуск при подключении адаптера |
| `Start delay` | кнопка | App start delay | — | ✓ | задержка автозапуска, сек |
| `Update check` | check | Update check at start | `true` | ✓ | проверять обновления при старте |
| `Music broadcast pop-ups` | check | Music broadcast pop-ups | `false` | ✓ | всплывающие уведомления о треках |
| `Switch title artist` | check | Switch title and artist order | `false` | ✓ | менять местами исполнителя и название |
| `DAB Broadcasts` | multi | Select DAB+ Broadcasts | пусто | ✓ | какие DAB-каналы слушать |
| `Media Session Listener` | check | Media Session Listener | `false` | — | читать метаданные из MediaSession |
| `BMWModel` | list | Change model series | — | ✓ | серия авто (влияет на картинки и команды) |
| `Toolbar size` | кнопка | Toolbar size | — | ✓ | высота панели инструментов |
| `App settings` | кнопка | Import/Export App settings | — | ✓ | импорт/экспорт всех настроек |
| `Delete App data` | кнопка | Delete App data | — | ✓ | сброс данных приложения |

Units (`preferences.xml:25-36`):

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `SpeedUnit` | list | Speed | `km/h` | ✓ | км/ч или mph |
| `ConsumptionUnit` | list | Consumption | `l/100` | ✓ | л/100 км, км/л, mpg |
| `Unit fuel level` | list | Fuel level | `l` | ✓ | литры или галлоны |
| `RangeUnit` | list | Distance | `km` | ✓ | км или мили |
| `TemperatureUnit` | list | Temperature | `°C` | ✓ | °C или °F |
| `TimeUnit` | list | Time | `24h` | ✓ | 24- или 12-часовой формат |
| `Convert OEM OBC Units` | multi | Convert OEM OBC Units | пусто | ✓ | какие величины конвертировать в родном БК |
| `MPG USA` | check | Gallons USA | `true` | ✓ | американский галлон для mpg |

#### 5.3.2 On-board computer — 33

Файл: `res/xml/preferences.xml:43-109`. Это настройки того самого главного экрана.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Progress bar transparency` | edit | Progress bar transparency | `0` | ✓ | прозрачность полос-индикаторов |
| `OBC space` | edit | OBC space | `30/50/50` | ✓ | отступы таблицы БК, три числа |
| `Text space to bottom` | edit | Text space to bottom | `0` | — | отступ текста снизу |
| `On-board computer` | list | On-board computer | `0` | ✓ | выбор layout БК (BC High … Splitscreen) |
| `Low BC Calculation` | check | Low OBC Calculation | `false` | — | считать «низкий» БК |
| `Reset buttons` | check | Show reset buttons | `false` | ✓ | показывать кнопки сброса расхода |
| `Prog` | multi | Prog function | пусто | ✓ | что делает кнопка Prog |
| `Code` | edit | Code | — | ✓ | 4-значный код БК |
| `Automatic Code` | check | Automatic set of code | `false` | ✓ | подставлять код автоматически |
| `Coolant Colors` | check | Temperature color change | `true` | ✓ | красить значения температуры по порогам |
| `Coolant operating temperature` | edit | Coolant operating temperature | `95` | ✓ | рабочая температура ОЖ, °C |
| `OilTemp` | list | Oil temperature | `logarithm` | ✓ | способ расчёта температуры масла |
| `Oil temp calculation factor` | edit | Oil temp calculation factor | `1.0` | ✓ | поправочный коэффициент |
| `VoltageCalc` | edit | Voltage calcuation factor. > 1.0 reduce value | `1.0` | ✓ | коэффициент расчёта напряжения |
| `Maximum fuel level` | edit | Maximum fuel level | `65` | ✓ | объём бака, л |
| `Maximum engine speed` | edit | Maximum engine speed [rpm] | `6500` | ✓ | отсечка для шкалы оборотов |
| `Warning gong` | check | Warning gong | `false` | ✓ | звуковой сигнал предупреждений |
| `Gong RPM` | edit | Gong engine speed | `3000` | ✓ | при каких оборотах пищать |
| `Show warning notifications` | check | Show warning notifications | `true` | ✓ | показывать предупреждения |
| `Track info position` | list | Track info position | — | ✓ | где показывать трек |
| `Track control buttons` | check | Track control buttons | `true` | ✓ | кнопки перелистывания трека |
| `Font size 2` | list | Font size small elements | — | ✓ | размер мелких надписей |
| `Clock format` | list | Clock format | — | ✓ | формат часов на экране |
| `Widget values` | multi | Widget data | пусто | ✓ | какие значения попадут в виджет |
| `MID Requests` | check | Emulate MID requests | `false` | ✓ | эмулировать MID-запросы |
| `Mileage adaption` | list | Mileage adaption | — | ✓ | поправка пробега |
| `Save latest OBC data` | check | Save latest OBC data | `false` | ✓ | сохранять последние данные БК |
| `CPU Info` | check | CPU Info | `false` | — | показывать загрузку CPU |
| `Indoor temperature` | check | Indoor temperature | `true` | — | показывать температуру в салоне |
| `Indoor temperature position` | edit | Indoor temperature position | `0` | — | позиция этой строки |
| `Long press on vehicle picture` | list | Vehicle picture long press | — | — | действие по долгому нажатию на фото авто |
| `Double click on vehicle picture` | list | Double click on vehicle picture | — | — | действие по двойному клику |
| `Christmas Mode` | check | Christmas Mode | `false` | — | снег поверх экрана |

Background (`preferences.xml:103-107`):

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Background image` | кнопка | Background image | — | — | своя подложка экрана БК |
| `Background image transparency` | кнопка | Background image transparency | — | — | прозрачность подложки |
| `Background color` | color | Background color | `0` | — | цвет фона с альфой |

Power settings (`preferences.xml:45-59`) — физика расчёта мощности и разгона:

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Power unit` | check | Power unit in hp | `true` | ✓ | л.с. вместо кВт |
| `Maximum power` | edit | Maximum power | `170` | ✓ | паспортная мощность |
| `Torque unit in ft·lb` | check | Torque in Nm or ft·lb | `true` | ✓ | момент в Н·м или ft·lb |
| `Maximum torque` | edit | Maximum torque | `300` | — | паспортный момент |
| `Vehicle weight` | edit | Weight of vehicle | `1700` | ✓ | масса, кг |
| `CW Value` | edit | CW Value | `0.29` | ✓ | коэффициент сопротивления |
| `Frontal area` | edit | Frontal area of vehicle | `2.17` | ✓ | площадь лобового сечения, м² |
| `Air density` | edit | Air density | `1.2` | ✓ | плотность воздуха |
| `Rolling resistance` | edit | Rolling resistance | `0.015` | ✓ | сопротивление качению |
| `Earth acceleration` | edit | Earth acceleration [m/s²] | `9.81` | ✓ | ускорение свободного падения |
| `Height in calculation` | check | Use height in calculation | `false` | ✓ | учитывать высоту; открывает HeightControl |

Engine warm up settings (`preferences.xml:60-69`) — поправки расчёта прогрева:

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `M model` | check | M model | `false` | ✓ | поправка для M-моделей |
| `Odometer factor` | check | More than 200000 km (124274 miles) | `false` | ✓ | поправка для больших пробегов |
| `Gearbox factor` | check | Automatic gearbox | `false` | ✓ | поправка для АКПП |
| `Fuel factor` | list | Fuel type | `1.0` | ✓ | тип топлива |
| `Oil amount` | list | Oil amount in engine | `1.0` | ✓ | объём масла в двигателе |
| `Oil Visco Factor` | list | Oil viscosity | `1.05` | ✓ | вязкость масла |

#### 5.3.3 IKE Settings — 12

Файл: `res/xml/preferences.xml:110-124`. IKE — приборная панель BMW: приложение умеет писать в неё текст и значения.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `IKEText` | edit | Welcome text | `I-BUS App` | ✓ | приветствие на приборке |
| `Welcome message time` | list | Welcome message time | `3` | ✓ | сколько секунд показывать |
| `IKEGong` | list | Option | `0` | ✓ | звук при приветствии |
| `IKE OBC screen` | list | IKE OBC screen | `disabled` | ✓ | какой экран БК дублировать в IKE |
| `Volume` | check | Volume | `false` | ✓ | показывать громкость в IKE |
| `Volume change speaker` | check | Show volume change speaker | `true` | ✓ | озвучивать изменение громкости |
| `PDC distance in IKE` | check | PDC distance in IKE | `false` | ✓ | расстояние до препятствия в IKE |
| `PDC display high` | check | PDC display extended | `true` | ✓ | расширенная индикация PDC |
| `IKE music broadcasts` | check | IKE music broadcasts | `false` | ✓ | транслировать треки в IKE |
| `IKE scroll` | кнопка | IKE scroll speed | — | ✓ | скорость прокрутки текста |
| `Navigation info in IKE` | check | Navigation info in IKE | `false` | — | подсказки навигации в IKE |
| `IKE requests` | multi | IKE requests | — | ✓ | какие запросы IKE обслуживать |

#### 5.3.4 Light functions — 13

Файл: `res/xml/preferences.xml:125-149`. Верхняя пара переключателей решает, кто управляет светом — модуль Resler или само приложение.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Light functions Module` | switch | Light functions via Module | `false` | — | светом управляет модуль |
| `Light functions I-BUS App` | switch | Light functions via I-BUS App | `true` | — | светом управляет приложение |

Comfortblink / Turnlight / DRL / Highway / Other:

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Comfortblinknumber` | list | Comfortblink | `0` | ✓ | число «морганий» поворотником |
| `Cornering light comfort blinking` | check | Cornering light during comfort blinking | `false` | ✓ | подсветка поворота при comfort-мигании |
| `Turnlight` | list | Turnlight | `0` | ✓ | режим подсветки поворота |
| `Cornering light always on` | check | Cornering light always on | `false` | ✓ | подсветка поворота постоянно |
| `Turnlight overtravel time` | кнопка | Turnlight overtravel time | — | ✓ | время дожига лампы |
| `DRL` | multi | Daytime running light | пусто | ✓ | какие лампы работают как ДХО |
| `DRL Start` | list | DRL Start | `1` | ✓ | когда включать ДХО |
| `Highway lights` | check | Highway lights | `false` | ✓ | дальний «в пол» на трассе |
| `Show active lights` | check | Show active lights | `true` | ✓ | показывать значки горящих ламп |
| `Activate lights with buttons` | check | Start light show with buttons | `false` | ✓ | включать «световое шоу» кнопками |
| `E38 LM` | check | E38 LM | `false` | — | режим для E38 (пункт скрыт: `visibility="gone"`, `preferences.xml:147`) |

#### 5.3.5 PDC and reverse — 16

Файл: `res/xml/preferences.xml:150-169`.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `PDC front` | check | PDC front visible | `true` | ✓ | показывать передние зоны |
| `Reverse volume active` | check | Reverse volume | `false` | ✓ | приглушать звук при заднем ходе |
| `Reverse volume at PDC` | check | Reverse volume at PDC | `false` | ✓ | приглушать при работе PDC |
| `Reverse volume` | кнопка | Reverse volume value | — | ✓ | на сколько приглушать |
| `PDC screenswitch` | check | PDC screenswitch | `false` | ✓ | переключать экран при включении PDC |
| `PDC screenswitch 2` | check | PDC screenswitch 2 | `false` | ✓ | второй вариант переключения |
| `PDC switch to front` | check | PDC switch to front | `false` | ✓ | переходить на переднюю камеру |
| `PDC front view switch` | check | PDC front view switch | `false` | — | переключение на внешнее приложение FrontView |
| `PDC pop-up display` | check | PDC pop-up display | `false` | ✓ | всплывающая картинка PDC |
| `PDCPic` | list | PDC image | `E39Lim` | ✓ | силуэт авто, 13 вариантов (`arrays.xml:618`) |
| `Disable mirror moving buttons` | check | Disable mirror moving buttons | `false` | ✓ | отключить кнопки зеркал |
| `mirror automatic` | check | Mirror automatic | `false` | ✓ | опускание правого зеркала |
| `Driver mirror automatic` | check | Driver mirror automatic | `false` | ✓ | то же для левого |
| `Mirror time` | edit | Passenger Mirror moving time | `2000` | ✓ | время движения, мс |
| `Driver Mirror moving time` | edit | Driver Mirror moving time | `2000` | — | время движения, мс |
| `Circulating air` | check | Circulating air | `false` | ✓ | рециркуляция при заднем ходе |

#### 5.3.6 GPS data — 1

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `GPSdata` | multi | GPS data | пусто | ✓ | какие GPS-данные отдавать в шину (`preferences.xml:170`) |

#### 5.3.7 Central locking system — 20

Файл: `res/xml/preferences.xml:171-194`. Самый насыщенный раздел: замки, двери, стекло, люк, зеркала.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Show central locking status` | check | Show central locking status | `true` | ✓ | индикатор замков |
| `AutomaticClose` | list | Automatic close | `0` | ✓ | автозакрытие по скорости |
| `Automatic open` | check | Automatic open | `false` | ✓ | автооткрытие |
| `Automatic open 2` | check | Automatic open 2 | `false` | ✓ | второй вариант |
| `Automatic open 3` | check | Automatic open 3 | `false` | ✓ | третий вариант |
| `Central locking telegram` | list | Central locking telegram | `E39/1` | ✓ | какой telegram отправлять |
| `Show open door screen` | check | Show open door screen | `true` | ✓ | рисовать открытые двери на БК |
| `Show sunroof` | check | Show sunroof | `true` | ✓ | показывать люк |
| `Sunroof telegram` | list | Sunroof close telegram | — | ✓ | команда закрытия люка |
| `Show bonnet` | check | Show open bonnet | `true` | ✓ | показывать капот |
| `Show open rear windows` | check | Show open rear windows | `true` | ✓ | показывать задние стёкла |
| `Mirror folding` | check | Mirror folding | `false` | ✓ | складывание зеркал |
| `Mirror unfolding at engine start` | check | Mirror unfolding at engine start | `false` | — | раскладывание при старте |
| `ComfortClose` | check | Comfort Close | `false` | ✓ | закрытие стёкол с ключа |
| `Comfort close duration` | кнопка | Comfort close duration | — | ✓ | длительность импульса |
| `Close windows` | кнопка | Comfort close at speed | — | ✓ | закрытие стёкол на скорости |
| `Comfort close sunroof` | check | Comfort close sunroof | `true` | ✓ | закрывать люк |
| `Comfort close windows` | check | Comfort close windows | `true` | ✓ | закрывать стёкла |
| `Open door volume` | check | Open door volume | `false` | ✓ | звук при открытии двери |
| `Mirror doors` | check | Mirror doors/ RHD | `false` | ✓ | правый руль / зеркальные двери |

#### 5.3.8 Coming/Leaving Home — 12

Файл: `res/xml/preferences.xml:195-210`. Дублирует часть настроек модуля из `preferences_interface.xml`, но через телеграммы шины.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `CH/LH settings for Resler Module` | кнопка | CH/LH settings for Resler Module | — | — | переход в настройки модуля |
| `Radio consumer shutdown` | check | Radio consumer shutdown | `false` | ✓ | гасить магнитолу при уходе |
| `External consumer shutdown` | check | External consumer shutdown | `false` | ✓ | гасить внешних потребителей |
| `Coming Home` | check | Coming Home | `false` | ✓ | подсветка при подходе |
| `Leaving Home` | check | Leaving Home | `false` | ✓ | подсветка при уходе |
| `Coming home morning time` | кнопка | Coming home morning time | — | ✓ | утреннее время |
| `Coming home evening time` | кнопка | Coming home evening time | — | ✓ | вечернее время |
| `Coming home memory number` | list | Coming home memory number | — | ✓ | номер ячейки памяти |
| `Leaving home memory number` | list | Leaving home memory number | — | ✓ | номер ячейки памяти |
| `Shutdown telegram` | list | Shutdown telegram | — | ✓ | команда выключения |
| `Try shutdown telegram` | кнопка | Try shutdown telegram | — | — | проверить команду |
| `Start signal coming home` | multi | Start/stop signals Coming Home/ Leaving Home | пусто | ✓ | по каким сигналам стартовать |

#### 5.3.9 DSP — 9

Файл: `res/xml/preferences.xml:211-223`.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Show DSP buton in BC screen` | check | Show DSP button in BC screen | `true` | ✓ | кнопка DSP на экране БК |
| `Fixed radio volume` | check | Fixed radio volume | `false` | ✓ | фиксированная громкость |
| `DSP second start` | check | DSP second start | `false` | ✓ | повторный старт DSP |
| `DSP second start delay` | кнопка | DSP second start delay | — | ✓ | задержка, сек |
| `DSP start level` | кнопка | DSP start level | — | ✓ | начальная громкость |
| `DSP volume buttons` | check | DSP volume buttons | `false` | ✓ | кнопки громкости |
| `DSP volume steps` | list | DSP volume steps | `5` | — | число шагов |
| `DSP Equalizer values` | check | DSP Equalizer values | `false` | — | применять значения эквалайзера |
| `CD Changer connection` | list | CD Changer connection | — | — | способ подключения чейнджера |

#### 5.3.10 Other — 25

Файл: `res/xml/preferences.xml:224-252`. Служебные и «прочие» переключатели; здесь же прячется вход в Expert mode.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Set clock and date` | check | Automatic set of clock and date | `true` | ✓ | синхронизировать часы авто |
| `Steering Wheel Button Settings` | кнопка | Steering Wheel Button Settings | — | — | переход к кнопкам руля (MFL) |
| `AuxHeatSwitch` | check | Aux heating | `false` | ✓ | автономный отопитель |
| `CD changer` | check | CD changer | `false` | ✓ | поддержка CD-чейнджера |
| `Mirror buttons` | check | Mirror buttons | `true` | ✓ | кнопки зеркал |
| `Conv. top` | check | Conv. top | `false` | ✓ | кабриолет |
| `OBD Screen` | check | Show OBD Screen | `false` | ✓ | вкладка OBD на главном экране |
| `Show Control screen` | check | Show Control screen | `true` | ✓ | вкладка Control |
| `Show PDC screen` | check | Show PDC screen | `true` | ✓ | вкладка PDC |
| `Flow Control` | list | Flow Control | `1` | ✓ | управление потоком USB |
| `Expert mode` | check | Expert mode | `false` | ✓ | включает пункт меню Expert mode |
| `App Log` | check | App Log | `true` | — | писать лог приложения |
| `Brake Force Display` | switch | Brake Force Display | `false` | — | адаптивные стоп-сигналы |
| `BFD on time` | кнопка | BFD on time | — | ✓ | время работы BFD |
| `BFD lights` | multi | BFD lights | — | — | какие лампы задействовать |
| `SDVC` | check | SDVC | — | ✓ | компенсация громкости по скорости |
| `Garage mode` | switch | Garage mode | `false` | ✓ | гаражный режим |
| `Quick launch bar size` | list | Quick launch bar size | — | ✓ | число кнопок быстрого запуска |
| `Automatic app start` | кнопка | Automatic app start | — | ✓ | какое приложение запускать |
| `Automatic app start 2` | кнопка | Automatic app start 2 | — | ✓ | второе приложение |
| `Delay for automatic app start` | кнопка | Delay for automatic app start | — | ✓ | задержка |
| `Automatic back switch` | check | Automatic back switch | — | ✓ | возврат в приложение |
| `Delay for automatic back switch` | кнопка | Delay for automatic back switch | — | ✓ | задержка возврата |
| `Stop app when Ignition is off` | check | Stop app when Ignition is off | — | ✓ | гасить при выключении зажигания |
| `Memo function` | check | Memo function | `false` | ✓ | напоминания |

### 5.4 Настройки модуля Resler (`preferences_interface.xml`) — 81

Второе дерево настроек, открывается пунктом «Resler Module Settings» (`preferences.xml:42`). Отличается от первого тем, что пишет настройки в сам модуль Resler, а не в приложение — поэтому многие ключи здесь имеют суффикс `_module` и дублируют «приложенческие» аналоги.

```mermaid
flowchart TD
    V["Resler Module Settings<br/>preferences_interface.xml"] --> MC["Mirror Control<br/>3 настройки"]
    V --> CL["Coming/Leaving Home<br/>10 + 4"]
    V --> LF["Module Light functions<br/>10"]
    V --> AH["Auxiliary Heating/Ventilation<br/>2 + 8 таймеров по 6"]
    V --> MM["Модель, Mode, States<br/>4"]
    CL --> T["Таймеры 1–8<br/>48 одинаковых записей"]
    AH --> T
```

#### 5.4.1 Верхний уровень и зеркала — 4 + 3

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `BMWModel` | list | Change model series | — | ✓ | серия авто для модуля |
| `Older body module` | switch | Older body module | — | — | старый блок кузова |
| `Module Mode` | list | Module Mode | — | — | режим работы модуля |
| `Resler Module States` | кнопка | Resler Module States | — | — | переход к статусу модуля |
| `Folding Mirrors Start` | list | Mirror folding | `0` | ✓ | когда складывать зеркала |
| `Folding Mirrors vice versa` | check | Folding Mirrors vice versa | — | — | инвертировать логику |
| `Morror unfolding at ignition` | check | Morror unfolding with ignition | — | — | раскладывать при зажигании |

#### 5.4.2 Coming/Leaving Home модуля — 10 + 4

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Light Control` | кнопка | — | — | — | вход в Light control (заголовок не задан) |
| `CHLH always active` | switch | CHLH always active | — | — | всегда включено |
| `Deactivate CHLH` | switch | Deactivate CHLH | — | — | принудительно выключить |
| `Manual time setting` | switch | Manual time setting | `false` | — | задавать время вручную |
| `Calculate daytime automatically` | switch | Calculate daytime automatically | `false` | — | считать рассвет/закат |
| `Coming home evening time` | кнопка | Coming home evening time | — | ✓ | вечернее время |
| `Coming home morning time` | кнопка | Coming home morning time | — | ✓ | утреннее время |
| `Daytime Calculation` | list | Mode of Daytime Calculation | `1` | — | тип расчёта (гражданские/навигационные сумерки) |
| `CHLH Start Delay` | edit | CHLH Start time delay | `0` | — | задержка включения |
| `CHLH End Delay` | edit | CHLH End time delay | `0` | — | задержка выключения |
| `CH/LH Start/Stop via ignition` | check | CH/LH Start/Stop via ignition | — | — | старт по зажиганию |
| `CH Start via door opening` | check | CH Start via door opening | — | — | старт CH по открытию двери |
| `LH Stop via door opening` | check | LH Stop via door opening | — | — | стоп LH по двери |
| `CHLH Underground Parking` | check | Enable CH/LH in underground parking | — | — | режим подземной парковки |

#### 5.4.3 Module Light functions — 10

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Light functions Module` | switch | Light functions via Module | `false` | — | дубль ключа из 5.3.4 |
| `Light functions I-BUS App` | switch | Light functions via I-BUS App | `true` | — | дубль ключа из 5.3.4 |
| `Comfortblinknumber module` | list | Comfortblink | `0` | ✓ | число морганий (для модуля) |
| `Cornering light comfort blinking module` | check | Cornering light during comfort blinking | `false` | ✓ | подсветка поворота |
| `DRL module` | multi | Daytime running light | пусто | ✓ | ДХО через модуль |
| `DRL Start module` | list | DRL Start | `1` | ✓ | когда включать ДХО |
| `Highway lights module` | check | Highway lights | `false` | ✓ | трассовый свет |
| `Turnlight module` | кнопка | Turnlight | `0` | ✓ | режим подсветки поворота |
| `Cornering light always on module` | check | Cornering light always on | `false` | ✓ | подсветка постоянно |
| `Turnlight overtravel time module` | кнопка | Turnlight overtravel time | — | ✓ | время дожига |

#### 5.4.4 Auxiliary Heating/Ventilation — 2 + 48

Верхний уровень (`preferences_interface.xml:48-50`):

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Aux/Vent Type` | list | Aux/Vent Type | `0` | — | тип отопителя/вентиляции |
| `Heat or Vent` | switch | Auxiliary Heating/Ventilation | — | — | включить отопитель/вентиляцию |

Восемь полностью одинаковых таймеров (`preferences_interface.xml:53-132`). Ключи различаются только цифрой `1…8`, у каждого шесть полей; ниже — шаблон, `N` = 1…8:

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Timer N Active` | switch | Enable Timer | — | — | включить таймер N |
| `Timer N Start` | кнопка | Start Time | — | — | время старта |
| `Timer N Duration` | edit | Duration | `30` у Timer 1, `0` у остальных | — | длительность, мин |
| `Timer N Days` | multi | Days | — | — | дни недели |
| `Timer N Repeat` | check | Repeat Timer | — | — | повторять |
| `Timer N Type` | multi | Type | `@array/defaultheatvent` | — | обогрев/вентиляция |

Итого 48 записей — это 16 % всех настроек приложения, и все они не переведены на русский.

### 5.5 Настройки Sport mode (`preferences_sport_mode.xml`) — 18

Открываются из меню на экране Sport mode. Настраивают внешний вид стрелочных приборов.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Number of ticks` | list | Number of ticks | `5` | ✓ | число делений шкалы |
| `Gauge animation` | check | Gauge animation | `true` | ✓ | анимация стрелок |
| `Needle sweep` | check | Needle sweep | `true` | ✓ | «протяжка» стрелок при старте |
| `Needle width` | list | Needle width | — | ✓ | толщина стрелки |
| `Gauge Indicator` | list | Needle Type | `NeedleIndicator` | — | тип указателя |
| `Gauge Bar Width` | edit | Gauge Bar Width | — | — | ширина полосы индикатора |
| `Gauge Indicator Light` | check | Gauge Indicator Light | `false` | — | подсветка указателя |
| `Gauge Pointer` | check | Gauge Pointer | `true` | — | рисовать «штырёк» |
| `Speed from GPS` | check | GPS Speed | `false` | ✓ | скорость из GPS вместо шины |
| `SpeedUnit` | list | Speed | `km/h` | ✓ | единицы скорости (общий ключ) |
| `Maximum speed` | edit | Maximum speed | — | ✓ | максимум шкалы |
| `TemperatureUnit` | list | Temperature | `°C` | ✓ | единицы температуры (общий ключ) |
| `Maximum temperature` | edit | Maximum temperature | — | ✓ | максимум шкалы температур |
| `Power unit` | check | Power unit in hp | `true` | ✓ | л.с. (общий ключ) |
| `Maximum power` | edit | Maximum power | `170` | ✓ | максимум шкалы мощности |
| `Torque unit in ft·lb` | check | Torque in Nm or ft·lb | `true` | ✓ | единицы момента (общий ключ) |
| `Maximum torque` | edit | Maximum torque | `300` | — | максимум шкалы момента |
| `Maximum engine speed` | edit | Maximum engine speed [rpm] | `6500` | ✓ | максимум шкалы оборотов |

### 5.6 Кнопки руля (`preferences_mfl.xml`) — 10

MFL (Multifunktionslenkrad) — кнопки на руле. Каждый пункт открывает диалог переназначения команды.

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Steering wheel control` | check | Steering wheel button control | `false` | ✓ | включить обработку кнопок руля |
| `PX5/PX3 device` | check | PX6/PX5/PX3 device | `true` | ✓ | ГУ на PX5/PX3 (другой набор кодов) |
| `Volume up Button` | кнопка | Volume up Button | — | — | назначить «громче» |
| `Volume down Button` | кнопка | Volume down Button | — | — | «тише» |
| `Next Button` | кнопка | Next Button | — | — | следующий трек |
| `Previous Button` | кнопка | Previous Button | — | — | предыдущий трек |
| `Next Button Long Press` | кнопка | Next Button Long Press | — | — | долгое нажатие «вперёд» |
| `Previous Button Long Press` | кнопка | Previous Button Long Press | — | — | долгое нажатие «назад» |
| `R/T Button` | кнопка | R/T Button | — | — | кнопка R/T |
| `Talk Button` | кнопка | Talk Button | — | — | кнопка «голос» |

### 5.7 Виджет (`preferences_widget.xml`) — 1

| Ключ | Тип | Заголовок (EN) | По умолч. | RU | Смысл |
|---|---|---|---|---|---|
| `Widget values` | multi | Widget data | пусто | ✓ | 14 значений на выбор: запас хода, температура, расход 1/2, средняя скорость, ОЖ, масло, скорость, обороты, топливо, напряжение, пробег, наддув, передача (`Widget/a.java:32`) |

### 5.8 Дубли ключей — 13

Один и тот же ключ объявлен в двух файлах, поэтому настройка меняется сразу в двух местах, а значения по умолчанию могут расходиться.

| Ключ | Где встречается | Разные значения по умолчанию |
|---|---|---|
| `BMWModel` | `preferences.xml:24`, `preferences_interface.xml:136` | нет |
| `Coming home evening time` | `preferences.xml:203`, `preferences_interface.xml:16` | нет |
| `Coming home morning time` | `preferences.xml:202`, `preferences_interface.xml:17` | нет |
| `Light functions Module` | `preferences.xml:126`, `preferences_interface.xml:29` | нет |
| `Light functions I-BUS App` | `preferences.xml:127`, `preferences_interface.xml:30` | нет |
| `Maximum engine speed` | `preferences.xml:85`, `preferences_sport_mode.xml:21` | нет |
| `Maximum power` | `preferences.xml:48`, `preferences_sport_mode.xml:18` | нет |
| `Maximum torque` | `preferences.xml:50`, `preferences_sport_mode.xml:20` | нет |
| `Power unit` | `preferences.xml:47`, `preferences_sport_mode.xml:17` | нет |
| `SpeedUnit` | `preferences.xml:27`, `preferences_sport_mode.xml:13` | нет |
| `TemperatureUnit` | `preferences.xml:31`, `preferences_sport_mode.xml:15` | нет |
| `Torque unit in ft·lb` | `preferences.xml:49`, `preferences_sport_mode.xml:19` | нет |
| `Widget values` | `preferences.xml:93`, `preferences_widget.xml:4` | нет |

## 6. Локализация

### 6.1 Сколько языков и сколько строк

Базовый каталог `values` — английский, `values-en` содержит всего 6 строк-переопределений. Список выбираемых языков захардкожен в массиве: **22 языка** (`res/values/arrays.xml:728`) — bg, de, en, pl, pt, ru, ro, es, fr, nl, el, hu, sl, tr, cs, zh, hr, nb, it, lt, sr, sv.

При этом каталогов `values-*` со `strings.xml` в APK **93** — почти все они пришли от библиотек (AppCompat, Material, preference-search, ACRA, Google Play Services).

| Каталог | Объявлено строк | Покрытие строк, реально используемых интерфейсом |
|---|---|---|
| `values` (английский, база) | 1428 | 1243 из 1245 |
| `values-de` | 1029 | 881 (70,8 %) |
| `values-ru` | 719 | **596 (47,9 %)** |
| `values-zh` | 853 | 793 (63,7 %) |
| `values-pl` | 693 | 567 (45,5 %) |

Строк, на которые ссылаются код, разметка и манифест (то есть реально нужных интерфейсу), — **1245**. Из них в русском каталоге есть **596**, из них 560 действительно отличаются от английского, а 36 совпадают (единицы измерения, `---`, названия вроде «PDC»).

```mermaid
pie showData
    title Русский перевод: 596 из 1245 нужных строк
    "Переведено" : 596
    "Нет русского текста" : 649
```

### 6.2 Что именно не переведено

Из 302 настроек **115 не имеют русского заголовка**; не переведены 69 уникальных ресурсов названий. Провалы сгруппированы по темам:

| Тема | Примеры непереведённых ключей |
|---|---|
| Весь второй корень настроек (модуль Resler) | `Module Mode`, `CHLH always active`, `Daytime Calculation`, `Folding Mirrors vice versa`, `Aux/Vent Type`, `Older body module` |
| Таймеры отопителя (48 записей) | `Timer N Active`, `Timer N Start`, `Timer N Days`, `Timer N Type` |
| Спорт-приборы | `Gauge Indicator`, `Gauge Bar Width`, `Gauge Indicator Light`, `Gauge Pointer` |
| Мультимедиа/DSP | `DSP volume steps`, `DSP Equalizer values`, `CD Changer connection` |
| Кнопки руля (все 8) | `Volume up Button`, `Next Button`, `Talk Button` … |
| Свет/BFD | `Light functions Module`, `Light functions I-BUS App`, `E38 LM`, `Brake Force Display`, `BFD lights` |
| Экран БК | `Text space to bottom`, `Low OBC Calculation`, `CPU Info`, `Indoor temperature`, `Christmas Mode`, `Background image` |
| Общие | `Ignore USB Port`, `Automatic Theme Change`, `Force Landscape Mode`, `Media Session Listener`, `App Log` |
| Названия экранов | `FaultMemory` (пусто), `CheckControl` (пусто), `ModuleStates` (пусто), `title_ExpertMode` = «Expert mode» по-английски |

### 6.3 Ошибки и спорные места русского перевода

| Ресурс | Английский | Русский | Проблема |
|---|---|---|---|
| `Tab2` | Control | **Вентиляция** | вкладка про управление (таймеры, зеркала, люк), а не про вентиляцию |
| `SportMode` | Sport mode | **Спорт модуль** | калька, «модуль» здесь ни при чём |
| `nav_light_control` | Light control | **Управление освещением(режим стробоскопов)** | лишнее уточнение и отсутствие пробела |
| `title_ExpertMode` | Expert mode | Expert mode | не переведено |
| `PDC_inactiv` | PDC inactiv | PDC не активен | опечатка в оригинале перенесена |
| `V7Settings` | Resler Module Settings | **Настройки интерфейса** | смысл потерян |

Вывод: русский язык есть, но он неполный (меньше половины строк) и неровный — новые разделы (модуль Resler, таймеры, BFD, спорт-приборы) практически не переводились. Для нового приложения русский надо делать исходным, а не догоняющим.

## 7. Иконки и картинки, которые можно переиспользовать

Всего в трёх каталогах drawable — **891** уникальное имя, из них 352 — растровые изображения автомобилей `bmw_*`. Ниже — то, что имеет смысл переносить (по смыслу, а не по имени файла).

### 7.1 Пункты меню

| Смысл | Файл ресурса | Где используется |
|---|---|---|
| Автомобиль (пункт «Борткомпьютер») | `bmw_m5_e39_front` | `res/menu/activity_main_drawer.xml:5` |
| Спидометр (Sport mode) | `speed_icon` | `activity_main_drawer.xml:6` |
| Память ошибок | `@android:drawable/ic_menu_manage` | `activity_main_drawer.xml:7` |
| Кодирование (ноутбук) | `laptop_icon` | `activity_main_drawer.xml:8` |
| Информация об авто | `info_icon` | `activity_main_drawer.xml:9` |
| Свет | `light_icon` | `activity_main_drawer.xml:10` |
| DSP (динамик) | `lautsprecher_icon` | `activity_main_drawer.xml:11` |
| Обновление (стрелка вниз) | `download_icon` | `activity_main_drawer.xml:12` |
| Активация | `ibus_icon_nobg` | `activity_main_drawer.xml:16` |
| О программе | `about` | `activity_main_drawer.xml:17` |
| Прошивка модуля | `icon_module` | `activity_main_drawer_expert.xml:13` |
| Активация в expert-меню | `nav_ibus_icon` | `activity_main_drawer_expert.xml:18` |
| Настройки | `@android:drawable/ic_menu_preferences` | `activity_main_drawer.xml:15` |

### 7.2 Автомобили и парктроник

| Смысл | Ресурсы | Где используется |
|---|---|---|
| Силуэт E39 M5: база, 4 двери, багажник | `bmw_e39_m5_ohne_t`, `_vl`, `_vr`, `_hl`, `_hr`, `_hk` | `res/layout/fragment_low_bc.xml:40-46` |
| Те же, с зонами PDC | суффикс `_pdc` (например `bmw_e39_m5_hl_pdc`) | `res/layout/fragment_pdc*.xml` |
| Открытые двери/стёкла/люк | суффиксы `_auf`, `_win` | `k2.java`, `l2.java` |
| Серый силуэт для PDC | `pdc_grau`, `pdc_grau_h` и зоны `pdc_a1…pdc_d4` | `res/layout/fragment_pdc.xml:5-6` |
| 8 серий авто | `bmw_e38`, `bmw_e39`, `bmw_e46`, `bmw_e83`, `bmw_e85`, `bmw_e86`, `bmw_x5`, `bmw_m5` | `res/drawable-nodpi/` |
| 13 силуэтов для настройки «PDC image» | `listvalues_PDC` → E38…RangeRover | `res/values/arrays.xml:618` |

### 7.3 Лампы и индикаторы

| Смысл | Ресурсы | Где используется |
|---|---|---|
| Передние/задние габариты, противотуманки, задний ход, стоп-сигналы, подсветка номера | `front_park_lights_left/right`, `rear_park_lights_*`, `front_fog_lights_*`, `rear_fog_lights_*`, `reverse_lights_*`, `brake_lights`, `number_plate_lights` | `s0.java:38-42` (класс ActiveLights) |
| «Глаза» машины (угловые фары) | `front_angle_eyes_left/right` | `s0.java:42`, `:256-257` |
| Индикатор двигателя | `icon_engine_red`, `icon_engine_blue` | `j2/a.java:819`, `:2262-2341` |
| Шкала и стрелка приборов | `skala_0_10`, `skala_0_10_light`, `needleindicator_transp` | `res/layout/sport_mode*.xml`, `u2.java` |

### 7.4 Кнопки, полосы, служебное

| Смысл | Ресурсы | Где используется |
|---|---|---|
| Рамка кнопки (7 цветов темы) | `button_border`, `button_border_white`, `_red`, `_blue`, `_light`, `_green`, `_yellow` | 17 обращений в коде, например `fragment_control.xml:10` |
| Заливка кнопки | `button_dark`, `button_light`, `button_red`, `button_blue`, `button_green`, `button_yellow` | `fragment_high_bc.xml:55` |
| Полоса прогресса | `custom_progressbar` + цветные варианты | `fragment_high_bc.xml:12` |
| Ползунок громкости | `seekbar_background*`, `custom_thumb*` | `fragment_dsp_equalizer.xml` |
| Логотип | `logo_full_no_bg` | `res/layout/nav_header_main.xml:4`, `res/layout/sport_mode.xml:15` |
| Превью виджета | `widget_ori_landscape` | `res/xml/ibusapp_widget_info.xml:2` |
| Иконка CPU | `ic_cpu` | `res/layout/fragment_low_bc.xml:62` |
| Домик для списка приложений | `ic_menu_home` | `PrefsFragment.java:3427` |
| Значки кнопок руля | `button_volume_up/down`, `button_up/down`, `button_rt`, `button_talk` | `res/xml/preferences_mfl.xml:6-13` |

## 8. Что стоит переделать в новом приложении

| # | Проблема | Факт из кода | Что делать |
|---|---|---|---|
| 1 | Панель инструментов — пустая полоска 30 dp | `activity_main.xml:6`: высота 30 dp, `app:title="Hier sollte kein Text stehen"`, цвет заголовка прозрачный | нормальный AppBar: заголовок экрана, кнопка «назад», действия |
| 2 | Два независимых дерева настроек | `preferences.xml` (192) и `preferences_interface.xml` (81) грузятся по строковому `rootKey` (`PrefsFragment.java:3475-3481`) | одна модель настроек, разделение только по смыслу, а не по файлу |
| 3 | 13 ключей объявлены дважды | см. таблицу 5.8 | один владелец ключа, остальные — ссылки |
| 4 | 302 настройки плоским списком, без тематических групп | 14 вложенных `PreferenceScreen` и 16 категорий в `preferences.xml`, группировка только визуальная, заголовков групп нет (`activity_main_drawer.xml:4-18` — два `<group>` без `title`) | сгруппировать: Диагностика / Авто / Свет и PDC / Мультимедиа / Интерфейс / Сервис |
| 5 | Восемь одинаковых экранов таймеров | `preferences_interface.xml:53-132` — 48 записей-копий | один экран-шаблон со списком таймеров |
| 6 | Вёрстка под фиксированные головные устройства | каталоги `res/layout-800x480`, `res/layout-1024x600`, `values-1024x600`; абсолютные отступы в `fragment_low_bc.xml:13-16` | ConstraintLayout / адаптивная сетка |
| 7 | Ландшафт навязан | `Force Landscape Mode` по умолчанию `true` (`preferences.xml:15`) | свободная ориентация, ландшафт как рекомендация |
| 8 | Захардкоженные тексты, в том числе немецкие | 139 `android:text="…"` в layout; `TELEGRAMM TESTEN` (`fragment_expert.xml:9`), `Heben`/`Senken` (`height_control.xml:16-17`), `Nur für Beta-Tester` (`MainActivity.java:2731`) | все строки — в ресурсы, ru по умолчанию |
| 9 | Тема меняется `switch`-ем по строке в коде | `x2.java:332-378` — семь ветвей `Dark/Light/White/Red/Blue/Green/Yellow` | тема через атрибуты/`ThemeOverlay`, а не копипасту цветов |
| 10 | Устаревшие виджеты вперемешку с новыми | `android.widget.Switch` (`fragment_control.xml:8`), `android.app.AlertDialog`, `android.preference.PreferenceFragment` в виджете (`Widget/a.java:15`) при `androidx.preference` в остальном коде | один набор компонентов Material 3 |
| 11 | Мелкие кнопки и текст 8 dp | `fragment_high_bc.xml:55` — `textSize="8.0dp"` у кнопки сброса | минимальный тач-таргет 48 dp |
| 12 | Фото авто — 352 растровых PNG под каждый ракурс | `res/drawable-nodpi/bmw_*`, 8 серий × ракурсы | векторная схема или одно изображение с наложением слоёв |
| 13 | Русский перевод неполный и с ошибками | 596/1245 (47,9 %); `Tab2` = «Вентиляция», `SportMode` = «Спорт модуль» | русский как исходный язык, английский — перевод |
| 14 | Ряд функций спрятан | Expert mode включается настройкой в конце списка (`preferences.xml:236`), пункт появляется только после этого (`MainActivity.java:3325`) | явный раздел «Сервис/Диагностика» |
| 15 | Названия экранов не переведены | `FaultMemory`, `CheckControl`, `ModuleStates` — пустые строки в `values-ru` | переводить в первую очередь названия экранов и вкладок |
| 16 | Виджет и основной код на разных API настроек | `Widget/a.java` — `android.preference.PreferenceFragment`, `PrefsFragment` — `androidx.preference.g` | единый `PreferenceFragmentCompat` |

## 9. Итоги

- [x] Экранов в меню — 13 (11 видимых в обычном режиме + 2 скрытых), из них 3 экрана-хоста с вкладками (4 + 4 + 3 вкладки) и 13 экранов/диалогов вне меню.
- [x] Настроек — 302 записи, 289 уникальных ключей, в двух деревьях; 13 ключей дублируются.
- [x] Главный экран — таблица из 13 строк значений (запас хода, скорость, температура, обороты, два расхода, топливо, напряжение, средняя скорость, масло, ОЖ, пробег, наддув/мощность) + фото авто с дверями, лампы, часы, трек.
- [x] Русский перевод — 596 из 1245 нужных строк (47,9 %), 115 настроек без русского заголовка, 4 названия экранов не переведены.
- [x] Графика — 891 имя drawable, из них 352 изображения авто по 8 сериям, годятся к переиспользованию после перерисовки в вектор.
