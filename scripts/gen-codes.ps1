<#
.SYNOPSIS
    Генератор Rust-модуля с базой кодов ошибок ЭБУ BMW E39.

.DESCRIPTION
    Читает docs/diagnostics-codes.md (дампы таблиц i[] из com.e39.ak.e39ibus.app.r1.b)
    и собирает rust/crates/ibus-core/src/codes.rs: статическую таблицу Dtc
    с немецким оригиналом и русским переводом.

    Переводы: глоссарий терминов + явные переопределения для нерегулярных строк.
    Если для какой-то строки перевода нет, скрипт падает с ошибкой (строгий режим),
    поэтому база не может молча остаться с немецким текстом в поле ru.

.EXAMPLE
    pwsh -File scripts/gen-codes.ps1
    pwsh -File scripts/gen-codes.ps1 -DumpPairs "$env:TEMP\pairs.txt"   # de|ru для вычитки
#>
[CmdletBinding()]
param(
    [string]$Md = (Join-Path $PSScriptRoot '..\docs\diagnostics-codes.md'),
    [string]$Out = (Join-Path $PSScriptRoot '..\rust\crates\ibus-core\src\codes.rs'),
    [string]$DumpPairs,
    [switch]$Quiet
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------------------------------------------------------------------
# 1. Разбор markdown-дампа
# ---------------------------------------------------------------------------

# Модуль (по заголовку "## GM (Grundmodul, адрес 0x00)") -> короткое имя.
$ModuleByHeading = @{
    'GM (Grundmodul, адрес 0x00)'       = @{ Name = 'GM';   Addr = 0x00; Desc = 'Grundmodul (базовый модуль кузова)' }
    'IHKA / IHKR (климат, адрес 0x5B)'  = @{ Name = 'IHKA'; Addr = 0x5B; Desc = 'IHKA/IHKR (отопитель-кондиционер)' }
    'LCM / LSZ (свет, адрес 0xD0)'      = @{ Name = 'LCM';  Addr = 0xD0; Desc = 'LCM/LSZ (модуль света)' }
    'PDC (парктроник, адрес 0x60)'      = @{ Name = 'PDC';  Addr = 0x60; Desc = 'PDC (парктроник)' }
    'DSP (цифровой усилитель, адрес 0x6A)' = @{ Name = 'DSP'; Addr = 0x6A; Desc = 'DSP (цифровой усилитель)' }
}

# Имя массива в APK -> короткое имя варианта ЭБУ (входит в канонический ключ кода).
$VariantByArray = @{
    'f5750g' = 'BC1RD'
    'f5749f' = 'BC1'
    'f5744a' = 'ZKE3-GM1-GM5'
    'f5747d' = 'ZKE3-GM4-GM6'
    'f5748e' = 'ZKE5'
    'f5745b' = 'STATUS'
    'f5746c' = 'STATUS-UNUSED'
    'f5753c' = 'IHKA38'
    'f5756f' = 'IHKA39'
    'j'      = 'IHKA46'
    'o'      = 'IHKA85'
    'f5752b' = 'IHKR38'
    'f5759i' = 'IHKR39'
    'l'      = 'IHKR46'
    'm'      = 'IHKS52'
    'p'      = 'IHKAR50'
    'f5754d' = 'IHKA38-2'
    'f5755e' = 'IHKA38-3'
    'f5757g' = 'IHKA39-5'
    'k'      = 'IHKA46-3'
    'q'      = 'IHKAR50R'
    'f5751a' = 'ATC40'
    'f5758h' = 'IHR39'
    'n'      = 'UNUSED'
    'r'      = 'ART'
    'f5760a' = 'LCM'
    'f5761b' = 'LSZ'
    'f5762c' = 'LME38'
    'f5763d' = 'STATUS'
    'f5764a' = 'PDCE38'
    'f5765b' = 'PDCACT'
    'f5766c' = 'ART-PDCE38'
    'f5767d' = 'ART-PDCACT'
    'f5739a' = 'BUS'
    'f5740b' = 'TOP-DSP'
    'f5741c' = 'DSP2-TOP-DSP2'
    'f5742d' = 'OTHER'
    'f5743e' = 'STATUS'
}

$lines = Get-Content -LiteralPath $Md -Encoding utf8
$entries = [System.Collections.Generic.List[object]]::new()
$module = $null
$tableId = $null
$tableTitle = $null
$declaredCount = -1
$tableRows = 0

function Flush-Table {
    if ($null -eq $tableId) { return }
    if ($declaredCount -ge 0 -and $declaredCount -ne $script:tableRows) {
        throw "Таблица '$tableId': в документе заявлено $declaredCount записей, разобрано $script:tableRows"
    }
    $script:tableRows = 0
}

foreach ($line in $lines) {
    if ($line -match '^##\s+(?<h>.+?)\s*$') {
        Flush-Table
        $heading = $Matches['h']
        if ($ModuleByHeading.ContainsKey($heading)) {
            $module = $ModuleByHeading[$heading]
            $module.Name = $module.Name  # no-op, читаемость
        }
        elseif ($heading -eq 'Сводка' -or $heading -like 'Приложение*') {
            $module = $null
        }
        $tableId = $null; $tableTitle = $null; $declaredCount = -1
        continue
    }
    if ($line -match '^###\s+`(?<id>[^`]+)`\s+—\s+(?<title>.+?)\s*$') {
        Flush-Table
        $tableId = $Matches['id']
        $tableTitle = $Matches['title']
        if (-not $VariantByArray.ContainsKey($tableId)) {
            throw "Неизвестный массив '$tableId' — добавьте вариант в `$VariantByArray"
        }
        $declaredCount = -1
        continue
    }
    if ($line -match 'Записей:\s*\*\*(?<n>\d+)\*\*') {
        $declaredCount = [int]$Matches['n']
        continue
    }
    if ($line -match '^\|\s*(?<dec>\d+)\s*\|\s*(?<hex>0x[0-9A-Fa-f]+)\s*\|\s*(?<text>.*?)\s*\|\s*$') {
        if ($null -eq $module) {
            throw "Строка данных вне раздела модуля: $line"
        }
        $dec = [int]$Matches['dec']
        if ($dec -lt 0 -or $dec -gt 255) { throw "Код вне байта: $dec" }
        $entries.Add([pscustomobject]@{
            Module  = $module.Name
            Addr    = $module.Addr
            Variant = $VariantByArray[$tableId]
            Table   = $tableId
            Title   = $tableTitle
            Dec     = $dec
            Hex     = ('0x{0:X2}' -f $dec)
            De      = $Matches['text']
        })
        $script:tableRows++
    }
}
Flush-Table

if ($entries.Count -ne 1545) {
    throw "Ожидалось 1545 записей, разобрано $($entries.Count)"
}
Write-Host "Разобрано записей: $($entries.Count), массивов: $(($entries | Select-Object -ExpandProperty Table -Unique).Count)"

# ---------------------------------------------------------------------------
# 2. Перевод: структурные правила
# ---------------------------------------------------------------------------
# Правила применяются к немецкой строке ДО глоссария и переставляют части так,
# как это принято в русских ведомостях неисправностей BMW: сначала узел,
# затем через двоеточие — характер неисправности.

$Rules = @(
    @{ Rx = '^frei\s+(?<n>.+)$';                     Out = 'не занято (${n})' }
    @{ Rx = '^Relaiskleber Signal (?<s>\S+) nach Masse im (?<m>.+)$'
       Out = 'реле сигнала ${s} залипло: замыкание на массу, блок ${m}' }
    @{ Rx = '^Relaiskleber Signal (?<s>\S+) nach U-Batt im (?<m>.+)$'
       Out = 'реле сигнала ${s} залипло: замыкание на плюс бортсети, блок ${m}' }
    @{ Rx = '^Relaiskleber nach Masse im (?<m>.+)$'
       Out = 'реле залипло: замыкание на массу, блок ${m}' }
    @{ Rx = '^Relaiskleber nach U-Batt im (?<m>.+)$'
       Out = 'реле залипло: замыкание на плюс бортсети, блок ${m}' }
    @{ Rx = '^Relais (?:zieht nicht an bei|klebt bei) (?<x>.+)$'
       Out = 'реле: не срабатывает при ${x}' }
    @{ Rx = '^Info (?<x>.+)$';                        Out = 'сведения: ${x}' }
    @{ Rx = '^(?<x>.+?) defekt$';                     Out = '${x}: неисправен' }
    @{ Rx = '^(?<x>.+?) pruefen$';                    Out = '${x}: проверить' }
    @{ Rx = '^(?<x>.+?) unterbrochen$';               Out = '${x}: обрыв' }
    @{ Rx = '^(?<x>.+?) gestoert$';                   Out = '${x}: сбой' }
    @{ Rx = '^(?<x>.+?) Fehler$';                     Out = '${x}: неисправность' }
)

# ---------------------------------------------------------------------------
# 3. Перевод: глоссарий (ключ => значение), регистронезависимый
# ---------------------------------------------------------------------------
# Строки вида "немецкая фраза=>русская фраза". Применяются от длинных к
# коротким, по границам слов, поэтому составные термины перекрывают основу.
# Комментарии (#) и пустые строки игнорируются.

$LexiconText = @'
# --- характер неисправности -------------------------------------------------
Kurzschluss gegen U-Batt=>короткое замыкание на плюс бортсети
Kurzschluss gegen Masse=>короткое замыкание на массу
Kurzschluss nach Masse=>короткое замыкание на массу
Kurzschluss oder Leitungsunterbrechung=>короткое замыкание или обрыв цепи
Kurzschluss=>короткое замыкание
Leitungsunterbrechung=>обрыв цепи
Leitung offen=>обрыв провода
Unterbrechung=>обрыв
Uebertragungsfehler=>ошибка передачи данных
sporadischer Fehler=>плавающая неисправность
statischer Fehler=>постоянная неисправность
unbekannter Fehlerort=>неизвестное место неисправности
unbekannte Fehlerart=>неизвестный тип неисправности
unplausibler Wert, ungueltiger Arbeitsbereich=>недостоверное значение, недопустимый рабочий диапазон
unplausibles Signal=>недостоверный сигнал
Signal ungültig=>сигнал недостоверен
defekt=>неисправен
fehlt=>отсутствует
blockiert=>заблокирован
dauernd aktiv=>постоянно активен
staendig aktiv=>постоянно активен
klebt=>залипло
pruefen=>проверить
mehrdeutige Fehlerkombination=>неоднозначная комбинация неисправностей

# --- наружный свет: строки с заводскими обозначениями цепей ------------------
49HL: Blinker hinten links Unterbrechung=>задний левый указатель поворота: обрыв (49HL)
49HL+49ZL: Blinker hinten links und Zusatzblinker links Kurzschluss=>задний левый указатель поворота и левый дополнительный указатель поворота: короткое замыкание (49HL+49ZL)
49HL und 49ZL Blinker hinten links und Zusatzblinker links Unterbrechung=>задний левый указатель поворота и левый дополнительный указатель поворота: обрыв (49HL, 49ZL)
49HR: Blinker hinten rechts Unterbrechung=>задний правый указатель поворота: обрыв (49HR)
49HR: und 49ZR Blinker hinten rechts und Zusatzblinker rechts Unterbrechung=>задний правый указатель поворота и правый дополнительный указатель поворота: обрыв (49HR, 49ZR)
49HR+49ZR: Blinker hinten rechts und Zusatzblinker rechts Kurzschluss=>задний правый указатель поворота и правый дополнительный указатель поворота: короткое замыкание (49HR+49ZR)
49VL: Blinker vorne links Kurzschluss=>передний левый указатель поворота: короткое замыкание (49VL)
49VL: Blinker vorne links Unterbrechung=>передний левый указатель поворота: обрыв (49VL)
49VR: Blinker vorne rechts Kurzschluss=>передний правый указатель поворота: короткое замыкание (49VR)
49VR: Blinker vorne rechts Unterbrechung=>передний правый указатель поворота: обрыв (49VR)
49ZL: Zusatzblinker links Unterbrechung=>левый дополнительный указатель поворота: обрыв (49ZL)
49ZR: Zusatzblinker rechts Unterbrechung=>правый дополнительный указатель поворота: обрыв (49ZR)
54L: Bremslicht links Kurzschluss=>левый стоп-сигнал: короткое замыкание (54L)
54L: Bremslicht links Unterbrechung=>левый стоп-сигнал: обрыв (54L)
54M: Bremslicht Mitte Kurzschluss=>центральный стоп-сигнал: короткое замыкание (54M)
54M: Bremslicht Mitte Unterbrechung=>центральный стоп-сигнал: обрыв (54M)
54R: Bremslicht rechts Kurzschluss=>правый стоп-сигнал: короткое замыкание (54R)
54R: Bremslicht rechts Unterbrechung=>правый стоп-сигнал: обрыв (54R)
55 LED: Nebelschlusslicht LED Kurzschluss gegen Masse=>светодиод заднего противотуманного фонаря: короткое замыкание на массу (55 LED)
55 LED: Nebelschlusslicht LED Unterbrechung oder Kurzschluss gegen U-Batt=>светодиод заднего противотуманного фонаря: обрыв или короткое замыкание на плюс бортсети (55 LED)
55HL: Nebelschlusslicht links Kurzschluss=>левый задний противотуманный фонарь: короткое замыкание (55HL)
55HL: Nebelschlusslicht links Unterbrechung=>левый задний противотуманный фонарь: обрыв (55HL)
55HR: Nebelschlusslicht rechts Kurzschluss=>правый задний противотуманный фонарь: короткое замыкание (55HR)
55HR: Nebelschlusslicht rechts Unterbrechung=>правый задний противотуманный фонарь: обрыв (55HR)
55V RA Kurzschluss=>реле противотуманных фар: короткое замыкание (55V)
55V RA Unterbrechung=>реле противотуманных фар: обрыв (55V)
55V RA: Nebelscheinwerfer Relais Kurzschluss gegen U-Batt=>реле противотуманных фар: короткое замыкание на плюс бортсети (55V RA)
55V RA: Nebelscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse=>реле противотуманных фар: обрыв или короткое замыкание на массу (55V RA)
56AL: Fernlicht links Kurzschluss=>левый дальний свет: короткое замыкание (56AL)
56AL: Fernlicht links Unterbrechung=>левый дальний свет: обрыв (56AL)
56AR: Fernlicht rechts Kurzschluss=>правый дальний свет: короткое замыкание (56AR)
56AR: Fernlicht rechts Unterbrechung=>правый дальний свет: обрыв (56AR)
56BL: Abblendlicht links Kurzschluss=>левый ближний свет: короткое замыкание (56BL)
56BL: Abblendlicht links Unterbrechung=>левый ближний свет: обрыв (56BL)
56BR: Abblendlicht rechts Kurzschluss=>правый ближний свет: короткое замыкание (56BR)
56BR: Abblendlicht rechts Unterbrechung=>правый ближний свет: обрыв (56BR)
56Z RA Kurzschluss=>реле дополнительных фар: короткое замыкание (56Z)
56Z RA Unterbrechung=>реле дополнительных фар: обрыв (56Z)
56Z RA: Zusatzscheinwerfer Relais Kurzschluss gegen U-Batt=>реле дополнительных фар: короткое замыкание на плюс бортсети (56Z RA)
56Z RA: Zusatzscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse=>реле дополнительных фар: обрыв или короткое замыкание на массу (56Z RA)
58HL: Schlusslicht links hinten Kurzschluss=>задний левый габаритный огонь: короткое замыкание (58HL)
58HL: Schlusslicht links hinten Unterbrechung=>задний левый габаритный огонь: обрыв (58HL)
58HR: Schlusslicht rechts hinten Kurzschluss=>задний правый габаритный огонь: короткое замыкание (58HR)
58HR: Schlusslicht rechts hinten Unterbrechung=>задний правый габаритный огонь: обрыв (58HR)
58K: Kennzeichenleuchte Kurzschluss=>подсветка номерного знака: короткое замыкание (58K)
58K: Kennzeichenleuchte Unterbrechung=>подсветка номерного знака: обрыв (58K)
58K+KRB: mehrdeutige Fehlerkombination=>подсветка номерного знака и подсветка багажника: неоднозначная комбинация неисправностей (58K+KRB)
58VL: und 58IVL und 58IHL: Standlicht vorne links und Seitenmarkierungslicht vorne links und Seitenmarkierungslicht hinten links Unterbrechung=>передний левый габаритный огонь, передний и задний левые боковые габаритные фонари: обрыв цепи (58VL, 58IVL, 58IHL)
58VL/58IVL/58IHL: Standlicht vorne links oder Seitenmarkierungslicht vorne links oder Seitenmarkierungslicht hinten links Kurzschluss=>передний левый габаритный огонь или передний и задний левые боковые габаритные фонари: короткое замыкание (58VL/58IVL/58IHL)
58VL+58IVL+58IHL+58HL: mehrdeutige Fehlerkombination=>передний и задний левые габаритные огни и боковые габаритные фонари: неоднозначная комбинация неисправностей (58VL+58IVL+58IHL+58HL)
58VR: und 58IVR und 58IHR: Standlicht vorne rechts und Seitenmarkierungslicht vorne rechts und Seitenmarkierungslicht hinten rechts Unterbrechung=>передний правый габаритный огонь, передний и задний правые боковые габаритные фонари: обрыв цепи (58VR, 58IVR, 58IHR)
58VR/58IVR/58IHR: Standlicht vorne rechts oder Seitenmarkierungslicht vorne rechts oder Seitenmarkierungslicht hinten rechts Kurzschluss=>передний правый габаритный огонь или передний и задний правые боковые габаритные фонари: короткое замыкание (58VR/58IVR/58IHR)
58VR+58IVR+58IHR+58HR: mehrdeutige Fehlerkombination=>передний и задний правые габаритные огни и боковые габаритные фонари: неоднозначная комбинация неисправностей (58VR+58IVR+58IHR+58HR)

# --- текст приложения капсом (таблицы f5749f / f5744a и др.) ------------------
FAHRER-RELAIS NC FEHLER=>реле водительской двери, нормально замкнутый контакт: неисправность
FAHRER-RELAIS NO FEHLER=>реле водительской двери, нормально разомкнутый контакт: неисправность
GEMEINS. RELAIS NC FEHLER=>общее реле, нормально замкнутый контакт: неисправность
GEMEINS. RELAIS NO FEHLER=>общее реле, нормально разомкнутый контакт: неисправность
RUHERELAIS NC FEHLER=>реле покоя, нормально замкнутый контакт: неисправность
RUHERELAIS NO FEHLER=>реле покоя, нормально разомкнутый контакт: неисправность
SUPER-RELAIS NC FEHLER=>главное реле, нормально замкнутый контакт: неисправность
SUPER-RELAIS NO FEHLER=>главное реле, нормально разомкнутый контакт: неисправность
FAH FEN HEBEN RELAIS NC FEHLER=>реле подъёма левого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность
FAH FEN HEBEN RELAIS NO FEHLER=>реле подъёма левого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность
FAH FEN SENKEN RELAIS NC FEHLER=>реле опускания левого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность
FAH FEN SENKEN RELAIS NO FEHLER=>реле опускания левого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность
BEIF FEN HEBEN RELAIS NC FEHLER=>реле подъёма правого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность
BEIF FEN HEBEN RELAIS NO FEHLER=>реле подъёма правого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность
BEIF FEN SENKEN RELAIS NC FEHLER=>реле опускания правого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность
BEIF FEN SENKEN RELAIS NO FEHLER=>реле опускания правого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность
FAH FEN AUSGANG EIN FEHLER=>выход левого переднего стеклоподъёмника: неисправность при включении
FAH FEN AUSGANG AUS FEHLER=>выход левого переднего стеклоподъёмника: неисправность при выключении
BEIF FEN AUSGANG EIN FEHLER=>выход правого переднего стеклоподъёмника: неисправность при включении
BEIF FEN AUSGANG AUS FEHLER=>выход правого переднего стеклоподъёмника: неисправность при выключении
FAH FEN EINKLEMMSCHUTZ FEHLER=>защита от зажима левого переднего стеклоподъёмника: неисправность
BEIF FEN EINKLEMMSCHUTZ FEHLER=>защита от зажима правого переднего стеклоподъёмника: неисправность
FRONTWISCHER EIN FEHLER=>передний стеклоочиститель: неисправность при включении
FRONTWISCHER AUS FEHLER=>передний стеклоочиститель: неисправность при выключении
FRONTWISCHER GESCHW EIN FEHLER=>передний стеклоочиститель, высокая скорость: неисправность при включении
FRONTWISCHER GESCHW AUS FEHLER=>передний стеклоочиститель, высокая скорость: неисправность при выключении
FRONTWISCHER BLOCKIERT FEHLER=>передний стеклоочиститель: блокировка
FRONTWISCHER RÜCKMELD FEHLER=>передний стеклоочиститель: нет сигнала обратной связи
HECKWISCHER EIN FEHLER=>задний стеклоочиститель: неисправность при включении
HECKWISCHER AUS FEHLER=>задний стеклоочиститель: неисправность при выключении
HECKWISCHER BLOCKIERT FEHLER=>задний стеклоочиститель: блокировка
FRISCHLUFT EIN FEHLER=>приточный воздух: неисправность при включении
FRISCHLUFT AUS FEHLER=>приточный воздух: неисправность при выключении
UMLUFT EIN FEHLER O. FRISCHLUFT EIN FEHLER=>рециркуляция или приточный воздух: неисправность при включении
UMLUFT AUS FEHLER=>рециркуляция: неисправность при выключении
HHS EIN FEHLER=>обогрев заднего стекла: неисправность при включении
HHS AUS FEHLER=>обогрев заднего стекла: неисправность при выключении
HFS EIN FEHLER=>обогрев лобового стекла: неисправность при включении
HFS AUS FEHLER=>обогрев лобового стекла: неисправность при выключении
WASCHANLAGE EIN FEHLER=>омыватель стекла: неисправность при включении
WASCHANLAGE AUS FEHLER=>омыватель стекла: неисправность при выключении
GEBLÄSEMOTOR EIN FEHLER=>мотор вентилятора: неисправность при включении
GEBLÄSEMOTOR AUS FEHLER=>мотор вентилятора: неисправность при выключении
ZUSATZLEUCHTE EIN FEHLER=>дополнительный фонарь: неисправность при включении
ZUSATZLEUCHTE AUS FEHLER=>дополнительный фонарь: неисправность при выключении
NSW EIN FEHLER=>противотуманные фары: неисправность при включении
NSW AUS FEHLER=>противотуманные фары: неисправность при выключении
KLIMAKOMPRESSOR FEHLER=>компрессор кондиционера: неисправность
DATENBUS FEHLER=>шина данных: неисправность
REGENSENSOR FEHLER=>датчик дождя: неисправность
BLINKER LINKS AUS FEHLER=>левый указатель поворота: неисправность при выключении
BLINKER RECHTS AUS FEHLER=>правый указатель поворота: неисправность при выключении
GEPÄCKR. ENTRIEG. AUS FEHLER=>разблокировка крышки багажника: неисправность при выключении
BBUS AKUST. ALARM EIN FEHLER=>акустическая сигнализация BBUS: неисправность при включении
BBUS AKUST. ALARM AUS FEHLER=>акустическая сигнализация BBUS: неисправность при выключении
BBUS SCHÄRFEN ENTSCHÄRFEN EIN FEHLER=>постановка и снятие с охраны BBUS: неисправность при включении
BBUS SCHÄRFEN ENTSCHÄRFEN AUS FEHLER=>постановка и снятие с охраны BBUS: неисправность при выключении
DIRECTION INDICATOR Schalter Kurzschluss=>выключатель указателей поворота: короткое замыкание
FLASH BEAM Schalter Kurzschluss=>выключатель светового сигнала: короткое замыкание
FUSE 30A=>предохранитель 30A
FUSE 30B=>предохранитель 30B
FUSE 30CDL=>предохранитель 30CDL
FUSE 30DW=>предохранитель 30DW
FUSE 30E=>предохранитель 30E
FUSE 30IB=>предохранитель 30IB
FUSE 30PW=>предохранитель 30PW
Trailer BL=>указатель поворота прицепа левый
Trailer BLK L=>контрольная лампа указателя поворота прицепа левая
Trailer BLK R=>контрольная лампа указателя поворота прицепа правая
Trailer NSL RF=>задний противотуманный фонарь и фонарь заднего хода прицепа
Trailer SL L=>задний габаритный фонарь прицепа левый
Trailer SL R=>задний габаритный фонарь прицепа правый
Trailer=>прицеп
FWT-Mode=>режим FWT

# --- кузов, замки, сигнализация ----------------------------------------------
Zentralverriegelung: Crash-Eingang dauernd aktiv/Crash-Sensor ausgelöst=>центральный замок: вход сигнала удара постоянно активен, датчик удара сработал
Zentralverriegelung: Crash-Eingang dauernd aktiv=>центральный замок: вход сигнала удара постоянно активен
Zentralverriegelung: Kurzschluss gegen Masse oder Leitungsunterbrechung bei Relais fuer Entriegeln Heckscheibe=>реле разблокировки крышки багажника: короткое замыкание на массу или обрыв цепи
Zentralverriegelung: Kurzschluss oder Leitungsunterbrechung bei Antrieb Heckklappe=>привод крышки багажника: короткое замыкание или обрыв цепи
Zentralverriegelung: Kurzschluss bei Antrieb Heckklappe=>привод крышки багажника: короткое замыкание
Zentralverriegelung: Leitungsunterbrechung bei Antrieb Heckklappe=>привод крышки багажника: обрыв цепи
Zentralverriegelung: Relais zieht nicht an bei Verriegeln Fahrertuer=>центральный замок: реле не срабатывает при запирании двери водителя
Zentralverriegelung: Relais zieht nicht an bei Verriegeln=>центральный замок: реле не срабатывает при запирании
Zentralverriegelung: Relais zieht nicht an bei Entriegeln=>центральный замок: реле не срабатывает при отпирании
Zentralverriegelung: Relais zieht nicht an bei Sichern=>центральный замок: реле не срабатывает при постановке на охрану
Zentralverriegelung Relais Verriegeln Fahrertuer: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt=>реле запирания двери водителя: размыкающий контакт разомкнут или замыкающий контакт залип
Zentralverriegelung Relais Verriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt=>реле запирания: размыкающий контакт разомкнут или замыкающий контакт залип
Zentralverriegelung Relais Entriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt=>реле отпирания: размыкающий контакт разомкнут или замыкающий контакт залип
Zentralverriegelung Relais Sichern: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt=>реле постановки на охрану: размыкающий контакт разомкнут или замыкающий контакт залип
Zentralverriegelung: Schlosskontakt Fahrertuer ERFT und VRFT gleichzeitig aktiv=>замок двери водителя: контакты ERFT и VRFT активны одновременно
Zentralverriegelung: Schlosskontakt Beifahrertuer ERBT und VRBT gleichzeitig aktiv=>замок двери пассажира: контакты ERBT и VRBT активны одновременно
Zentralverriegelung: Schlosskontakt Fahrertuer=>замок двери водителя: контакт
Zentralverriegelung: Schlosskontakt Beifahrertuer=>замок двери пассажира: контакт
Zentralverriegelung: Sicherung=>центральный замок: предохранитель
Zentralverriegelung=>центральный замок
ZV-Antrieb BT kurzgeschlossen=>привод центрального замка правой двери: короткое замыкание
ZV-Antrieb BT unterbrochen=>привод центрального замка правой двери: обрыв
ZV-Antrieb BT oder Leitung STZVBT defekt=>привод центрального замка правой двери или провод STZVBT: неисправен
ZV-Antrieb FT kurzgeschlossen=>привод центрального замка левой двери: короткое замыкание
ZV-Antrieb FT unterbrochen=>привод центрального замка левой двери: обрыв
ZV-Antrieb FT oder Leitung STZVFT defekt=>привод центрального замка левой двери или провод STZVFT: неисправен
Fensterheber: Relais klebt bei Fahrertuer=>стеклоподъёмник двери водителя: реле залипло
Fensterheber: Relais klebt bei Beifahrertuer=>стеклоподъёмник двери пассажира: реле залипло
Fensterheber: Relais klebt bei Fahrerseite hinten=>задний левый стеклоподъёмник: реле залипло
Fensterheber: Relais klebt bei Beifahrerseite hinten=>задний правый стеклоподъёмник: реле залипло
Fensterheber: Sicherung=>стеклоподъёмники: предохранитель
Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrertuer=>стеклоподъёмник двери водителя: обрыв защитной планки антизажима или рассинхронизация электроники EKS
Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrertuer=>стеклоподъёмник двери пассажира: обрыв защитной планки антизажима или рассинхронизация электроники EKS
Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrerseite hinten=>задний левый стеклоподъёмник: обрыв защитной планки антизажима или рассинхронизация электроники EKS
Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrerseite hinten=>задний правый стеклоподъёмник: обрыв защитной планки антизажима или рассинхронизация электроники EKS
Fensterheber: Unterbrechung Einklemmschutzleiste Fahrertuer=>стеклоподъёмник двери водителя: обрыв защитной планки антизажима
Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrertuer=>стеклоподъёмник двери пассажира: обрыв защитной планки антизажима
Fensterheber: Unterbrechung Einklemmschutzleiste Fahrerseite hinten=>задний левый стеклоподъёмник: обрыв защитной планки антизажима
Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrerseite hinten=>задний правый стеклоподъёмник: обрыв защитной планки антизажима
Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrertuer=>стеклоподъёмник двери водителя: обрыв электромотора или реле
Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrertuer=>стеклоподъёмник двери пассажира: обрыв электромотора или реле
Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrerseite hinten=>задний левый стеклоподъёмник: обрыв электромотора или реле
Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrerseite hinten=>задний правый стеклоподъёмник: обрыв электромотора или реле
Fensterheber: Unterbrechung Motor oder Relais Fahrertuer=>стеклоподъёмник двери водителя: обрыв мотора или реле
Fensterheber: Unterbrechung Motor oder Relais Beifahrertuer=>стеклоподъёмник двери пассажира: обрыв мотора или реле
Fensterheber: Unterbrechung Motor oder Relais Fahrerseite hinten=>задний левый стеклоподъёмник: обрыв мотора или реле
Fensterheber: Unterbrechung Motor oder Relais Beifahrerseite hinten=>задний правый стеклоподъёмник: обрыв мотора или реле
Fensterheberschalter HL Signal ungültig=>выключатель стеклоподъёмника задний левый: сигнал недостоверен
Fensterheberschalter HR Signal ungültig=>выключатель стеклоподъёмника задний правый: сигнал недостоверен
Fensterheberschalter VL Signal ungültig=>выключатель стеклоподъёмника передний левый: сигнал недостоверен
Fensterheberschalter VR Signal ungültig=>выключатель стеклоподъёмника передний правый: сигнал недостоверен
Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen Masse oder Leitungsunterbrechung=>сирена, радиодатчик объёма, датчик наклона или провод STDWA: короткое замыкание на массу или обрыв цепи
Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen U-Batt=>сирена, радиодатчик объёма, датчик наклона или провод STDWA: короткое замыкание на плюс бортсети
Diebstahlwarnanlage: DWA-LED oder Leitung DWALED Kurzschluss gegen U-Batt=>светодиод охранной сигнализации или провод DWALED: короткое замыкание на плюс бортсети
Diebstahlwarnanlage: Sirene Kurzschluss gegen U-Batt=>сирена: короткое замыкание на плюс бортсети
Diebstahlwarnanlage: STDWA Kurzschluss gegen U-Batt=>линия STDWA: короткое замыкание на плюс бортсети
Diebstahlwarnanlage: Innenraumschutz hinten=>датчик объёма салона, задняя часть
Diebstahlwarnanlage: Innenraumschutz=>датчик объёма салона
Diebstahlwarnanlage: Neigungsgeber=>датчик наклона
DWA-LED: Kurzschluss gegen U-Batt oder Leitung DWAL=>светодиод охранной сигнализации: короткое замыкание на плюс бортсети или провод DWAL
DWA-LED: Unterbrechung oder Leitung DWAL, KL30=>светодиод охранной сигнализации: обрыв или провод DWAL, клемма 30
DWALED: DWA LED Kurzschluss gegen Masse=>светодиод охранной сигнализации: короткое замыкание на массу (DWALED)
DWALED: DWA LED Unterbrechung oder Kurzschluss gegen U-Batt=>светодиод охранной сигнализации: обрыв или короткое замыкание на плюс бортсети (DWALED)
Neigungsgeber: Sicherung oder Leitung=>датчик наклона: предохранитель или проводка
Innenraumschutz hinten: Sicherung oder Leitung=>датчик объёма салона, задняя часть: предохранитель или проводка
Innenraumschutz: Sicherung oder Leitung=>датчик объёма салона: предохранитель или проводка
Crash-Sensor dauernd aktiv=>датчик удара постоянно активен
Energiesparmode aktiviert=>режим энергосбережения активирован
Energiesparmode aktiv=>режим энергосбережения активен
Energiesparmode gesetzt=>режим энергосбережения установлен
Verbraucherabschaltung 2: Kurzschluss gegen U-Batt=>отключение потребителей 2: короткое замыкание на плюс бортсети
Verbraucherabschaltung 2: Kurzschluss gegen Masse=>отключение потребителей 2: короткое замыкание на массу
Verbraucherabschaltung 1: Kurzschluss gegen Masse=>отключение потребителей 1: короткое замыкание на массу
Sicherung Fensterheber hinten=>предохранитель задних стеклоподъёмников
Sicherung Innenraumbeleuchtung=>предохранитель освещения салона
Sicherung DWA-Horn=>предохранитель сирены охранной сигнализации
Codierung Block 1 oder Block 2 nicht erfolgt=>кодирование блока 1 или блока 2 не выполнено
Codierung Block 1 oder Block 2 nicht korrekt=>кодирование блока 1 или блока 2 некорректно
Codierung Block 0 nicht erfolgt=>кодирование блока 0 не выполнено
Codierung Block 0 nicht korrekt=>кодирование блока 0 некорректно
BC1rd Kodierung im Anlieferzustand=>BC1rd: кодирование в заводском состоянии
BC1rd: uncodiert oder Codierung verloren=>BC1rd: не закодирован или кодировка утеряна
Grundmodul V: uncodiert oder Codierung verloren=>базовый модуль V: не закодирован или кодировка утеряна
Interner Fehler im Grundmodul V: interne Spannung=>внутренняя неисправность базового модуля V: внутреннее напряжение
Interner Fehler im Grundmodul V: Prozessor Watchdog=>внутренняя неисправность базового модуля V: сторожевой таймер процессора
Interner Fehler im Grundmodul V: Prozessor ROM=>внутренняя неисправность базового модуля V: ПЗУ процессора
Interner Fehler im Grundmodul V: Prozessor Interrupt=>внутренняя неисправность базового модуля V: прерывание процессора
Interner Fehler im Grundmodul V: Checksum ROM=>внутренняя неисправность базового модуля V: контрольная сумма ПЗУ
Interner Fehler im Grundmodul V: EEPROM=>внутренняя неисправность базового модуля V: EEPROM
Interner Fehler im Grundmodul V: Taktgeber=>внутренняя неисправность базового модуля V: тактовый генератор
Interner Fehler: interne Spannung=>внутренняя неисправность: внутреннее напряжение
Interner Fehler: Prozessor Watchdog=>внутренняя неисправность: сторожевой таймер процессора
Interner Fehler: Prozessor ROM=>внутренняя неисправность: ПЗУ процессора
Interner Fehler: Prozessor Interrupt=>внутренняя неисправность: прерывание процессора
Interner Fehler: Checksum ROM=>внутренняя неисправность: контрольная сумма ПЗУ
Interner Fehler: EEPROM schreiben=>внутренняя неисправность: запись EEPROM
Interner Fehler: EEPROM lesen=>внутренняя неисправность: чтение EEPROM
Interner Fehler: Taktgeber=>внутренняя неисправность: тактовый генератор
Interner Fehler: ADC defekt=>внутренняя неисправность: АЦП неисправен
Fehler Checksumme EEPROM=>неисправность контрольной суммы EEPROM
Fehler Checksumme ROM=>неисправность контрольной суммы ПЗУ
EEPROM-Fehler des Mikro-Prozessors=>неисправность EEPROM микропроцессора
RAM-Fehler des Mikro-Prozessors=>неисправность ОЗУ микропроцессора
ROM-Fehler des Mikro-Prozessors=>неисправность ПЗУ микропроцессора
Fehler im RAM=>неисправность ОЗУ
Fehler externes RAM links=>неисправность внешнего ОЗУ слева
Fehler externes RAM rechts=>неисправность внешнего ОЗУ справа
Fehler externes RAM=>неисправность внешнего ОЗУ
EEPROM CCM=>EEPROM CCM
Leitung Klemme R am GM III=>провод клеммы R в GM III
Leitung WI1 Kurzschluss gegen U-Batt oder Wischerrelais 1=>провод WI1 или реле стеклоочистителя 1: короткое замыкание на плюс бортсети
Leitung WI1 Unterbrechung oder Wischerrelais 1=>провод WI1 или реле стеклоочистителя 1: обрыв
Leitung WI2 Kurzschluss gegen U-Batt oder Wischerrelais 2=>провод WI2 или реле стеклоочистителя 2: короткое замыкание на плюс бортсети
Leitung WI2 Unterbrechung oder Wischerrelais 2=>провод WI2 или реле стеклоочистителя 2: обрыв

# --- стеклоочистители и омыватели --------------------------------------------
Wischer vorne: blockiert oder Rueckstellkontakt=>передний стеклоочиститель: блокировка или контакт возврата
Wischer hinten: blockiert oder Rueckstellkontakt=>задний стеклоочиститель: блокировка или контакт возврата
Wischer: blockiert oder Rueckstellkontakt=>стеклоочиститель: блокировка или контакт возврата
Wischer vorne: Pumpe fuer Scheibenwaschen oder Behaelter leer=>передний стеклоочиститель: насос омывателя неисправен или бачок пуст
Wischer: Pumpe fuer Scheibenwaschen oder Behaelter leer=>стеклоочиститель: насос омывателя неисправен или бачок пуст
Wischer vorne: Relais fehlt oder Leitung fuer Wischer ein Kurzschluss gegen Masse oder Leitungsunterbrechung=>передний стеклоочиститель: нет реле либо провод включения замкнут на массу или оборван
Wischer vorne: Relais fehlt oder Leitung fuer Wischerstufe 2 Kurzschluss gegen Masse oder Leitungsunterbrechung=>передний стеклоочиститель: нет реле либо провод 2-й ступени замкнут на массу или оборван
Wischer vorne: Relais oder Leitung WI1 Kurzschluss gegen U-Batt fuer Wischer ein=>передний стеклоочиститель: реле или провод WI1 включения — короткое замыкание на плюс бортсети
Wischer vorne: Relais oder Leitung WI2 Kurzschluss gegen U-Batt fuer Wischer ein=>передний стеклоочиститель: реле или провод WI2 включения — короткое замыкание на плюс бортсети
Wischer: Relais fehlt oder Relais / Leitung fuer Wischerstufe 2=>стеклоочиститель: нет реле либо реле или провод 2-й ступени
Wischer: Relais oder Leitung fuer Wischer ein=>стеклоочиститель: реле или провод включения
Wischer: Relais Pumpe oder Leitung fuer Scheinwerferreinigung=>стеклоочиститель: реле насоса или провод омывателя фар
Wischer: Sicherung fuer Pumpe, Innenlicht, Verbraucherabschaltung=>стеклоочиститель: предохранитель насоса, освещения салона и отключения потребителей
Wischermotor blockiert, Rueckstellkontakt, Wischerrelais=>мотор стеклоочистителя: блокировка, контакт возврата или реле стеклоочистителя
Wischerschalter (Potentiometer): Kurzschluss gegen Masse=>выключатель стеклоочистителя (потенциометр): короткое замыкание на массу
Wischerschalter (Potentiometer): Leitungsunterbrechung oder Kurzschluss gegen U-Batt=>выключатель стеклоочистителя (потенциометр): обрыв цепи или короткое замыкание на плюс бортсети
Wischerschalter, Potentiometer=>выключатель стеклоочистителя, потенциометр
Wascherpumpe Unterbrechung=>насос омывателя стекла: обрыв
Kurzschluss Wascherpumpe=>насос омывателя стекла: короткое замыкание
Scheinwerferpumpe: Relais oder Leitung SRA Kurzschluss gegen U-Batt=>насос омывателя фар (реле или провод SRA): короткое замыкание на плюс бортсети
Scheinwerferreinigung: Relais oder Leitung fuer Pumpe Kurzschluss gegen Masse oder Leitungsunterbrechung=>омыватель фар: короткое замыкание на массу или обрыв цепи (реле или провод насоса)
Leitung SRA Unterbrechung oder Relais SRA=>провод или реле SRA: обрыв
Waschwasserstand=>уровень омывающей жидкости
Regen/Licht-Sensor: Fehler oder unplausibles Signal (FLC in Fail Save Mode)=>датчик дождя и света: неисправность или недостоверный сигнал (FLC в аварийном режиме)
Keine Rückmeldung vom Regensensor=>нет сигнала обратной связи от датчика дождя
Fehler Kommunikation mit Regen/Licht - Sensor=>сбой связи с датчиком дождя и света

# --- шина и обмен данными ----------------------------------------------------
K-Bus Aussentemperatur=>K-Bus: нет сигнала наружной температуры
K-Bus Drehzahl=>K-Bus: нет сигнала частоты вращения
K-Bus Geschwindigkeit=>K-Bus: нет сигнала скорости
K-Bus Kuehlmitteltemperatur=>K-Bus: нет сигнала температуры охлаждающей жидкости
K-Bus oder Steuergeraet fuer Instrumenten-Kombination (Gateway)=>K-Bus или блок управления комбинации приборов (шлюз)
Leitung ABS-Signal oder IKE fehlt=>провод сигнала ABS или IKE: отсутствует
Leitung ABS-Signal oder IKE unplausibel=>провод сигнала ABS или IKE: недостоверный сигнал
Leitung Tacho A oder IKE fehlt=>провод Tacho A или IKE: отсутствует
Leitung Tacho A oder IKE unplausibel=>провод Tacho A или IKE: недостоверный сигнал

# --- регулировка угла наклона фар --------------------------------------------
LWR hinterer Sensor Unterbrechung=>LWR: обрыв заднего датчика
LWR vorderer Sensor Unterbrechung=>LWR: обрыв переднего датчика
LWR, hinterer Beladungssensor Kurzschluss nach Masse=>LWR: задний датчик загрузки — короткое замыкание на массу
LWR, hinterer Beladungssensor Unterbrechung=>LWR: задний датчик загрузки — обрыв
LWR, vorderer Beladungssensor Kurzschluss nach Masse=>LWR: передний датчик загрузки — короткое замыкание на массу
LWR, vorderer Beladungssensor Unterbrechung=>LWR: передний датчик загрузки — обрыв
LWR Spulenfehler=>LWR: неисправность обмотки
LWR Treiberfehler=>LWR: неисправность драйвера
LWR-Potentiometer offen=>LWR: обрыв потенциометра
LWR-Poti defekt=>LWR: потенциометр неисправен
Steuergeraetefehler im LWR-Teil=>неисправность блока управления в части LWR
Fehler am Treiberbaustein LWR=>неисправность драйвера LWR
Ansteuerung Q11/Q12 LWR=>управление Q11/Q12 регулировки угла наклона фар
Ansteuerung Q21/Q22 LWR=>управление Q21/Q22 регулировки угла наклона фар
sporadischer Fehler bei Ansteuerung LWR-Treiber=>плавающая неисправность при управлении драйвером LWR
sporadischer Fehler beim Ansteuern des LWR-Treibers=>плавающая неисправность при управлении драйвером LWR

# --- наружные зеркала --------------------------------------------------------
Fahrerspiegel: Interner Fehler: Timer Watchdog=>левое зеркало: внутренняя неисправность — сторожевой таймер
Beifahrerspiegel: Interner Fehler: Timer Watchdog=>правое зеркало: внутренняя неисправность — сторожевой таймер
Fahrerspiegel: Kurzschluss Heizung=>обогрев левого зеркала: короткое замыкание
Beifahrerspiegel: Kurzschluss Heizung=>обогрев правого зеркала: короткое замыкание
Fahrerspiegel: Unterbrechung Heizung=>обогрев левого зеркала: обрыв
Beifahrerspiegel: Unterbrechung Heizung=>обогрев правого зеркала: обрыв
Fahrerspiegel: Kurzschluss Motor Achse 1/3=>мотор левого зеркала, ось 1/3: короткое замыкание
Fahrerspiegel: Kurzschluss Motor Achse 2/4=>мотор левого зеркала, ось 2/4: короткое замыкание
Fahrerspiegel: Kurzschluss Motor Einklappen=>мотор складывания левого зеркала: короткое замыкание
Fahrerspiegel: Unterbrechung Motor Achse 1/3=>мотор левого зеркала, ось 1/3: обрыв
Fahrerspiegel: Unterbrechung Motor Achse 2/4=>мотор левого зеркала, ось 2/4: обрыв
Fahrerspiegel: Unterbrechung Motor Einklappen=>мотор складывания левого зеркала: обрыв
Fahrerspiegel: Potentiometer Achse 1/3=>потенциометр левого зеркала, ось 1/3
Fahrerspiegel: Potentiometer Achse 2/4=>потенциометр левого зеркала, ось 2/4
Beifahrerspiegel: Kurzschluss Motor Achse 1/3=>мотор правого зеркала, ось 1/3: короткое замыкание
Beifahrerspiegel: Kurzschluss Motor Achse 2/4=>мотор правого зеркала, ось 2/4: короткое замыкание
Beifahrerspiegel: Kurzschluss Motor Einklappen=>мотор складывания правого зеркала: короткое замыкание
Beifahrerspiegel: Unterbrechung Motor Achse 1/3=>мотор правого зеркала, ось 1/3: обрыв
Beifahrerspiegel: Unterbrechung Motor Achse 2/4=>мотор правого зеркала, ось 2/4: обрыв
Beifahrerspiegel: Unterbrechung Motor Einklappen=>мотор складывания правого зеркала: обрыв
Beifahrerspiegel: Potentiometer Achse 1/3=>потенциометр правого зеркала, ось 1/3
Beifahrerspiegel: Potentiometer Achse 2/4=>потенциометр правого зеркала, ось 2/4
keine Antwort Beifahrerspiegel=>нет ответа от правого зеркала
keine Antwort Fahrerspiegel=>нет ответа от левого зеркала
keine Antwort Schalterblock=>нет ответа от блока выключателей
Spiegelverstellschalter (Horizontal) Signal ungültig=>выключатель регулировки зеркал (горизонталь): сигнал недостоверен
Spiegelverstellschalter (Vertikal) Signal ungültig=>выключатель регулировки зеркал (вертикаль): сигнал недостоверен
Kurzschluss Spiegelheizung BT oder Leitungen=>обогрев правого зеркала или проводка: короткое замыкание
Kurzschluss Spiegelheizung FT oder Leitungen=>обогрев левого зеркала или проводка: короткое замыкание
Unterbrechung Spiegelheizung BT oder Leitungen=>обогрев правого зеркала или проводка: обрыв
Unterbrechung Spiegelheizung FT oder Leitungen=>обогрев левого зеркала или проводка: обрыв
Kurzschluss Spiegelmotor BT Einklappen=>мотор складывания правого зеркала: короткое замыкание
Kurzschluss Spiegelmotor BT Horizontal=>мотор привода правого зеркала по горизонтали: короткое замыкание
Kurzschluss Spiegelmotor BT Vertikal=>мотор привода правого зеркала по вертикали: короткое замыкание
Kurzschluss Spiegelmotor FT Einklappen=>мотор складывания левого зеркала: короткое замыкание
Kurzschluss Spiegelmotor FT Horizontal=>мотор привода левого зеркала по горизонтали: короткое замыкание
Kurzschluss Spiegelmotor FT Vertikal=>мотор привода левого зеркала по вертикали: короткое замыкание
Unterbrechung Spiegelmotor BT Einklappen=>мотор складывания правого зеркала: обрыв
Unterbrechung Spiegelmotor BT Horizontal=>мотор привода правого зеркала по горизонтали: обрыв
Unterbrechung Spiegelmotor BT Vertikal=>мотор привода правого зеркала по вертикали: обрыв
Unterbrechung Spiegelmotor FT Einklappen=>мотор складывания левого зеркала: обрыв
Unterbrechung Spiegelmotor FT Horizontal=>мотор привода левого зеркала по горизонтали: обрыв
Unterbrechung Spiegelmotor FT Vertikal=>мотор привода левого зеркала по вертикали: обрыв
Spiegel BT, Potentiometer Horizontal oder Leitungen=>потенциометр горизонтали правого зеркала или проводка
Spiegel BT, Potentiometer Vertikal oder Leitungen=>потенциометр вертикали правого зеркала или проводка
Spiegel FT, Potentiometer Horizontal oder Leitungen=>потенциометр горизонтали левого зеркала или проводка
Spiegel FT, Potentiometer Vertikal oder Leitungen=>потенциометр вертикали левого зеркала или проводка
Kurzschluss VA=>цепь отключения потребителей (VA): короткое замыкание
Kurzschluss ADV-Motor=>мотор ADV: короткое замыкание
Unterbrechung ADV-Motor=>мотор ADV: обрыв
Kurzschluss Datenleitung gegen U-Batt=>информационная линия: короткое замыкание на плюс бортсети
Kurzschluss Versorgungs-/Datenleitung gegen Masse=>линия питания и данных: короткое замыкание на массу
Kurzschluss Signal DWAH oder Leitungen=>сигнал DWAH или проводка: короткое замыкание
Kurzschluss Schirm Wandlerleitung=>экран линии датчика парковки: короткое замыкание
Kurzschluss OEH oder Zuleitung=>обогрев OEH или питающий провод: короткое замыкание
Unterbrechung OEH oder Zuleitung=>обогрев OEH или питающий провод: обрыв
Kurzschluss Servoventil oder Leitungen=>сервоклапан или проводка: короткое замыкание
Unterbrechung Servoventil oder Leitungen=>сервоклапан или проводка: обрыв
Kurzschluss Tuerschlossheizung=>обогрев замка двери: короткое замыкание
Leitungsunterbrechung Tuerschlossheizung=>обогрев замка двери: обрыв цепи
Kurzschluss Innenraumbeleuchtung=>освещение салона: короткое замыкание
Leitungsunterbrechung Innenraumbeleuchtung=>освещение салона: обрыв цепи
Innenlicht: Kurzschluss=>внутреннее освещение: короткое замыкание
Innenlicht: Leitungsunterbrechung=>внутреннее освещение: обрыв цепи
MuW Master (vorn links): defekt=>модуль MuW, ведущий (спереди слева): неисправен
MuW Slave1 (vorn rechts): defekt=>модуль MuW, ведомый 1 (спереди справа): неисправен
MuW Slave2 (hinten rechts):defekt=>модуль MuW, ведомый 2 (сзади справа): неисправен
MuW Slave3 (hinten links): defekt=>модуль MuW, ведомый 3 (сзади слева): неисправен
BLK-Schalter / Leitung, Kurzschluss gegen Masse=>выключатель или провод BLK: короткое замыкание на массу
FL-/LH-Schalter, Kurzschluss gegen Masse=>выключатель FL/LH: короткое замыкание на массу
Leitung / Schalter Blinker, Kurzschluss gegen Masse=>провод или выключатель указателей поворота: короткое замыкание на массу
Leitung / Schalter Fernlicht/Lichthupe, Kurzschluss gegen Masse=>провод или выключатель дальнего света и светового сигнала: короткое замыкание на массу
Leitung Bremslichtschalter, Kurzschluss gegen Masse=>провод выключателя стоп-сигналов: короткое замыкание на массу
Leitung Bremslichtschalter, Unterbrechung=>провод выключателя стоп-сигналов: обрыв
Leitung Dimmerpoti, Unterbrechung=>провод потенциометра яркости: обрыв
Dimmer-Potentiometer offen=>потенциометр регулировки яркости: обрыв
Dimmer-Poti defekt=>потенциометр регулировки яркости: неисправен
LM-interne Schalterabfrageschaltung defekt=>внутренняя схема опроса выключателей модуля света: неисправна
LM-interne Versorgungsspannung fehlerhaft=>внутреннее напряжение питания модуля света: неисправно
LM-interner Datenbus defekt=>внутренняя шина данных модуля света: неисправна
Bremslicht Schalter Kurzschluss=>выключатель стоп-сигналов: короткое замыкание
Bremslichtschalter defekt=>выключатель стоп-сигналов: неисправен
Bremslichtschalter, Kurzschluss gegen Masse=>выключатель стоп-сигналов: короткое замыкание на массу
Bremslichtschalter, Leitung offen=>выключатель стоп-сигналов: обрыв провода
Diagnose-Leitung U10 defekt=>диагностическая линия U10: неисправна
Diagnose-Leitung U11/1 defekt=>диагностическая линия U11/1: неисправна
Diagnose-Leitung U11/2 defekt=>диагностическая линия U11/2: неисправна
Diagnose-Leitung U12/1 defekt=>диагностическая линия U12/1: неисправна
Diagnose-Leitung U12/2 defekt=>диагностическая линия U12/2: неисправна
Anhaenger, Blinker links defekt=>прицеп, левый указатель поворота: неисправен
Anhaenger, Blinker rechts defekt=>прицеп, правый указатель поворота: неисправен
Kommunikation Anhaengermodul unterbrochen=>связь с модулем прицепа: обрыв
Verbindung zum AHM ist gestoert=>связь с модулем прицепа (AHM): сбой
IB2 Vorfeldleuchte Kurzschluss=>фонарь подсветки зоны входа IB2: короткое замыкание
IB2 Vorfeldleuchte Unterbrechung=>фонарь подсветки зоны входа IB2: обрыв
Vorfeldleuchte Kurzschluss gegen Masse oder Unterbrechung oder Kurzschluss gegen U-Batt=>фонарь подсветки зоны входа: короткое замыкание на массу, обрыв или короткое замыкание на плюс бортсети

# --- наружный свет: позиции ---------------------------------------------------
Abblendlicht links defekt=>левый ближний свет: неисправен
Abblendlicht rechts defekt=>правый ближний свет: неисправен
Fernlicht links defekt=>левый дальний свет: неисправен
Fernlicht rechts defekt=>правый дальний свет: неисправен
Fernlicht  (E85 > 01/06: Positionslicht vorn) links defekt=>левый дальний свет (E85 с 01/2006: передний стояночный огонь): неисправен
Fernlicht  (E85 > 01/06: Positionslicht vorn) rechts defekt=>правый дальний свет (E85 с 01/2006: передний стояночный огонь): неисправен
Positionslicht links vorn defekt=>передний левый стояночный огонь: неисправен
Positionslicht rechts vorn defekt=>передний правый стояночный огонь: неисправен
Standlicht vorne links defekt=>передний левый габаритный огонь: неисправен
Standlicht vorne rechts defekt=>передний правый габаритный огонь: неисправен
Blinker vorne links defekt=>передний левый указатель поворота: неисправен
Blinker vorne rechts defekt=>передний правый указатель поворота: неисправен
Blinker hinten links defekt=>задний левый указатель поворота: неисправен
Blinker hinten rechts defekt=>задний правый указатель поворота: неисправен
Blinker links vorn defekt=>передний левый указатель поворота: неисправен
Blinker rechts vorn defekt=>передний правый указатель поворота: неисправен
Blinker links hinten defekt=>задний левый указатель поворота: неисправен
Blinker rechts hinten defekt=>задний правый указатель поворота: неисправен
Zusatzblinker links defekt=>левый дополнительный указатель поворота: неисправен
Zusatzblinker rechts defekt=>правый дополнительный указатель поворота: неисправен
Bremslicht links defekt=>левый стоп-сигнал: неисправен
Bremslicht rechts defekt=>правый стоп-сигнал: неисправен
Bremslicht Mitte defekt=>центральный стоп-сигнал: неисправен
Bremslicht (E46/5 > 09/01: Schlusslicht) links defekt=>левый стоп-сигнал (E46/5 с 09/2001: задний габаритный огонь): неисправен
Bremslicht (E46/5 > 09/01: Schlusslicht) rechts defekt=>правый стоп-сигнал (E46/5 с 09/2001: задний габаритный огонь): неисправен
Schlusslicht (E46/5 > 09/01: Bremslicht) links defekt=>левый задний габаритный огонь (E46/5 с 09/2001: стоп-сигнал): неисправен
Schlusslicht (E46/5 > 09/01: Bremslicht) rechts defekt=>правый задний габаритный огонь (E46/5 с 09/2001: стоп-сигнал): неисправен
Schlusslicht 2 (E85: Blinker vorn) rechts defekt=>правый задний габаритный огонь 2 (E85: передний указатель поворота): неисправен
Schlusslicht 3 (E85 > 01/06: zweistufiges Bremslicht) rechts defekt=>правый задний габаритный огонь 3 (E85 с 01/2006: двухступенчатый стоп-сигнал): неисправен
Schlusslicht 3 (E85: Blinker vorn) links defekt=>левый задний габаритный огонь 3 (E85: передний указатель поворота): неисправен
Nebelschlusslicht (E46/4 > 09/01: Schlusslicht 2 links,  E85US > 01/06: zweistufiges Bremslicht links) defekt=>левый задний противотуманный фонарь (E46/4 с 09/2001: задний габаритный огонь 2; E85 US с 01/2006: двухступенчатый стоп-сигнал): неисправен
Nebelschlusslicht links defekt=>левый задний противотуманный фонарь: неисправен
Nebelschlusslicht rechts defekt=>правый задний противотуманный фонарь: неисправен
Nebelscheinwerfer links defekt=>левая противотуманная фара: неисправна
Nebelscheinwerfer rechts defekt=>правая противотуманная фара: неисправна
Kennzeichenlicht defekt=>подсветка номерного знака: неисправна
Rueckfahrscheinwerfer links defekt=>левый фонарь заднего хода: неисправен
Rueckfahrscheinwerfer rechts defekt=>правый фонарь заднего хода: неисправен
Ruecklicht links defekt=>левый задний фонарь: неисправен
Ruecklicht rechts defekt=>правый задний фонарь: неисправен
Ruecklicht innen links defekt=>левый внутренний задний фонарь: неисправен
Ruecklicht innen rechts defekt=>правый внутренний задний фонарь: неисправен

# --- сиденья и поясничная опора ----------------------------------------------
FS Kopfstuetze=>подголовник сиденья водителя
FS Laengsverstellung=>продольная регулировка сиденья водителя
FS Lehnenkopf=>верхняя часть спинки сиденья водителя
FS Sitzhoehe=>высота сиденья водителя
FS Sitzlehne=>спинка сиденья водителя
FS Sitzneigung=>наклон сиденья водителя
FS Sitztiefe=>глубина сиденья водителя
BFS Kopfstuetze=>подголовник сиденья пассажира
BFS Laengsverstellung=>продольная регулировка сиденья пассажира
BFS Lehnenkopf=>верхняя часть спинки сиденья пассажира
BFS Sitzhoehe=>высота сиденья пассажира
BFS Sitzlehne=>спинка сиденья пассажира
BFS Sitzneigung=>наклон сиденья пассажира
BFS Sitztiefe=>глубина сиденья пассажира
LS Laengsverstellung=>продольная регулировка поясничной опоры
LS Neigung=>наклон поясничной опоры
Blockierung oben=>блокировка вверху
Blockierung unten=>блокировка внизу
Blockierung vorne=>блокировка впереди
Blockierung hinten=>блокировка сзади
Sitzlehne=>спинка сиденья

# --- отопитель и кондиционер --------------------------------------------------
Belueftungsklappenmotor=>мотор заслонки вентиляции
Belueftungstemperaturfuehler=>датчик температуры вентиляции
Entfrostungsklappenmotor=>мотор заслонки обдува лобового стекла
Fussraumklappenmotor=>мотор заслонки пространства для ног
Fondraumklappenmotor=>мотор заслонки заднего отсека
Frischluft/Umluftklappenmotor=>мотор заслонки приточного воздуха и рециркуляции
Frischluftklappenmotor=>мотор заслонки приточного воздуха
Umluftklappenmotor=>мотор заслонки рециркуляции
Schichtungsklappenmotor=>мотор заслонки разделения потоков
Temperatur-Mischklappenmotor=>мотор заслонки смешивания температуры
Mischklappenmotor=>мотор заслонки смешивания
Luftverteilungsklappenmotor oder Potentiometer=>мотор заслонки распределения воздуха или потенциометр
Luftverteilungsklappenmotor=>мотор заслонки распределения воздуха
Staudruckklappenmotor=>мотор заслонки динамического наддува
Geblaesepotentiometer=>потенциометр вентилятора
Geblaesesteuerspannung=>управляющее напряжение вентилятора
Innenfuehlergeblaese=>вентилятор датчика температуры салона
Innenraumtemperaturfuehler im Bedienteil=>датчик температуры салона в панели управления
Innenraumtemperaturfuehler ( Fussraum )=>датчик температуры салона (пространство для ног)
Innenraumtemperaturfuehler=>датчик температуры салона
Innentemperatursensor=>датчик температуры салона
Waermetauscherfuehler=>датчик теплообменника
Waermetauschersolltemperatur=>заданная температура теплообменника
Verdampferfuehler=>датчик испарителя
Verdampfertemperatursensor=>датчик температуры испарителя
Mischlufttemperatursensor=>датчик температуры смешанного воздуха
Mischluftsensor=>датчик смешанного воздуха
Solarsensor=>датчик солнечного освещения
Phototransistor im Bedienteil=>фототранзистор в панели управления
Sollwertsteller=>задатчик
Fondraumpotentiometer=>потенциометр заднего отсека
Fondraumschalter=>выключатель заднего отсека
Fondgeblaese=>вентилятор заднего отсека
Versorgungsspannung Fondraumpotentiometer=>напряжение питания потенциометра заднего отсека
Kompressorkupplung=>муфта компрессора
Magnetkupplung Klimakompressor=>электромагнитная муфта компрессора кондиционера
Klima Kompressor antwortet nicht zum BC1=>компрессор кондиционера не отвечает BC1
Drucksensor, AUC Versorgung=>датчик давления, питание AUC
Versorgung Drucksensor AUC=>питание датчика давления AUC
Drucksensor=>датчик давления
AUC Sensor=>датчик AUC
AUC Heizung=>обогрев датчика AUC
Beschlagsensor=>датчик запотевания
Eichschalter IHKR=>калибровочный выключатель IHKR
Eichschalter=>калибровочный выключатель
Luftverteilungsmotor Fehler=>мотор распределения воздуха: неисправность
Luftverteilung Motor=>мотор распределения воздуха
Luftverteilung Potentiometer=>потенциометр распределения воздуха
Luftverteilung Schalter=>выключатель распределения воздуха
Potentiometer Luftverteilung IHKR=>потенциометр распределения воздуха IHKR
Potentiometer Luftverteilung=>потенциометр распределения воздуха
Potentiometer Geblaese=>потенциометр вентилятора
Potentiometer Temperatur=>потенциометр температуры
Programmwahl Schalter Potentiometer=>потенциометр выключателя выбора программы
Schichtungspotentiometer vorne=>потенциометр разделения потоков передний
Schichtungspotentiometer hinten=>потенциометр разделения потоков задний
Tongeber vorne ein=>зуммер передний: включён
Tongeber vorne aus=>зуммер передний: выключен
Tongeber vorne=>зуммер передний
Tongeber hinten ein=>зуммер задний: включён
Tongeber hinten aus=>зуммер задний: выключен
Tongeber hinten=>зуммер задний
Funktionsanzeige ein=>индикатор работы: включён
Funktionsanzeige aus=>индикатор работы: выключен
Taste mit LED=>кнопка со светодиодом
Umluft Taste mit LED=>кнопка рециркуляции со светодиодом
Heckscheibenheizung Taste mit LED=>кнопка обогрева заднего стекла со светодиодом
LED Heckscheibenheizung IHKR=>светодиод обогрева заднего стекла IHKR
LED Heckscheibenheizung=>светодиод обогрева заднего стекла
LED Klima IHKR=>светодиод кондиционера IHKR
LED Klima=>светодиод кондиционера
LED Umluft IHKR=>светодиод рециркуляции IHKR
LED Umluft=>светодиод рециркуляции
Zentralantrieb IHKR=>центральный привод IHKR
Zentralantrieb=>центральный привод
Falscher Klimakasten verbaut=>установлен неподходящий корпус отопителя
Falsches Klimageraet IHKR=>установлен неподходящий блок IHKR
Klimakasten=>корпус отопителя
Klimageraet=>блок отопителя
Heizluft aus=>отключение отопительного воздуха
Standlueftung ein/aus=>вентиляция на стоянке: включение и выключение
Standheizung ein/aus=>автономный отопитель: включение и выключение
Standheizung Sperrventil, Latentwaermespeicher Umschaltventil=>автономный отопитель, запорный клапан или переключающий клапан теплоаккумулятора
Standheizung Sperrventil=>автономный отопитель: запорный клапан
Standheizung Stoerung=>автономный отопитель: сбой
Standheizung Unterspannung=>автономный отопитель: пониженное напряжение
Standheizung Weckleitung, Latentwaermespeicher Geblaeserelais=>автономный отопитель, сигнал пробуждения или реле вентилятора теплоаккумулятора
Standheizung Weckleitung=>автономный отопитель: сигнал пробуждения
Latentwaermespeicher Umschaltventil=>переключающий клапан теплоаккумулятора
Latentwaermespeicher Temperaturfuehler=>датчик температуры теплоаккумулятора
Latentwaermespeicher Absperrventil=>запорный клапан теплоаккумулятора
Solarsensor oder Latentwaermespeicher Temperaturfuehler=>датчик солнечного освещения или датчик температуры теплоаккумулятора
Relais 1 Heckscheibenheizung=>реле 1 обогрева заднего стекла
Relais 2 Heckscheibenheizung=>реле 2 обогрева заднего стекла
Relais Heckscheibenheizung=>реле обогрева заднего стекла
Relais Frontscheibenheizung=>реле обогрева лобового стекла
Relais Spritzduesenheizung=>реле обогрева форсунок омывателя
Relais Zusatzluefter=>реле дополнительного вентилятора
Relais Geblaese max=>реле максимальной скорости вентилятора
Relais Zusatzluefter=>реле дополнительного вентилятора
Wasserventil=>водяной клапан
Zusatzwasserpumpe=>дополнительный водяной насос
Zusatzluefter=>дополнительный вентилятор
Heckscheibenheizung=>обогрев заднего стекла
Frontscheibenheizung=>обогрев лобового стекла
AUC Sensor=>датчик AUC
Zuheizer, Relais Frontscheibenheizung=>дополнительный отопитель, реле обогрева лобового стекла
Zuheizer Relais=>реле дополнительного отопителя
Zuheizer=>дополнительный отопитель
Kommunikation mit dem Zuheizer=>связь с дополнительным отопителем
Kuehlwasser pruefen=>охлаждающая жидкость: проверить
Kuehlwassertemperatur=>температура охлаждающей жидкости
Solarsensor links=>датчик солнечного освещения левый
Solarsensor rechts=>датчик солнечного освещения правый
Solarsensor Fehler=>датчик солнечного освещения: неисправность
Umluft Motor FRISCH Kurzschluss=>мотор заслонки приточного воздуха: короткое замыкание
Umluft Motor UMLUFT Kurzschluss=>мотор заслонки рециркуляции: короткое замыкание
Motor Belueftungsklappe=>мотор заслонки вентиляции
Motor Defrostklappe=>мотор заслонки обдува лобового стекла
Motor Frischluft/Umluftklappe=>мотор заслонки приточного воздуха и рециркуляции
Motor Fussraumklappe=>мотор заслонки пространства для ног
Motor Luftverteilung Kulissenscheibe=>мотор распределения воздуха, диск кулисы
Motor Luftverteilungsklappe=>мотор заслонки распределения воздуха
Motor Temperaturmischklappe=>мотор заслонки смешивания температуры
Mischklappe Fehler=>заслонка смешивания: неисправность
Mischklappenmotor Fehler=>мотор заслонки смешивания: неисправность
Verteilung Fehler=>распределение воздуха: неисправность
Absauggeraet Fehler=>устройство откачки воздуха: неисправность
Ausblas-Solltemperatur=>заданная температура на выходе
Innentemperatur Sollwert=>заданная температура салона
Geblaese (+) Fehler=>вентилятор, плюсовой вывод: неисправность
Geblaese (-) Fehler=>вентилятор, минусовой вывод: неисправность
Gebläseendstufe oder Gebläsemotor=>выходной каскад вентилятора или мотор вентилятора
Reglergroesse Y 100=>величина регулирования Y 100
Reglergroesse Y 300=>величина регулирования Y 300
Stellgroesse Y=>величина регулирования Y
Relais 1 HHS Monitor=>монитор реле 1 обогрева заднего стекла
Relais 2 HHS Monitor=>монитор реле 2 обогрева заднего стекла
Wasserventil Monitor=>монитор водяного клапана
Zusatzwasserpumpe Monitor=>монитор дополнительного водяного насоса
Info falsche Checksumme=>сведения: неверная контрольная сумма
Klemme 15 fehlt=>клемма 15: отсутствует
Klemme 30, A oder B fehlt=>клемма 30, A или B: отсутствует
Kl. 30 A fehlerhaft=>клемма 30 A: неисправна
Kl. 30 B fehlerhaft=>клемма 30 B: неисправна
eine Klemme 30 fehlt=>отсутствует одна из клемм 30
Klemme 58g=>клемма 58g
Klemme 58 g=>клемма 58g
Klemme R fehlt=>клемма R: отсутствует
Klemme 15=>клемма 15
Klemme 30=>клемма 30
DME-KO=>DME-KO (сигнал отключения компрессора)
DME-AC=>DME-AC (сигнал разрешения кондиционера)
Nockenschalter=>кулачковый выключатель
Microschalter Kulissenscheibe=>микровыключатель диска кулисы
Kulissenscheibe=>диск кулисы
Motorhaube offen=>капот открыт
Panzertuer offen=>бронированная дверь открыта
Rueckwaertsgang eingelegt=>включена передача заднего хода
Motor laeuft=>двигатель работает
Fehler aktiv=>неисправность активна
Fehler inaktiv=>неисправность неактивна
Fehler momentan vorhanden=>неисправность присутствует в данный момент
Fehler momentan nicht vorhanden=>неисправность в данный момент отсутствует
sporadischer Fehler=>плавающая неисправность
statischer Fehler=>постоянная неисправность
unbekannte Fehlerart=>неизвестный тип неисправности
unbekannter Fehlerort=>неизвестное место неисправности
Unbekannter Fehler=>неизвестная неисправность
--=>нет данных
'@

# Короткие служебные слова: применяются последними (после составных терминов).
$LexiconText += @'

links=>левый
rechts=>правый
vorne=>передний
hinten=>задний
oder=>или
im=>в
Taste=>кнопка
Sensor=>датчик
Schalter=>выключатель
Potentiometer=>потенциометр
Relais=>реле
Mikrocomputer=>микроконтроллер
Kontrollsignal=>контрольный сигнал
Aussentemperatur=>наружная температура
Fahrzeuggeschwindigkeit=>скорость автомобиля
Motordrehzahl=>частота вращения двигателя
Bremsbelaege=>тормозные колодки
Einspritzanlage=>система впрыска
Niveauregulierung=>регулировка уровня кузова
Funkschluessel-Batterie=>батарея радиоключа
Kofferraumbeleuchtung=>подсветка багажника
Hinterleuchtung=>подсветка
LCD Hinterleuchtung=>подсветка ЖК-дисплея
Ausschwingfehler=>ошибка затухания
Weggeber=>датчик перемещения
Uebertemperatur=>перегрев
Unterspannung=>пониженное напряжение
Selbsttest=>самодиагностика
Reserve Block=>резервный блок
Reserve-Motor=>резервный мотор
Gebläsemotor=>мотор вентилятора
Versorgungsspannung=>напряжение питания
Fussraumtemperaturfuehler=>датчик температуры пространства для ног
PowerMOS-Statusleitung=>статусная линия PowerMOS

Abblendlichtschalter- Eingaenge widerspruechlich=>входы выключателя ближнего света противоречивы
AC LED: Klimaanlage LED Kurzschluss gegen Masse=>светодиод кондиционера: короткое замыкание на массу (AC LED)
AC LED: Klimaanlage LED Unterbrechung oder Kurzschluss gegen U-Batt=>светодиод кондиционера: обрыв или короткое замыкание на плюс бортсети (AC LED)
Ausschwingfehler (Wandler schwingt zu lange nach)=>ошибка затухания: датчик долго колеблется после возбуждения
Bremsfluessigkeit pruefen=>тормозная жидкость: проверить
Checksummenfehler Controller-Flash=>ошибка контрольной суммы прошивки контроллера
Checksummenfehler im externen EEPROM (BMW)=>ошибка контрольной суммы внешнего EEPROM (BMW)
Checksummenfehler im externen EEPROM (Lear)=>ошибка контрольной суммы внешнего EEPROM (Lear)
Checksummenfehler im externen EEPROM (UTL)=>ошибка контрольной суммы внешнего EEPROM (UTL)
Checksummenfehler im internen EEPROM (UTL)=>ошибка контрольной суммы внутреннего EEPROM (UTL)
Checksummenfehler im internen EEPROM=>ошибка контрольной суммы внутреннего EEPROM
DSP konnte nicht initialisiert werden=>DSP не удалось инициализировать
ein Scheinwerfer nicht aktiviert wegen Blendgefahr durch Kurvenlicht=>одна из фар не включена из-за риска ослепления адаптивным светом
Fehler ALC Steuergerät=>неисправность блока управления ALC
Fehler DSP Funktion links=>неисправность функции DSP слева
Fehler DSP Funktion rechts=>неисправность функции DSP справа
Fehler DSP_1=>неисправность DSP_1
Fehler DSP_2=>неисправность DSP_2
Feuerloeschanlage pruefen=>система пожаротушения: проверить
GEBL RA: Gebläsemotor Relais Kurzschluss gegen U-Batt=>реле мотора вентилятора: короткое замыкание на плюс бортсети (GEBL RA)
GEBL RA: Gebläsemotor Relais Unterbrechung oder Kurzschluss gegen Masse=>реле мотора вентилятора: обрыв или короткое замыкание на массу (GEBL RA)
Getriebe ueberhitzt=>коробка передач перегрета
Getriebenotprogramm=>коробка передач: аварийный режим
Heckscheibe: Aggregat oder Leitung RERHS Kurzschluss gegen U-Batt=>обогрев заднего стекла (агрегат или провод RERHS): короткое замыкание на плюс бортсети
HFS LED: Frontscheibenheizung LED Kurzschluss gegen Masse=>светодиод обогрева лобового стекла: короткое замыкание на массу (HFS LED)
HFS LED: Frontscheibenheizung LED Unterbrechung oder Kurzschluss gegen U-Batt=>светодиод обогрева лобового стекла: обрыв или короткое замыкание на плюс бортсети (HFS LED)
HFS RA: Frontscheibenheizung Relais Kurzschluss gegen U-Batt=>реле обогрева лобового стекла: короткое замыкание на плюс бортсети (HFS RA)
HFS RA: Frontscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse=>реле обогрева лобового стекла: обрыв или короткое замыкание на массу (HFS RA)
HHS LED: Heckscheibenheizung LED Kurzschluss gegen U-Batt=>светодиод обогрева заднего стекла: короткое замыкание на плюс бортсети (HHS LED)
HHS LED: Heckscheibenheizung LED Unterbrechung oder Kurzschluss gegen Masse=>светодиод обогрева заднего стекла: обрыв или короткое замыкание на массу (HHS LED)
HHS RA: Heckscheibenheizung Relais Kurzschluss gegen U-Batt=>реле обогрева заднего стекла: короткое замыкание на плюс бортсети (HHS RA)
HHS RA: Heckscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse=>реле обогрева заднего стекла: обрыв или короткое замыкание на массу (HHS RA)
I-BUS-Kollision=>коллизия на шине I-Bus
Info Geblaesesteuerspannung Ueberlast=>сведения: перегрузка управляющего напряжения вентилятора
Info Verdampferfühler=>сведения: датчик испарителя
Initialisierungsfehler AK-Receiver=>ошибка инициализации приёмника AK
Katalysator zu heiss=>катализатор перегрет
kein I-BUS Echo am DSP=>нет эха I-Bus на DSP
kein polling des DSP=>нет опроса DSP
KRB: Kofferraumbeleuchtung Kurzschluss=>подсветка багажника: короткое замыкание (KRB)
KRB: Kofferraumbeleuchtung Unterbrechung=>подсветка багажника: обрыв (KRB)
Linke Spritzdüsenheizung Kurzschluss gegen Masse=>обогрев форсунок омывателя слева: короткое замыкание на массу
Linke Spritzdüsenheizung Leitungsunterbrechung=>обогрев форсунок омывателя слева: обрыв цепи
Rechte Spritzdüsenheizung Kurzschluss gegen Masse=>обогрев форсунок омывателя справа: короткое замыкание на массу
Rechte Spritzdüsenheizung Leitungsunterbrechung=>обогрев форсунок омывателя справа: обрыв цепи
LL / RL unplausible Kodierung=>кодировка LL/RL недостоверна
Luftanlage pruefen=>система подачи воздуха: проверить
MFL12V: Versorgungsspannung MFL Kurzschluss gegen Masse=>напряжение питания MFL: короткое замыкание на массу (MFL12V)
MFL12V: Versorgungsspannung MFL Unterbrechung oder Kurzschluss gegen U-Batt=>напряжение питания MFL: обрыв или короткое замыкание на плюс бортсети (MFL12V)
Motornotprogramm=>двигатель: аварийный режим
Oeldruck Motor=>давление масла двигателя
Oelstand Motor, TOG=>уровень масла двигателя (TOG)
PM Schalterblock=>блок выключателей PM
PM SHD defekt (Relais)=>люк PM (SHD): реле неисправно
PowerMOS-Statusleitung 1 staendig aktiv=>статусная линия PowerMOS 1: постоянно активна
PowerMOS-Statusleitung 2 staendig aktiv=>статусная линия PowerMOS 2: постоянно активна
PowerMOS-Statusleitung 3 staendig aktiv=>статусная линия PowerMOS 3: постоянно активна
redundante Eingaenge melden Widerspruch=>дублирующие входы противоречат друг другу
Reifen defekt=>шина неисправна
SBE-MRS-Fehler=>SBE/MRS: неисправность
Schirm: Kurzschluss gegen Masse=>экран: короткое замыкание на массу
SHD-Motor blockiert oder PM SHD defekt=>мотор люка заблокирован или блок PM SHD неисправен
SHD-Schalter oder Zuleitungen NIO=>выключатель люка или его проводка не в порядке (NIO)
Spannung Wandler allgemein=>напряжение питания датчиков парковки: общее
Spulen Schrittmotoren defekt=>обмотки шаговых двигателей неисправны
Temperatur-Mischklappenmotor oder Potentiometer links=>мотор заслонки смешивания температуры или её потенциометр слева
Temperatur-Mischklappenmotor oder Potentiometer rechts=>мотор заслонки смешивания температуры или её потенциометр справа
thermischer Oelsensor defekt=>термический датчик масла неисправен
Uebertemperatur 1 - Subwooferabschaltung=>перегрев 1: сабвуфер отключён
Uebertemperatur 2 - Notabschaltung=>перегрев 2: аварийное отключение
Uebertemperatur InRoom1 - Subwooferabschaltung=>перегрев InRoom1: сабвуфер отключён
Uebertemperatur InRoom2 - Endstufenabschaltung=>перегрев InRoom2: выходной каскад отключён
Uebertemperatur Schaltnetzteil - Subwooferabschaltung=>перегрев импульсного блока питания: сабвуфер отключён
Uebertemperatur SW-Kanal abgeschaltet=>перегрев: канал сабвуфера отключён
UML LED: Umluft LED Kurzschluss gegen Masse=>светодиод рециркуляции: короткое замыкание на массу (UML LED)
UML LED: Umluft LED Unterbrechung oder Kurzschluss gegen U-Batt=>светодиод рециркуляции: обрыв или короткое замыкание на плюс бортсети (UML LED)
unbekannten Diagnosebefehl erhalten=>получена неизвестная диагностическая команда
Unterbrechung Ansteuerung SIR, DRM 2=>управление SIR, DRM 2: обрыв
Unterbrechung Ansteuerung SRA, DRM 2=>управление SRA, DRM 2: обрыв
Unterspannung Klemme 30 bei Selbsttest erkannt=>понижение напряжения на клемме 30 при самодиагностике
Unterspannung Radio ein bei Selbsttest erkannt=>понижение напряжения при включении магнитолы во время самодиагностики
Versorgungsspannung RMP=>напряжение питания RMP
Versorgungsspannung Sensor=>напряжение питания датчика
Wandler vorne links=>датчик парковки передний левый
Wandler vorne rechts=>датчик парковки передний правый
Wandler vorne Mitte links=>датчик парковки передний центральный левый
Wandler vorne Mitte rechts=>датчик парковки передний центральный правый
Wandler hinten links=>датчик парковки задний левый
Wandler hinten rechts=>датчик парковки задний правый
Wandler hinten Mitte links=>датчик парковки задний центральный левый
Wandler hinten Mitte rechts=>датчик парковки задний центральный правый
Wandlerleitung: Kurzschluss gegen Masse=>линия датчика парковки: короткое замыкание на массу
Waermetauschersolltemperatur links=>заданная температура теплообменника, левая
Waermetauschersolltemperatur rechts=>заданная температура теплообменника, правая
Stellgroesse Y links=>величина регулирования Y, левая
Stellgroesse Y rechts=>величина регулирования Y, правая
Zentralverriegelung: Schlosskontakt Fahrertuer=>контакт замка двери водителя
Zentralverriegelung: Schlosskontakt Beifahrertuer=>контакт замка двери пассажира
WWA-LED: Kurzschluss=>светодиод омывателя стекла: короткое замыкание (WWA-LED)
WWA-LED: Unterbrechung=>светодиод омывателя стекла: обрыв (WWA-LED)
Kurzschluss VA=>короткое замыкание в цепи VA
WI H: Relais Wischer hinten Kurzschluss gegen U-Batt=>реле заднего стеклоочистителя: короткое замыкание на плюс бортсети (WI H)
WI H: Relais Wischer hinten Unterbrechung oder Kurzschluss gegen Masse=>реле заднего стеклоочистителя: обрыв или короткое замыкание на массу (WI H)
'@

# ---------------------------------------------------------------------------
# 4. Сборка словаря и перевод
# ---------------------------------------------------------------------------

function Get-LexKey([string]$s) {
    return ([regex]::Replace($s, '\s+', ' ')).Trim().ToLowerInvariant()
}

$LexMap = [ordered]@{}
foreach ($rawLine in ($LexiconText -split "`r?`n")) {
    $line = $rawLine.Trim()
    if ($line -eq '' -or $line.StartsWith('#')) { continue }
    $sep = $line.IndexOf('=>')
    if ($sep -lt 1) { throw "Битая строка глоссария: $line" }
    $key = Get-LexKey $line.Substring(0, $sep)
    $val = $line.Substring($sep + 2).Trim()
    if ($key -eq '') { throw "Пустой ключ в строке: $line" }
    if ($val -eq '') { throw "Пустой перевод в строке: $line" }
    $LexMap[$key] = $val
}
# Длинные ключи применяются первыми, чтобы "Belueftungsklappenmotor" не рвался.
$LexExact = $LexMap
$LexEntries = @($LexMap.GetEnumerator() | ForEach-Object {
        [pscustomobject]@{ Key = $_.Key; Val = $_.Value; Len = $_.Key.Length }
    } | Sort-Object -Property Len -Descending)
foreach ($entry in $LexEntries) {
    $pattern = '(?<![A-Za-zÄÖÜäöüß])' + [regex]::Escape($entry.Key) + '(?![A-Za-zÄÖÜäöüß])'
    $entry | Add-Member -NotePropertyName Rx -NotePropertyValue ([regex]::new($pattern, 'IgnoreCase'))
}

# Слова, которые допустимо оставить латиницей: заводские обозначения сигналов,
# блоков и клемм. Проверка ниже ругается только на слова со строчными буквами,
# то есть на непереведённый немецкий текст.
function Test-LeftoverGerman([string]$s) {
    $allowed = @('x', 'h', 'rd', 'Bus', 'Tacho', 'MuW', 'InRoom', 'Lear', 'PowerMOS')
    $m = [regex]::Matches($s, '[A-Za-zÄÖÜäöüß]{2,}')
    $bad = @()
    foreach ($x in $m) {
        $w = $x.Value
        if ($w -ceq $w.ToUpperInvariant()) { continue }   # аббревиатуры/сигналы капсом
        if ($w -in $allowed) { continue }                 # заводские обозначения
        $bad += $w
    }
    return $bad
}

function Convert-De([string]$de) {
    $s = ([regex]::Replace($de, '\s+', ' ')).Trim()

    # 4.1 Точное совпадение всей строки — самый частый и самый точный случай.
    $k = Get-LexKey $s
    if ($LexExact.Contains($k)) { return (Format-Ru $LexExact[$k]) }

    # 4.2 Структурные правила (переставляют части фразы).
    foreach ($rule in $Rules) {
        $m = [regex]::Match($s, $rule.Rx)
        if ($m.Success) {
            $s = [regex]::Replace($s, $rule.Rx, $rule.Out)
            break
        }
    }

    # 4.3 Термины.
    foreach ($entry in $LexEntries) {
        if ($s.Contains($entry.Key) -or $s.ToLowerInvariant().Contains($entry.Key)) {
            $s = $entry.Rx.Replace($s, $entry.Val)
        }
    }
    return (Format-Ru $s)
}

function Format-Ru([string]$s) {
    $s = [regex]::Replace($s, '\s+', ' ')
    $s = $s -replace '\s+([,.:;])', '$1'
    $s = $s -replace '\(\s+', '('
    $s = $s -replace '\s+\)', ')'
    $s = $s.Trim().TrimEnd(':').Trim()
    if ($s -eq '') { return $s }
    $first = $s.Substring(0, 1)
    if ($first -cmatch '[а-яё]') {
        $s = $first.ToUpperInvariant() + $s.Substring(1)
    }
    return $s
}

# ---------------------------------------------------------------------------
# 5. Перевод всех записей и контроль покрытия
# ---------------------------------------------------------------------------
$leftover = @{}
foreach ($e in $entries) {
    $e | Add-Member -NotePropertyName Ru -NotePropertyValue (Convert-De $e.De)
    foreach ($w in (Test-LeftoverGerman $e.Ru)) {
        if ($leftover.ContainsKey($w)) { $leftover[$w]++ } else { $leftover[$w] = 1 }
    }
}

$untranslated = $entries | Where-Object { $_.Ru -eq $_.De -and $_.De -cmatch '[a-zäöüß]' }
$untranslatedList = @($untranslated)
if ($untranslatedList.Count -gt 0) {
    $untranslatedList | Select-Object -First 20 | ForEach-Object { Write-Host "  не переведено: $($_.De)" }
}
if ($leftover.Count -gt 0) {
    Write-Host "Остались немецкие слова ($($leftover.Count) уникальных):"
    $leftover.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 60 |
        ForEach-Object { Write-Host ("  {0} x{1}" -f $_.Key, $_.Value) }
}

if ($DumpPairs) {
    $entries | ForEach-Object { "$($_.De)  ==>  $($_.Ru)" } |
        Sort-Object -Unique | Set-Content -LiteralPath $DumpPairs -Encoding utf8
    Write-Host "Пары для вычитки: $DumpPairs"
}

if ($leftover.Count -gt 0 -and -not $Quiet) {
    throw "Есть непереведённые фрагменты — дополните глоссарий в scripts/gen-codes.ps1"
}

# ---------------------------------------------------------------------------
# 6. Сборка Rust-модуля
# ---------------------------------------------------------------------------

function Esc-Rust([string]$s) {
    return $s.Replace('\', '\\').Replace('"', '\"')
}

$moduleDescr = @{
    'GM'   = 'Grundmodul — базовый модуль кузова'
    'IHKA' = 'отопитель и кондиционер'
    'LCM'  = 'модуль света'
    'PDC'  = 'парктроник'
    'DSP'  = 'цифровой усилитель'
}
$moduleAddr = @{ 'GM' = 0x00; 'IHKA' = 0x5B; 'LCM' = 0xD0; 'PDC' = 0x60; 'DSP' = 0x6A }

$modulesBlock = ($moduleAddr.GetEnumerator() | Sort-Object Value | ForEach-Object {
    "    Module {{ name: `"{0}`", addr: 0x{1:X2}, title: `"{2}`" }}," -f $_.Key, $_.Value, $moduleDescr[$_.Key]
}) -join "`n"

$rows = [System.Text.StringBuilder]::new()
$groupKey = ''
foreach ($e in $entries) {
    $gk = "$($e.Module)|$($e.Table)"
    if ($gk -ne $groupKey) {
        $groupKey = $gk
        [void]$rows.AppendLine("    // $($e.Module) / $($e.Variant) — $($e.Title), массив ``$($e.Table)``")
    }
    $line = '    Dtc {{ code: "{0}", module: "{1}", addr: 0x{2:X2}, variant: "{3}", dec: {4}, hex: "{5}", table: "{6}", de: "{7}", ru: "{8}" }},' -f `
        "$($e.Module)/$($e.Variant)/$($e.Hex)", $e.Module, $e.Addr, $e.Variant, $e.Dec, $e.Hex, $e.Table, (Esc-Rust $e.De), (Esc-Rust $e.Ru)
    [void]$rows.AppendLine($line)
}

$template = @'
//! База кодов ошибок ЭБУ BMW E39 из приложения I-BUS App 2.2.1.4.
//!
//! # Откуда данные
//!
//! Это выгрузка всех 38 таблиц `i[]` из классов `com.e39.ak.e39ibus.app.r1.b`
//! (`b.java`, `c.java`, `d.java`, `e.java`, `a.java`), которые приложение
//! использует, чтобы превратить байты диагностического кадра `0xA0` (место
//! неисправности и её тип) в понятный владельцу текст. Разбор подсистемы и
//! исходные дампы — в `docs/diagnostics-codes.md`.
//!
//! Файл сгенерирован скриптом `scripts/gen-codes.ps1`; править его вручную
//! не нужно — меняйте глоссарий в генераторе и пересобирайте.
//!
//! # Какие блоки покрыты
//!
//! | Блок | Адрес | Назначение | Варианты ЭБУ |
//! |------|-------|-----------|--------------|
//! | `GM`   | 0x00 | базовый модуль кузова | BC1RD, BC1, ZKE3 GM1/GM5, ZKE3 GM4/GM6, ZKE5 |
//! | `IHKA` | 0x5B | отопитель и кондиционер | IHKA 38/39/46/85, IHKR 38/39/46, IHKS 52, IHKAR 50 |
//! | `LCM`  | 0xD0 | модуль света | LCM, LSZ, LME38 |
//! | `PDC`  | 0x60 | парктроник | PDCE38, PDCACT |
//! | `DSP`  | 0x6A | цифровой усилитель | TOP DSP, DSP2 |
//!
//! Всего @@COUNT@@ записей в @@TABLES@@ таблицах.
//!
//! # Как искать
//!
//! ```
//! # use ibus_core::codes::{lookup, search, count};
//! let d = lookup("GM/BC1RD/0x21").unwrap();   // точный ключ: блок/вариант/код
//! let d = lookup("PDC/0x01").unwrap();        // блок и код, вариант — первый подходящий
//! let d = lookup("0x21").unwrap();            // только код: первая запись в порядке таблицы
//! assert!(lookup("P0123").is_none());         // OBD-II-кодов в этой базе нет
//! let hits = search("замыкание");             // поиск по переводу
//! let hits = search("Kurzschluss");           // поиск по немецкому оригиналу
//! assert!(count() > 1000);
//! ```
//!
//! # Ограничения
//!
//! * Один и тот же числовой код в разных блоках означает разное: `0x21` в `GM`
//!   BC1RD — сбой ПЗУ процессора, в `IHKA` IHKA38 — датчик температуры
//!   вентиляции. Поэтому ключ [`Dtc::code`] включает блок и вариант ЭБУ, а
//!   [`lookup`] по «голому» числу возвращает первую подходящую запись
//!   (порядок — как в дампе). Для однозначного выбора используйте
//!   `lookup("IHKA/IHKA38/0x21")` или [`search`].
//! * Код в приложении — один байт (0..=255). Коды OBD-II вида `P0123` в этой
//!   базе не хранятся: `lookup("P0123")` вернёт `None`, это не ошибка базы.
//! * Часть строк дампа — не неисправности: «frei 0x18» (код не занят),
//!   «плавающая/постоянная неисправность», «неизвестное место неисправности».
//!   Они сохранены как есть, потому что приложение показывает их дословно.
//! * Таблицы `ART`, `ART-PDCE38`, `ART-PDCACT` — это типы неисправностей
//!   (`Fehlerart`: КЗ на массу, обрыв, недостоверный диапазон), а не места
//!   неисправностей; видно по [`Dtc::variant`].
//! * Поля `en` здесь нет намеренно: в приложении тексты только немецкие, в
//!   дампе нет ни одной английской строки, а выдумывать её — значит потерять
//!   сверяемость с APK. Роль второго языка играет [`Dtc::ru`].
//! * Немецкий текст [`Dtc::de`] — оригинальная строка приложения (только
//!   повторные пробелы схлопнуты). Русский [`Dtc::ru`] — перевод генератора
//!   в стиле ведомости неисправностей BMW, а не официальный текст BMW ISTA.
//! * В дампе есть два перекрытия: код `0x27` встречается дважды в `IHKA39`
//!   (`Standlueftung ein/aus` и `Standheizung ein/aus`) и дважды в
//!   `IHKA39-5`. Приложение на такой код показывает один из текстов, поэтому
//!   обе строки сохранены как факт дампа, а [`lookup`] возвращает первую.
//! * База покрывает только те блоки, для которых приложение содержит таблицы
//!   текстов. DME/DDE (двигатель), EGS (АКПП), ABS/ASC, SRS и прочие блоки
//!   сюда не входят — их коды приложение показывает как неизвестные.

/// Один код неисправности из таблицы ЭБУ.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Dtc {
    /// Канонический ключ `БЛОК/ВАРИАНТ/0xК ode`, например `"GM/BC1RD/0x21"`.
    pub code: &'static str,
    /// Блок управления, к которому относится код.
    pub module: &'static str,
    /// Адрес блока на шине I-Bus.
    pub addr: u8,
    /// Вариант ЭБУ, для которого приложение показывает именно этот текст.
    pub variant: &'static str,
    /// Значение кода в десятичном виде (0..=255).
    pub dec: u8,
    /// Значение кода в шестнадцатеричном виде, как в дампе: `"0x21"`.
    pub hex: &'static str,
    /// Имя массива в APK, откуда взята строка (для сверки с дампом).
    pub table: &'static str,
    /// Немецкий текст из приложения (оригинал).
    pub de: &'static str,
    /// Русский перевод в стиле ведомости неисправностей BMW.
    pub ru: &'static str,
}

/// Блок управления, коды которого есть в базе.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Module {
    /// Короткое имя блока, как в [`Dtc::module`].
    pub name: &'static str,
    /// Адрес на шине I-Bus.
    pub addr: u8,
    /// Назначение блока.
    pub title: &'static str,
}

/// Блоки, коды которых есть в [`CODES`], в порядке адресов.
pub static MODULES: &[Module] = &[
@@MODULES@@
];

/// Полная таблица кодов: @@COUNT@@ записей, порядок — как в дампе приложения.
pub static CODES: &[Dtc] = &[
@@CODES@@];

/// Приводит код к виду для сравнения: убирает пробелы, поднимает регистр.
fn normalize_key(s: &str) -> String {
    s.chars()
        .filter(|c| !c.is_whitespace())
        .flat_map(|c| c.to_uppercase())
        .collect()
}

/// Разбирает один токен кода в возможные числовые значения.
///
/// Понимает `0x21`, `21h`, `33` (десятичное) и коды OBD-II `P0123`/`U0123`
/// (у них значение записано шестнадцатеричными цифрами). Если запись
/// неоднозначна (`33` — это и 33, и 0x33), возвращаются оба прочтения:
/// сначала десятичное.
fn values_of(token: &str) -> Vec<u16> {
    let mut out = Vec::new();
    let trimmed = token.trim().trim_matches(|c: char| !c.is_ascii_alphanumeric());
    if trimmed.is_empty() {
        return out;
    }

    let mut body = trimmed;
    let mut hex_only = false;
    if body.len() > 2 && (body.starts_with("0x") || body.starts_with("0X")) {
        body = &body[2..];
        hex_only = true;
    } else if body.len() > 1 && (body.ends_with('h') || body.ends_with('H')) {
        body = &body[..body.len() - 1];
        hex_only = true;
    }

    // Код OBD-II: буква системы (P/U/B/C) и три-четыре шестнадцатеричных цифры.
    if body.len() > 1 {
        let first = body.as_bytes()[0];
        let is_system = matches!(first, b'P' | b'p' | b'U' | b'u' | b'B' | b'b' | b'C' | b'c');
        if is_system && body[1..].chars().all(|c| c.is_ascii_hexdigit()) {
            body = &body[1..];
            hex_only = true;
        }
    }

    if body.is_empty() || !body.chars().all(|c| c.is_ascii_hexdigit()) {
        return out;
    }

    let decimal = body.parse::<u16>().ok();
    let hex = u16::from_str_radix(body, 16).ok();

    if hex_only {
        out.extend(hex);
    } else {
        out.extend(decimal);
        out.extend(hex);
    }
    out.sort_unstable();
    out.dedup();
    out
}

/// Находит запись по коду.
///
/// Принимает полный ключ (`"GM/BC1RD/0x21"`), ключ с блоком (`"PDC/0x01"`,
/// `"PDC:0x01"`), шестнадцатеричный вид (`"0x21"`, `"21h"`), десятичный
/// (`"33"`) и код OBD-II (`"P0123"`). Регистр и пробелы не важны.
///
/// Для «голого» числа возвращается первая подходящая запись в порядке таблицы:
/// один и тот же байт встречается в нескольких блоках с разным смыслом,
/// поэтому для однозначности указывайте блок и вариант.
///
/// ```
/// # use ibus_core::codes::lookup;
/// assert_eq!(lookup("0x21").map(|d| d.dec), Some(33));
/// assert!(lookup("PDC/0x01").is_some());
/// ```
pub fn lookup(code: &str) -> Option<&'static Dtc> {
    let raw = code.trim();
    if raw.is_empty() {
        return None;
    }

    // 1. Полный ключ: "GM/BC1RD/0x21".
    let key = normalize_key(raw);
    if let Some(found) = CODES.iter().find(|d| normalize_key(d.code) == key) {
        return Some(found);
    }

    // 2. Ключ с блоком ("GM/0x21") или одно значение ("0x21", "33", "P0123").
    let parts: Vec<&str> = raw
        .split(['/', ':'])
        .map(str::trim)
        .filter(|p| !p.is_empty())
        .collect();

    match parts.len() {
        2 => {
            let module = parts[0];
            for value in values_of(parts[1]) {
                if let Some(found) = CODES
                    .iter()
                    .find(|d| d.module.eq_ignore_ascii_case(module) && u16::from(d.dec) == value)
                {
                    return Some(found);
                }
            }
            None
        }
        1 => {
            for value in values_of(parts[0]) {
                if let Some(found) = CODES.iter().find(|d| u16::from(d.dec) == value) {
                    return Some(found);
                }
            }
            None
        }
        _ => None,
    }
}

/// Ищет записи по коду и по тексту (немецкому [`Dtc::de`] и русскому [`Dtc::ru`]).
///
/// Регистр не важен. Пустой запрос возвращает пустой список. Ограничения на
/// размер результата нет: под запрос `"замыкание"` попадёт несколько сотен
/// записей — это ожидаемо для поиска в UI.
///
/// ```
/// # use ibus_core::codes::search;
/// assert!(!search("замыкание").is_empty());
/// assert!(!search("Kurzschluss").is_empty());
/// assert!(search("").is_empty());
/// ```
pub fn search(query: &str) -> Vec<&'static Dtc> {
    let raw = query.trim();
    if raw.is_empty() {
        return Vec::new();
    }

    let needle = raw.to_lowercase();
    let key = normalize_key(raw);
    let values = values_of(raw);

    CODES
        .iter()
        .filter(|d| {
            d.de.to_lowercase().contains(&needle)
                || d.ru.to_lowercase().contains(&needle)
                || normalize_key(d.code).contains(&key)
                || (!values.is_empty() && values.contains(&u16::from(d.dec)))
        })
        .collect()
}

/// Все записи указанного блока, в порядке таблицы.
///
/// ```
/// # use ibus_core::codes::by_module;
/// assert!(!by_module("IHKA").is_empty());
/// assert!(by_module("NOPE").is_empty());
/// ```
pub fn by_module(module: &str) -> Vec<&'static Dtc> {
    let name = module.trim();
    CODES
        .iter()
        .filter(|d| d.module.eq_ignore_ascii_case(name))
        .collect()
}

/// Сколько кодов в базе.
pub fn count() -> usize {
    CODES.len()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn table_has_more_than_thousand_codes() {
        assert_eq!(count(), CODES.len());
        assert!(count() > 1000, "в базе всего {} кодов", count());
    }

    #[test]
    fn every_entry_is_filled() {
        for d in CODES {
            assert!(!d.code.is_empty(), "пустой ключ кода");
            assert!(!d.module.is_empty(), "пустой блок у {}", d.code);
            assert!(!d.variant.is_empty(), "пустой вариант у {}", d.code);
            assert!(!d.table.is_empty(), "пустой массив у {}", d.code);
            assert!(!d.de.is_empty(), "пустой немецкий текст у {}", d.code);
            assert!(!d.ru.is_empty(), "пустой перевод у {}", d.code);
            assert!(d.ru.chars().any(|c| c.is_alphabetic()), "перевод без букв у {}", d.code);
            assert!(d.hex.starts_with("0x"), "кривой hex у {}", d.code);
            assert_eq!(format!("0x{:02X}", d.dec), d.hex, "hex не совпал с dec у {}", d.code);
        }
    }

    #[test]
    fn duplicate_keys_only_where_the_app_dump_has_them() {
        // В дампе приложения два кода 0x27 встречаются дважды (разные тексты на
        // один вариант ЭБУ). Обе строки сохранены как факт; других дублей быть
        // не должно, иначе ключ перестанет быть адресуемым.
        let mut seen: std::collections::HashMap<&str, usize> = std::collections::HashMap::new();
        for d in CODES {
            *seen.entry(d.code).or_insert(0) += 1;
        }
        let mut dups: Vec<&str> = seen
            .into_iter()
            .filter(|(_, n)| *n > 1)
            .map(|(k, _)| k)
            .collect();
        dups.sort_unstable();
        assert_eq!(dups, vec!["IHKA/IHKA39-5/0x27", "IHKA/IHKA39/0x27"]);
    }

    #[test]
    fn lookup_by_full_key_and_case_insensitive() {
        let d = lookup("GM/BC1RD/0x00").expect("код GM/BC1RD/0x00 должен быть в базе");
        assert_eq!(d.dec, 0);
        assert!(d.ru.contains("внутреннее напряжение"), "перевод: {}", d.ru);

        let same = lookup("  gm/bc1rd/0x00 ").expect("поиск без учёта регистра и пробелов");
        assert_eq!(same.code, d.code);
    }

    #[test]
    fn lookup_by_hex_and_decimal_value() {
        let hex = lookup("0x21").expect("0x21");
        assert_eq!(hex.dec, 33);
        let dec = lookup("33").expect("33");
        assert_eq!(dec.dec, 33);
        assert_eq!(lookup("21h").map(|d| d.dec), Some(33));
    }

    #[test]
    fn lookup_scoped_by_module() {
        let d = lookup("PDC/0x01").expect("PDC/0x01");
        assert_eq!(d.module, "PDC");
        assert_eq!(d.dec, 1);
        let same = lookup("pdc:0x01").expect("pdc:0x01");
        assert_eq!(same.code, d.code);
    }

    #[test]
    fn lookup_unknown_code_returns_none() {
        assert!(lookup("P0123").is_none(), "OBD-II кодов в базе нет");
        assert!(lookup("0xFFF").is_none());
        assert!(lookup("").is_none());
        assert!(lookup("ZZZ").is_none());
        assert!(lookup("GM/NOPE/0x01").is_none());
    }

    #[test]
    fn search_by_russian_word() {
        let hits = search("замыкание");
        assert!(hits.len() > 100, "по слову 'замыкание' нашлось {}", hits.len());
        let upper = search("ЗАМЫКАНИЕ");
        assert_eq!(hits.len(), upper.len(), "поиск не зависит от регистра");
    }

    #[test]
    fn search_by_german_text_and_code() {
        assert!(!search("Kurzschluss").is_empty());
        assert!(!search("GM/BC1RD").is_empty());
        let by_number = search("0x21");
        assert!(by_number.iter().all(|d| d.dec == 33 || d.code.contains("0x21") || d.de.to_lowercase().contains("0x21")));
        assert!(search("").is_empty());
        assert!(search("такого текста точно нет").is_empty());
    }

    #[test]
    fn modules_cover_all_codes() {
        for d in CODES {
            assert!(
                MODULES.iter().any(|m| m.name.eq_ignore_ascii_case(d.module)),
                "блок {} отсутствует в MODULES",
                d.module
            );
        }
        assert!(!by_module("IHKA").is_empty());
        assert!(by_module("NOPE").is_empty());
    }
}
'@

$rust = $template.
    Replace('@@MODULES@@', $modulesBlock).
    Replace('@@COUNT@@', [string]$entries.Count).
    Replace('@@TABLES@@', [string](($entries | Select-Object -ExpandProperty Table -Unique).Count)).
    Replace('@@CODES@@', $rows.ToString())

$outDir = Split-Path -Parent $Out
if (-not (Test-Path -LiteralPath $outDir)) {
    throw "Нет каталога для записи: $outDir"
}
Set-Content -LiteralPath $Out -Value $rust -Encoding utf8NoBOM
Write-Host "Записано: $Out ($((Get-Item -LiteralPath $Out).Length) байт)"








