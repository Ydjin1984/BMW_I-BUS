# Приложение: полные таблицы кодов ошибок I-BUS App 2.2.1.4

Полные дампы всех массивов `i[]` (код → текст) из классов `com.e39.ak.e39ibus.app.r1.b`.
Разбор подсистемы целиком — в [diagnostics.md](diagnostics.md).

```mermaid
flowchart LR
    F["Кадр 0xA0 от ЭБУ"] --> P["p1: разбор пар/троек байт"]
    P --> K["FaultsECU (k)<br/>код + счётчик"]
    K --> D{"Модуль?"}
    D -->|GM| T1["b.g(): 5 таблиц<br/>по варианту ЭБУ"]
    D -->|IHKA| T2["c.a(): 16 таблиц<br/>по варианту ЭБУ"]
    D -->|LCM/LSZ| T3["d.a() / d.d() / d.c()"]
    D -->|PDC| T4["e.d()+e.f()<br/>или e.g()+e.c()"]
    D -->|DSP| T5["a.f(): 4 таблицы<br/>по DiagIndex"]
    T1 --> X["Текст неисправности + тип"]
    T2 --> X
    T3 --> X
    T4 --> X
    T5 --> X
```

## Сводка

| Модуль | Файл | Массивов | Записей |
|---|---|---|---|
| GM (Grundmodul, адрес 0x00) | r1/b/b.java | 7 | 570 |
| IHKA / IHKR (климат, адрес 0x5B) | r1/b/c.java | 18 | 693 |
| LCM / LSZ (свет, адрес 0xD0) | r1/b/d.java | 4 | 171 |
| PDC (парктроник, адрес 0x60) | r1/b/e.java | 4 | 65 |
| DSP (цифровой усилитель, адрес 0x6A) | r1/b/a.java | 5 | 46 |
| **Итого** | | **38** | **1545** |

Плюс две матрицы `j[]` (ErrorTypeMatrix) в `r1/b/e.java:10-11` — 13 и 18 ключей, они не содержат текста, а отображают байт «Fehlerart» в индексы таблиц `f5767d`/`f5766c`.

## GM (Grundmodul, адрес 0x00)

Источник: `r1/b/b.java`

### `f5750g` — Fehlerort, вариант BC1RD

Записей: **171** · метод: `b.a(int)` · объявлен в строке 12

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Interner Fehler: interne Spannung |
| 1 | 0x01 | Wischer: Sicherung fuer Pumpe, Innenlicht, Verbraucherabschaltung |
| 2 | 0x02 | Zentralverriegelung: Sicherung |
| 3 | 0x03 | Zentralverriegelung: Crash-Eingang dauernd aktiv/Crash-Sensor ausgelöst |
| 4 | 0x04 | Energiesparmode gesetzt |
| 5 | 0x05 | BC1rd Kodierung im Anlieferzustand |
| 6 | 0x06 | Diebstahlwarnanlage: Sirene Kurzschluss gegen U-Batt |
| 7 | 0x07 | Diebstahlwarnanlage: STDWA Kurzschluss gegen U-Batt |
| 8 | 0x08 | Fensterheber: Sicherung |
| 9 | 0x09 | Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrertuer |
| 10 | 0x0A | Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrertuer |
| 11 | 0x0B | Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrerseite hinten |
| 12 | 0x0C | Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrerseite hinten |
| 13 | 0x0D | Fensterheber: Unterbrechung Einklemmschutzleiste Fahrertuer |
| 14 | 0x0E | Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrertuer |
| 15 | 0x0F | Fensterheber: Unterbrechung Einklemmschutzleiste Fahrerseite hinten |
| 16 | 0x10 | Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrerseite hinten |
| 32 | 0x20 | Interner Fehler: Prozessor Watchdog |
| 33 | 0x21 | Interner Fehler: Prozessor ROM |
| 34 | 0x22 | Interner Fehler: Taktgeber |
| 35 | 0x23 | Interner Fehler: EEPROM schreiben |
| 36 | 0x24 | Zentralverriegelung Relais Verriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 37 | 0x25 | Zentralverriegelung Relais Entriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 38 | 0x26 | Zentralverriegelung Relais Sichern: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 39 | 0x27 | Zentralverriegelung Relais Verriegeln Fahrertuer: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 40 | 0x28 | Zentralverriegelung: Relais zieht nicht an bei Verriegeln |
| 41 | 0x29 | Zentralverriegelung: Relais zieht nicht an bei Entriegeln |
| 42 | 0x2A | Zentralverriegelung: Relais zieht nicht an bei Sichern |
| 43 | 0x2B | Zentralverriegelung: Relais zieht nicht an bei Verriegeln Fahrertuer |
| 44 | 0x2C | Fensterheber: Relais klebt bei Fahrertuer |
| 45 | 0x2D | Fensterheber: Relais klebt bei Beifahrertuer |
| 48 | 0x30 | K-Bus oder Steuergeraet fuer Instrumenten-Kombination (Gateway) |
| 49 | 0x31 | Wischerschalter (Potentiometer): Leitungsunterbrechung oder Kurzschluss gegen U-Batt |
| 50 | 0x32 | Wischerschalter (Potentiometer): Kurzschluss gegen Masse |
| 51 | 0x33 | Wischer vorne: blockiert oder Rueckstellkontakt |
| 52 | 0x34 | Wischer vorne: Relais oder Leitung WI1 Kurzschluss gegen U-Batt fuer Wischer ein |
| 53 | 0x35 | Wischer vorne: Relais oder Leitung WI2 Kurzschluss gegen U-Batt fuer Wischer ein |
| 54 | 0x36 | Wischer vorne: Relais fehlt oder Leitung fuer Wischer ein Kurzschluss gegen Masse oder Leitungsunterbrechung |
| 55 | 0x37 | Wischer vorne: Relais fehlt oder Leitung fuer Wischerstufe 2 Kurzschluss gegen Masse oder Leitungsunterbrechung |
| 56 | 0x38 | Wischer vorne: Pumpe fuer Scheibenwaschen oder Behaelter leer |
| 57 | 0x39 | Scheinwerferpumpe: Relais oder Leitung SRA Kurzschluss gegen U-Batt |
| 58 | 0x3A | Scheinwerferreinigung: Relais oder Leitung fuer Pumpe Kurzschluss gegen Masse oder Leitungsunterbrechung |
| 59 | 0x3B | Innenlicht: Kurzschluss |
| 60 | 0x3C | Zentralverriegelung: Leitungsunterbrechung bei Antrieb Heckklappe |
| 61 | 0x3D | Zentralverriegelung: Kurzschluss bei Antrieb Heckklappe |
| 62 | 0x3E | Heckscheibe: Aggregat oder Leitung RERHS Kurzschluss gegen U-Batt |
| 63 | 0x3F | Zentralverriegelung: Kurzschluss gegen Masse oder Leitungsunterbrechung bei Relais fuer Entriegeln Heckscheibe |
| 64 | 0x40 | Diebstahlwarnanlage: DWA-LED oder Leitung DWALED Kurzschluss gegen U-Batt |
| 65 | 0x41 | Diebstahlwarnanlage: Neigungsgeber |
| 66 | 0x42 | Diebstahlwarnanlage: Innenraumschutz |
| 67 | 0x43 | Diebstahlwarnanlage: Innenraumschutz hinten |
| 68 | 0x44 | BC1rd: uncodiert oder Codierung verloren |
| 69 | 0x45 | Zentralverriegelung: Schlosskontakt Fahrertuer ERFT und VRFT gleichzeitig aktiv |
| 70 | 0x46 | Zentralverriegelung: Schlosskontakt Beifahrertuer ERBT und VRBT gleichzeitig aktiv |
| 71 | 0x47 | Interner Fehler: Prozessor Interrupt |
| 72 | 0x48 | Innenlicht: Leitungsunterbrechung |
| 74 | 0x4A | Verbraucherabschaltung 1: Kurzschluss gegen Masse |
| 75 | 0x4B | Interner Fehler: Checksum ROM |
| 76 | 0x4C | MuW Master (vorn links): defekt |
| 77 | 0x4D | MuW Slave1 (vorn rechts): defekt |
| 78 | 0x4E | MuW Slave2 (hinten rechts):defekt |
| 79 | 0x4F | MuW Slave3 (hinten links): defekt |
| 80 | 0x50 | 49VR: Blinker vorne rechts Kurzschluss |
| 81 | 0x51 | 49VL: Blinker vorne links Kurzschluss |
| 82 | 0x52 | 49HR+49ZR: Blinker hinten rechts und Zusatzblinker rechts Kurzschluss |
| 83 | 0x53 | 49HL+49ZL: Blinker hinten links und Zusatzblinker links Kurzschluss |
| 84 | 0x54 | 54R: Bremslicht rechts Kurzschluss |
| 85 | 0x55 | 54L: Bremslicht links Kurzschluss |
| 86 | 0x56 | 54M: Bremslicht Mitte Kurzschluss |
| 87 | 0x57 | 55V RA Kurzschluss |
| 88 | 0x58 | 55HR: Nebelschlusslicht rechts Kurzschluss |
| 89 | 0x59 | 55HL: Nebelschlusslicht links Kurzschluss |
| 90 | 0x5A | 56AR: Fernlicht rechts Kurzschluss |
| 91 | 0x5B | 56AL: Fernlicht links Kurzschluss |
| 92 | 0x5C | 56BR: Abblendlicht rechts Kurzschluss |
| 93 | 0x5D | 56BL: Abblendlicht links Kurzschluss |
| 94 | 0x5E | 56Z RA Kurzschluss |
| 95 | 0x5F | 58VR/58IVR/58IHR: Standlicht vorne rechts oder Seitenmarkierungslicht vorne rechts oder Seitenmarkierungslicht hinten rechts Kurzschluss |
| 96 | 0x60 | 58VL/58IVL/58IHL: Standlicht vorne links oder Seitenmarkierungslicht vorne links oder Seitenmarkierungslicht hinten links Kurzschluss |
| 97 | 0x61 | 58HR: Schlusslicht rechts hinten Kurzschluss |
| 98 | 0x62 | 58HL: Schlusslicht links hinten Kurzschluss |
| 99 | 0x63 | 58K: Kennzeichenleuchte Kurzschluss |
| 100 | 0x64 | 49VR: Blinker vorne rechts Unterbrechung |
| 101 | 0x65 | 49VL: Blinker vorne links Unterbrechung |
| 102 | 0x66 | 49HR: und 49ZR Blinker hinten rechts und Zusatzblinker rechts Unterbrechung |
| 103 | 0x67 | 49HR: Blinker hinten rechts Unterbrechung |
| 104 | 0x68 | 49ZR: Zusatzblinker rechts Unterbrechung |
| 105 | 0x69 | 49HL und 49ZL Blinker hinten links und Zusatzblinker links Unterbrechung |
| 106 | 0x6A | 49HL: Blinker hinten links Unterbrechung |
| 107 | 0x6B | 49ZL: Zusatzblinker links Unterbrechung |
| 108 | 0x6C | 54R: Bremslicht rechts Unterbrechung |
| 109 | 0x6D | 54L: Bremslicht links Unterbrechung |
| 110 | 0x6E | 54M: Bremslicht Mitte Unterbrechung |
| 111 | 0x6F | 55V RA Unterbrechung |
| 112 | 0x70 | 55HR: Nebelschlusslicht rechts Unterbrechung |
| 113 | 0x71 | 55HL: Nebelschlusslicht links Unterbrechung |
| 114 | 0x72 | 56AR: Fernlicht rechts Unterbrechung |
| 115 | 0x73 | 56AL: Fernlicht links Unterbrechung |
| 116 | 0x74 | 56BR: Abblendlicht rechts Unterbrechung |
| 117 | 0x75 | 56BL: Abblendlicht links Unterbrechung |
| 118 | 0x76 | 56Z RA Unterbrechung  |
| 119 | 0x77 | 58VR: und 58IVR und 58IHR: Standlicht vorne rechts und Seitenmarkierungslicht vorne rechts und Seitenmarkierungslicht hinten rechts Unterbrechung |
| 120 | 0x78 | 58VL: und 58IVL und 58IHL: Standlicht vorne links und Seitenmarkierungslicht vorne links und Seitenmarkierungslicht hinten links Unterbrechung |
| 121 | 0x79 | 58HR: Schlusslicht rechts hinten Unterbrechung |
| 122 | 0x7A | 58HL: Schlusslicht links hinten Unterbrechung |
| 123 | 0x7B | 58K: Kennzeichenleuchte Unterbrechung |
| 124 | 0x7C | KRB: Kofferraumbeleuchtung Unterbrechung |
| 125 | 0x7D | KRB: Kofferraumbeleuchtung Kurzschluss |
| 126 | 0x7E | MFL12V: Versorgungsspannung MFL Kurzschluss gegen Masse |
| 127 | 0x7F | MFL12V: Versorgungsspannung MFL Unterbrechung oder Kurzschluss gegen U-Batt |
| 128 | 0x80 | HFS LED: Frontscheibenheizung LED Kurzschluss gegen Masse |
| 129 | 0x81 | HFS LED: Frontscheibenheizung LED Unterbrechung oder Kurzschluss gegen U-Batt |
| 130 | 0x82 | HFS RA: Frontscheibenheizung Relais Kurzschluss gegen U-Batt |
| 131 | 0x83 | HFS RA: Frontscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse |
| 132 | 0x84 | 55V RA: Nebelscheinwerfer Relais Kurzschluss gegen U-Batt |
| 133 | 0x85 | 55V RA: Nebelscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse |
| 134 | 0x86 | 56Z RA: Zusatzscheinwerfer Relais Kurzschluss gegen U-Batt |
| 135 | 0x87 | 56Z RA: Zusatzscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse |
| 136 | 0x88 | WI H: Relais Wischer hinten Kurzschluss gegen U-Batt |
| 137 | 0x89 | WI H: Relais Wischer hinten Unterbrechung oder Kurzschluss gegen Masse |
| 138 | 0x8A | HHS RA: Heckscheibenheizung Relais Kurzschluss gegen U-Batt |
| 139 | 0x8B | HHS RA: Heckscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse |
| 140 | 0x8C | GEBL RA: Gebläsemotor Relais Kurzschluss gegen U-Batt |
| 142 | 0x8E | GEBL RA: Gebläsemotor Relais Unterbrechung oder Kurzschluss gegen Masse |
| 143 | 0x8F | UML LED: Umluft LED Kurzschluss gegen Masse |
| 144 | 0x90 | UML LED: Umluft LED Unterbrechung oder Kurzschluss gegen U-Batt |
| 145 | 0x91 | HHS LED: Heckscheibenheizung LED Unterbrechung oder Kurzschluss gegen Masse |
| 146 | 0x92 | HHS LED: Heckscheibenheizung LED Kurzschluss gegen U-Batt |
| 147 | 0x93 | 55 LED: Nebelschlusslicht LED Kurzschluss gegen Masse |
| 148 | 0x94 | 55 LED: Nebelschlusslicht LED Unterbrechung oder Kurzschluss gegen U-Batt |
| 149 | 0x95 | DWALED: DWA LED Kurzschluss gegen Masse |
| 150 | 0x96 | DWALED: DWA LED Unterbrechung oder Kurzschluss gegen U-Batt |
| 151 | 0x97 | AC LED: Klimaanlage LED Kurzschluss gegen Masse |
| 152 | 0x98 | AC LED: Klimaanlage LED Unterbrechung oder Kurzschluss gegen U-Batt |
| 153 | 0x99 | Interner Fehler: ADC defekt |
| 154 | 0x9A | Trailer |
| 155 | 0x9B | Trailer BLK L |
| 156 | 0x9C | Trailer BLK R |
| 157 | 0x9D | Trailer BL |
| 158 | 0x9E | Trailer SL L |
| 159 | 0x9F | Trailer SL R |
| 160 | 0xA0 | Trailer NSL RF |
| 161 | 0xA1 | FUSE 30DW |
| 162 | 0xA2 | FUSE 30PW |
| 163 | 0xA3 | FUSE 30CDL |
| 164 | 0xA4 | FUSE 30IB |
| 165 | 0xA5 | FUSE 30A |
| 166 | 0xA6 | FUSE 30B |
| 167 | 0xA7 | FUSE 30E |
| 178 | 0xB2 | Interner Fehler: EEPROM lesen |
| 192 | 0xC0 | FLASH BEAM Schalter Kurzschluss |
| 193 | 0xC1 | DIRECTION INDICATOR Schalter Kurzschluss |
| 194 | 0xC2 | Bremslicht Schalter Kurzschluss |
| 195 | 0xC3 | Umluft Motor FRISCH Kurzschluss |
| 196 | 0xC4 | Umluft Motor UMLUFT Kurzschluss |
| 200 | 0xC8 | Klima Kompressor antwortet nicht zum BC1 |
| 201 | 0xC9 | LWR Treiberfehler |
| 202 | 0xCA | LWR Spulenfehler |
| 203 | 0xCB | LWR vorderer Sensor Unterbrechung |
| 204 | 0xCC | LWR hinterer Sensor Unterbrechung |
| 205 | 0xCD | Wischer hinten: blockiert oder Rueckstellkontakt |
| 206 | 0xCE | Keine Rückmeldung vom Regensensor |
| 207 | 0xCF | IB2 Vorfeldleuchte Kurzschluss |
| 208 | 0xD0 | IB2 Vorfeldleuchte Unterbrechung |
| 209 | 0xD1 | WWA-LED: Kurzschluss |
| 210 | 0xD2 | WWA-LED: Unterbrechung |
| 211 | 0xD3 | Regen/Licht-Sensor: Fehler oder unplausibles Signal (FLC in Fail Save Mode) |
| 231 | 0xE7 | 58VR+58IVR+58IHR+58HR: mehrdeutige Fehlerkombination |
| 232 | 0xE8 | 58VL+58IVL+58IHL+58HL: mehrdeutige Fehlerkombination |
| 235 | 0xEB | 58K+KRB: mehrdeutige Fehlerkombination |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5749f` — Fehlerort, вариант BC1

Записей: **58** · метод: `b.b(int)` · объявлен в строке 11

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | DATENBUS FEHLER |
| 1 | 0x01 | FAHRER-RELAIS NC FEHLER |
| 2 | 0x02 | GEMEINS. RELAIS NC FEHLER |
| 3 | 0x03 | RUHERELAIS NC FEHLER |
| 4 | 0x04 | SUPER-RELAIS NC FEHLER |
| 5 | 0x05 | FAH FEN HEBEN RELAIS NC FEHLER |
| 6 | 0x06 | FAH FEN HEBEN RELAIS NO FEHLER |
| 7 | 0x07 | FAH FEN SENKEN RELAIS NC FEHLER |
| 8 | 0x08 | FAH FEN SENKEN RELAIS NO FEHLER |
| 9 | 0x09 | BEIF FEN HEBEN RELAIS NC FEHLER |
| 10 | 0x0A | BEIF FEN HEBEN RELAIS NO FEHLER |
| 11 | 0x0B | BEIF FEN SENKEN RELAIS NC FEHLER |
| 12 | 0x0C | BEIF FEN SENKEN RELAIS NO FEHLER |
| 13 | 0x0D | FAHRER-RELAIS NO FEHLER |
| 14 | 0x0E | GEMEINS. RELAIS NO FEHLER |
| 15 | 0x0F | RUHERELAIS NO FEHLER |
| 16 | 0x10 | SUPER-RELAIS NO FEHLER |
| 128 | 0x80 | FAH FEN AUSGANG EIN FEHLER |
| 129 | 0x81 | BEIF FEN AUSGANG EIN FEHLER |
| 130 | 0x82 | FAH FEN AUSGANG AUS FEHLER |
| 131 | 0x83 | BEIF FEN AUSGANG AUS FEHLER |
| 132 | 0x84 | FRONTWISCHER EIN FEHLER |
| 133 | 0x85 | FRONTWISCHER GESCHW EIN FEHLER |
| 134 | 0x86 | FRISCHLUFT EIN FEHLER |
| 135 | 0x87 | UMLUFT EIN FEHLER O. FRISCHLUFT EIN FEHLER |
| 137 | 0x89 | HECKWISCHER EIN FEHLER |
| 138 | 0x8A | REGENSENSOR FEHLER |
| 139 | 0x8B | HHS EIN FEHLER |
| 140 | 0x8C | FRONTWISCHER AUS FEHLER |
| 141 | 0x8D | FRONTWISCHER GESCHW AUS FEHLER |
| 142 | 0x8E | FRISCHLUFT AUS FEHLER |
| 143 | 0x8F | UMLUFT AUS FEHLER |
| 145 | 0x91 | HECKWISCHER AUS FEHLER |
| 147 | 0x93 | HHS AUS FEHLER |
| 148 | 0x94 | FRONTWISCHER RÜCKMELD FEHLER |
| 149 | 0x95 | FRONTWISCHER BLOCKIERT FEHLER |
| 150 | 0x96 | HECKWISCHER BLOCKIERT FEHLER |
| 154 | 0x9A | KLIMAKOMPRESSOR FEHLER |
| 155 | 0x9B | HFS EIN FEHLER |
| 156 | 0x9C | HFS AUS FEHLER |
| 170 | 0xAA | BLINKER LINKS AUS FEHLER |
| 172 | 0xAC | BLINKER RECHTS AUS FEHLER |
| 177 | 0xB1 | NSW EIN FEHLER |
| 178 | 0xB2 | NSW AUS FEHLER |
| 179 | 0xB3 | ZUSATZLEUCHTE EIN FEHLER |
| 180 | 0xB4 | ZUSATZLEUCHTE AUS FEHLER |
| 181 | 0xB5 | GEBLÄSEMOTOR EIN FEHLER |
| 182 | 0xB6 | GEBLÄSEMOTOR AUS FEHLER |
| 189 | 0xBD | WASCHANLAGE EIN FEHLER |
| 190 | 0xBE | WASCHANLAGE AUS FEHLER |
| 191 | 0xBF | BBUS SCHÄRFEN ENTSCHÄRFEN EIN FEHLER |
| 192 | 0xC0 | BBUS SCHÄRFEN ENTSCHÄRFEN AUS FEHLER |
| 193 | 0xC1 | BBUS AKUST. ALARM EIN FEHLER |
| 194 | 0xC2 | BBUS AKUST. ALARM AUS FEHLER |
| 196 | 0xC4 | GEPÄCKR. ENTRIEG. AUS FEHLER |
| 197 | 0xC5 | FAH FEN EINKLEMMSCHUTZ FEHLER |
| 198 | 0xC6 | BEIF FEN EINKLEMMSCHUTZ FEHLER |
| 255 | 0xFF | Unbekannter Fehler |

### `f5744a` — Fehlerort, варианты ZKE3 GM1 / GM5

Записей: **160** · метод: `b.d(int)` · объявлен в строке 6

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 180 | 0xB4 | Energiesparmode gesetzt |
| 1 | 0x01 | Sicherung Fensterheber hinten |
| 2 | 0x02 | Sicherung Innenraumbeleuchtung |
| 3 | 0x03 | Sicherung DWA-Horn |
| 4 | 0x04 | Leitung Klemme R am GM III |
| 8 | 0x08 | Codierung Block 0 nicht erfolgt |
| 9 | 0x09 | Codierung Block 1 oder Block 2 nicht erfolgt |
| 10 | 0x0A | Codierung Block 0 nicht korrekt |
| 11 | 0x0B | Codierung Block 1 oder Block 2 nicht korrekt |
| 48 | 0x30 | Wischerschalter, Potentiometer |
| 49 | 0x31 | Wischermotor blockiert, Rueckstellkontakt, Wischerrelais |
| 50 | 0x32 | Wascherpumpe Unterbrechung |
| 51 | 0x33 | Kurzschluss Wascherpumpe |
| 52 | 0x34 | Unterbrechung ADV-Motor |
| 53 | 0x35 | Kurzschluss ADV-Motor |
| 54 | 0x36 | Nockenschalter |
| 55 | 0x37 | Unterbrechung Ansteuerung SIR, DRM 2 |
| 56 | 0x38 | Unterbrechung Ansteuerung SRA, DRM 2 |
| 57 | 0x39 | Relaiskleber nach U-Batt im DRM 2 |
| 72 | 0x48 | Leitung WI1 Kurzschluss gegen U-Batt oder Wischerrelais 1 |
| 73 | 0x49 | Leitung WI1 Unterbrechung oder Wischerrelais 1 |
| 74 | 0x4A | Leitung WI2 Kurzschluss gegen U-Batt oder Wischerrelais 2 |
| 75 | 0x4B | Leitung WI2 Unterbrechung oder Wischerrelais 2 |
| 64 | 0x40 | Leitungsunterbrechung Innenraumbeleuchtung |
| 65 | 0x41 | Kurzschluss Innenraumbeleuchtung |
| 66 | 0x42 | Kurzschluss VA |
| 68 | 0x44 | Leitungsunterbrechung Tuerschlossheizung |
| 69 | 0x45 | Kurzschluss Tuerschlossheizung |
| 70 | 0x46 | Unterbrechung OEH oder Zuleitung |
| 71 | 0x47 | Kurzschluss OEH oder Zuleitung |
| 80 | 0x50 | Relaiskleber Signal MER nach U-Batt im GM III |
| 81 | 0x51 | Relaiskleber Signal MER nach Masse im GM III |
| 82 | 0x52 | Relaiskleber Signal MVR nach U-Batt im GM III |
| 83 | 0x53 | Relaiskleber Signal MVR nach Masse im GM III |
| 84 | 0x54 | Relaiskleber Signal MZS nach U-Batt im GM III |
| 85 | 0x55 | Relaiskleber Signal MZS nach Masse im GM III |
| 86 | 0x56 | Relaiskleber Signal MERHK nach U-Batt im GM III |
| 87 | 0x57 | Relaiskleber Signal MERHK nach Masse im GM III |
| 88 | 0x58 | Crash-Sensor dauernd aktiv |
| 89 | 0x59 | ZV-Antrieb FT unterbrochen |
| 90 | 0x5A | ZV-Antrieb BT unterbrochen |
| 91 | 0x5B | ZV-Antrieb FT kurzgeschlossen |
| 92 | 0x5C | ZV-Antrieb BT kurzgeschlossen |
| 93 | 0x5D | ZV-Antrieb FT oder Leitung STZVFT defekt |
| 94 | 0x5E | ZV-Antrieb BT oder Leitung STZVBT defekt |
| 96 | 0x60 | Relaiskleber Signal MFFA nach U-Batt im PM FT |
| 97 | 0x61 | Relaiskleber Signal MFFA nach Masse im PM FT |
| 98 | 0x62 | Relaiskleber Signal MFFZ nach U-Batt im PM FT |
| 99 | 0x63 | Relaiskleber Signal MFFZ nach Masse im PM FT |
| 100 | 0x64 | Relaiskleber Signal MFBA nach U-Batt im PM BT |
| 101 | 0x65 | Relaiskleber Signal MFBA nach Masse im PM BT |
| 102 | 0x66 | Relaiskleber Signal MFBZ nach U-Batt im PM BT |
| 103 | 0x67 | Relaiskleber Signal MFBZ nach Masse im PM BT |
| 104 | 0x68 | Relaiskleber Signal MFFHA nach U-Batt im GM III |
| 105 | 0x69 | Relaiskleber Signal MFFHA nach Masse im GM III |
| 106 | 0x6A | Relaiskleber Signal MFFHZ nach U-Batt im GM III |
| 107 | 0x6B | Relaiskleber Signal MFFHZ nach Masse im GM III |
| 108 | 0x6C | Relaiskleber Signal MFBHA nach U-Batt im GM III |
| 109 | 0x6D | Relaiskleber Signal MFBHA nach Masse im GM III |
| 110 | 0x6E | Relaiskleber Signal MFBHZ nach U-Batt im GM III |
| 111 | 0x6F | Relaiskleber Signal MFBHZ nach Masse im GM III |
| 112 | 0x70 | PM Schalterblock |
| 124 | 0x7C | SHD-Motor blockiert oder PM SHD defekt |
| 126 | 0x7E | SHD-Schalter oder Zuleitungen NIO |
| 127 | 0x7F | PM SHD defekt (Relais) |
| 128 | 0x80 | Unterbrechung Servoventil oder Leitungen |
| 129 | 0x81 | Kurzschluss Servoventil oder Leitungen |
| 130 | 0x82 | Leitung Tacho A oder IKE fehlt |
| 131 | 0x83 | Leitung Tacho A oder IKE unplausibel |
| 145 | 0x91 | Kurzschluss Signal DWAH oder Leitungen |
| 146 | 0x92 | Neigungsgeber: Sicherung oder Leitung |
| 147 | 0x93 | DWA-LED: Kurzschluss gegen U-Batt oder Leitung DWAL |
| 148 | 0x94 | DWA-LED: Unterbrechung oder Leitung DWAL, KL30 |
| 149 | 0x95 | Innenraumschutz: Sicherung oder Leitung |
| 150 | 0x96 | Innenraumschutz hinten: Sicherung oder Leitung |
| 160 | 0xA0 | Unterbrechung Spiegelheizung FT oder Leitungen |
| 161 | 0xA1 | Kurzschluss Spiegelheizung FT oder Leitungen |
| 162 | 0xA2 | Unterbrechung Spiegelheizung BT oder Leitungen |
| 163 | 0xA3 | Kurzschluss Spiegelheizung BT oder Leitungen |
| 164 | 0xA4 | Spiegel FT, Potentiometer Vertikal oder Leitungen |
| 165 | 0xA5 | Spiegel FT, Potentiometer Horizontal oder Leitungen |
| 166 | 0xA6 | Spiegel BT, Potentiometer Vertikal oder Leitungen |
| 167 | 0xA7 | Spiegel BT, Potentiometer Horizontal oder Leitungen |
| 168 | 0xA8 | Unterbrechung Spiegelmotor FT Vertikal |
| 169 | 0xA9 | Kurzschluss Spiegelmotor FT Vertikal |
| 170 | 0xAA | Unterbrechung Spiegelmotor FT Horizontal |
| 171 | 0xAB | Kurzschluss Spiegelmotor FT Horizontal |
| 172 | 0xAC | Unterbrechung Spiegelmotor BT Vertikal |
| 173 | 0xAD | Kurzschluss Spiegelmotor BT Vertikal |
| 174 | 0xAE | Unterbrechung Spiegelmotor BT Horizontal |
| 175 | 0xAF | Kurzschluss Spiegelmotor BT Horizontal |
| 176 | 0xB0 | Unterbrechung Spiegelmotor FT Einklappen |
| 177 | 0xB1 | Kurzschluss Spiegelmotor FT Einklappen |
| 178 | 0xB2 | Unterbrechung Spiegelmotor BT Einklappen |
| 179 | 0xB3 | Kurzschluss Spiegelmotor BT Einklappen |
| 192 | 0xC0 | FS Laengsverstellung: Uebertragungsfehler |
| 193 | 0xC1 | FS Laengsverstellung: Kurzschluss |
| 194 | 0xC2 | FS Laengsverstellung: Blockierung vorne |
| 195 | 0xC3 | FS Laengsverstellung: Blockierung hinten |
| 196 | 0xC4 | FS Sitzhoehe: Uebertragungsfehler |
| 197 | 0xC5 | FS Sitzhoehe: Kurzschluss |
| 198 | 0xC6 | FS Sitzhoehe: Blockierung oben |
| 199 | 0xC7 | FS Sitzhoehe: Blockierung unten |
| 200 | 0xC8 | FS Sitzneigung: Uebertragungsfehler |
| 201 | 0xC9 | FS Sitzneigung: Kurzschluss |
| 202 | 0xCA | FS Sitzneigung: Blockierung oben |
| 203 | 0xCB | FS Sitzneigung: Blockierung unten |
| 204 | 0xCC | FS Sitzlehne: Uebertragungsfehler |
| 205 | 0xCD | FS Sitzlehne: Kurzschluss |
| 206 | 0xCE | FS Sitzlehne: Blockierung vorne |
| 207 | 0xCF | FS Sitzlehne: Blockierung hinten |
| 208 | 0xD0 | FS Kopfstuetze: Uebertragungsfehler |
| 209 | 0xD1 | FS Kopfstuetze: Kurzschluss |
| 210 | 0xD2 | FS Kopfstuetze: Blockierung oben |
| 211 | 0xD3 | FS Kopfstuetze: Blockierung unten |
| 212 | 0xD4 | FS Sitztiefe: Uebertragungsfehler |
| 213 | 0xD5 | FS Sitztiefe: Kurzschluss |
| 214 | 0xD6 | FS Sitztiefe: Blockierung oben |
| 215 | 0xD7 | FS Sitztiefe: Blockierung unten |
| 216 | 0xD8 | FS Lehnenkopf: Uebertragungsfehler |
| 217 | 0xD9 | FS Lehnenkopf: Kurzschluss |
| 218 | 0xDA | FS Lehnenkopf: Blockierung vorne |
| 219 | 0xDB | FS Lehnenkopf: Blockierung hinten |
| 220 | 0xDC | LS Neigung: Uebertragungsfehler |
| 221 | 0xDD | LS Neigung: Kurzschluss |
| 222 | 0xDE | LS Neigung: Blockierung oben |
| 223 | 0xDF | LS Neigung: Blockierung unten |
| 224 | 0xE0 | LS Laengsverstellung: Uebertragungsfehler |
| 225 | 0xE1 | LS Laengsverstellung: Kurzschluss |
| 226 | 0xE2 | LS Laengsverstellung: Blockierung vorne |
| 227 | 0xE3 | LS Laengsverstellung: Blockierung hinten |
| 228 | 0xE4 | BFS Laengsverstellung: Uebertragungsfehler |
| 229 | 0xE5 | BFS Laengsverstellung: Kurzschluss |
| 230 | 0xE6 | BFS Laengsverstellung: Blockierung vorne |
| 231 | 0xE7 | BFS Laengsverstellung: Blockierung hinten |
| 232 | 0xE8 | BFS Sitzhoehe: Uebertragungsfehler |
| 233 | 0xE9 | BFS Sitzhoehe: Kurzschluss |
| 234 | 0xEA | BFS Sitzhoehe: Blockierung oben |
| 235 | 0xEB | BFS Sitzhoehe: Blockierung unten |
| 236 | 0xEC | BFS Sitzneigung: Uebertragungsfehler |
| 237 | 0xED | BFS Sitzneigung: Kurzschluss |
| 238 | 0xEE | BFS Sitzneigung: Blockierung oben |
| 239 | 0xEF | BFS Sitzneigung: Blockierung unten |
| 240 | 0xF0 | BFS Sitzlehne: Uebertragungsfehler |
| 241 | 0xF1 | BFS Sitzlehne: Kurzschluss |
| 242 | 0xF2 | BFS Sitzlehne: Blockierung vorne |
| 243 | 0xF3 | BFS Sitzlehne: Blockierung hinten |
| 244 | 0xF4 | BFS Kopfstuetze: Uebertragungsfehler |
| 245 | 0xF5 | BFS Kopfstuetze: Kurzschluss |
| 246 | 0xF6 | BFS Kopfstuetze: Blockierung oben |
| 247 | 0xF7 | BFS Kopfstuetze: Blockierung unten |
| 248 | 0xF8 | BFS Sitztiefe: Uebertragungsfehler |
| 249 | 0xF9 | BFS Sitztiefe: Kurzschluss |
| 250 | 0xFA | BFS Sitztiefe: Blockierung oben |
| 251 | 0xFB | BFS Sitztiefe: Blockierung unten |
| 252 | 0xFC | BFS Lehnenkopf: Uebertragungsfehler |
| 253 | 0xFD | BFS Lehnenkopf: Kurzschluss |
| 254 | 0xFE | BFS Lehnenkopf: Blockierung vorne |
| 255 | 0xFF | BFS Lehnenkopf: Blockierung hinten |
| 0 | 0x00 | unbekannter Fehlerort |

### `f5747d` — Fehlerort, варианты ZKE3 GM4 / GM6

Записей: **85** · метод: `b.e(int)` · объявлен в строке 9

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 180 | 0xB4 | Energiesparmode gesetzt |
| 1 | 0x01 | Sicherung Fensterheber hinten |
| 2 | 0x02 | Sicherung Innenraumbeleuchtung |
| 4 | 0x04 | Leitung Klemme R am GM III |
| 8 | 0x08 | Codierung Block 0 nicht erfolgt |
| 9 | 0x09 | Codierung Block 1 oder Block 2 nicht erfolgt |
| 10 | 0x0A | Codierung Block 0 nicht korrekt |
| 11 | 0x0B | Codierung Block 1 oder Block 2 nicht korrekt |
| 48 | 0x30 | Wischerschalter, Potentiometer |
| 50 | 0x32 | Wascherpumpe Unterbrechung |
| 49 | 0x31 | Wischermotor blockiert, Rueckstellkontakt, Wischerrelais |
| 51 | 0x33 | Kurzschluss Wascherpumpe |
| 56 | 0x38 | Leitung SRA Unterbrechung oder Relais SRA  |
| 57 | 0x39 | Relaiskleber nach U-Batt im DRM 2 |
| 72 | 0x48 | Leitung WI1 Kurzschluss gegen U-Batt oder Wischerrelais 1 |
| 73 | 0x49 | Leitung WI1 Unterbrechung oder Wischerrelais 1 |
| 74 | 0x4A | Leitung WI2 Kurzschluss gegen U-Batt oder Wischerrelais 2 |
| 75 | 0x4B | Leitung WI2 Unterbrechung oder Wischerrelais 2 |
| 64 | 0x40 | Leitungsunterbrechung Innenraumbeleuchtung |
| 65 | 0x41 | Kurzschluss Innenraumbeleuchtung |
| 66 | 0x42 | Kurzschluss VA |
| 70 | 0x46 | Unterbrechung OEH oder Zuleitung |
| 71 | 0x47 | Kurzschluss OEH oder Zuleitung |
| 80 | 0x50 | Relaiskleber Signal MER nach U-Batt im GM III |
| 81 | 0x51 | Relaiskleber Signal MER nach Masse im GM III |
| 82 | 0x52 | Relaiskleber Signal MVR nach U-Batt im GM III |
| 83 | 0x53 | Relaiskleber Signal MVR nach Masse im GM III |
| 84 | 0x54 | Relaiskleber Signal MZS nach U-Batt im GM III |
| 85 | 0x55 | Relaiskleber Signal MZS nach Masse im GM III |
| 86 | 0x56 | Relaiskleber Signal MERHK nach U-Batt im GM III |
| 87 | 0x57 | Relaiskleber Signal MERHK nach Masse im GM III |
| 88 | 0x58 | Crash-Sensor dauernd aktiv |
| 89 | 0x59 | ZV-Antrieb FT unterbrochen |
| 90 | 0x5A | ZV-Antrieb BT unterbrochen |
| 91 | 0x5B | ZV-Antrieb FT kurzgeschlossen |
| 92 | 0x5C | ZV-Antrieb BT kurzgeschlossen |
| 96 | 0x60 | Relaiskleber Signal MFFA nach U-Batt im PM FT |
| 97 | 0x61 | Relaiskleber Signal MFFA nach Masse im PM FT |
| 98 | 0x62 | Relaiskleber Signal MFFZ nach U-Batt im PM FT |
| 99 | 0x63 | Relaiskleber Signal MFFZ nach Masse im PM FT |
| 100 | 0x64 | Relaiskleber Signal MFBA nach U-Batt im PM BT |
| 101 | 0x65 | Relaiskleber Signal MFBA nach Masse im PM BT |
| 102 | 0x66 | Relaiskleber Signal MFBZ nach U-Batt im PM BT |
| 103 | 0x67 | Relaiskleber Signal MFBZ nach Masse im PM BT |
| 104 | 0x68 | Relaiskleber Signal MFFHA nach U-Batt im GM III |
| 105 | 0x69 | Relaiskleber Signal MFFHA nach Masse im GM III |
| 106 | 0x6A | Relaiskleber Signal MFFHZ nach U-Batt im GM III |
| 107 | 0x6B | Relaiskleber Signal MFFHZ nach Masse im GM III |
| 108 | 0x6C | Relaiskleber Signal MFBHA nach U-Batt im GM III |
| 109 | 0x6D | Relaiskleber Signal MFBHA nach Masse im GM III |
| 110 | 0x6E | Relaiskleber Signal MFBHZ nach U-Batt im GM III |
| 111 | 0x6F | Relaiskleber Signal MFBHZ nach Masse im GM III |
| 112 | 0x70 | PM Schalterblock |
| 124 | 0x7C | SHD-Motor blockiert oder PM SHD defekt |
| 126 | 0x7E | SHD-Schalter oder Zuleitungen NIO |
| 127 | 0x7F | PM SHD defekt (Relais) |
| 128 | 0x80 | Unterbrechung Servoventil oder Leitungen |
| 129 | 0x81 | Kurzschluss Servoventil oder Leitungen |
| 130 | 0x82 | Leitung ABS-Signal oder IKE fehlt |
| 131 | 0x83 | Leitung ABS-Signal oder IKE unplausibel |
| 146 | 0x92 | Neigungsgeber: Sicherung oder Leitung |
| 147 | 0x93 | DWA-LED: Kurzschluss gegen U-Batt oder Leitung DWAL |
| 148 | 0x94 | DWA-LED: Unterbrechung oder Leitung DWAL, KL30 |
| 149 | 0x95 | Innenraumschutz: Sicherung oder Leitung |
| 160 | 0xA0 | Unterbrechung Spiegelheizung FT oder Leitungen |
| 161 | 0xA1 | Kurzschluss Spiegelheizung FT oder Leitungen |
| 162 | 0xA2 | Unterbrechung Spiegelheizung BT oder Leitungen |
| 163 | 0xA3 | Kurzschluss Spiegelheizung BT oder Leitungen |
| 164 | 0xA4 | Spiegel FT, Potentiometer Vertikal oder Leitungen |
| 165 | 0xA5 | Spiegel FT, Potentiometer Horizontal oder Leitungen |
| 166 | 0xA6 | Spiegel BT, Potentiometer Vertikal oder Leitungen |
| 167 | 0xA7 | Spiegel BT, Potentiometer Horizontal oder Leitungen |
| 168 | 0xA8 | Unterbrechung Spiegelmotor FT Vertikal |
| 169 | 0xA9 | Kurzschluss Spiegelmotor FT Vertikal |
| 170 | 0xAA | Unterbrechung Spiegelmotor FT Horizontal |
| 171 | 0xAB | Kurzschluss Spiegelmotor FT Horizontal |
| 172 | 0xAC | Unterbrechung Spiegelmotor BT Vertikal |
| 173 | 0xAD | Kurzschluss Spiegelmotor BT Vertikal |
| 174 | 0xAE | Unterbrechung Spiegelmotor BT Horizontal |
| 175 | 0xAF | Kurzschluss Spiegelmotor BT Horizontal |
| 176 | 0xB0 | Unterbrechung Spiegelmotor FT Einklappen |
| 177 | 0xB1 | Kurzschluss Spiegelmotor FT Einklappen |
| 178 | 0xB2 | Unterbrechung Spiegelmotor BT Einklappen |
| 179 | 0xB3 | Kurzschluss Spiegelmotor BT Einklappen |
| 0 | 0x00 | unbekannter Fehlerort |

### `f5748e` — Fehlerort, вариант ZKE5

Записей: **92** · метод: `b.f(int)` · объявлен в строке 10

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Interner Fehler im Grundmodul V: interne Spannung |
| 4 | 0x04 | Energiesparmode gesetzt |
| 32 | 0x20 | Interner Fehler im Grundmodul V: Prozessor Watchdog |
| 33 | 0x21 | Interner Fehler im Grundmodul V: Prozessor ROM |
| 34 | 0x22 | Interner Fehler im Grundmodul V: Taktgeber |
| 35 | 0x23 | Interner Fehler im Grundmodul V: EEPROM |
| 71 | 0x47 | Interner Fehler im Grundmodul V: Prozessor Interrupt |
| 36 | 0x24 | Zentralverriegelung Relais Verriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 37 | 0x25 | Zentralverriegelung Relais Entriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 38 | 0x26 | Zentralverriegelung Relais Sichern: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 39 | 0x27 | Zentralverriegelung Relais Verriegeln Fahrertuer: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt |
| 40 | 0x28 | Zentralverriegelung: Relais zieht nicht an bei Verriegeln |
| 41 | 0x29 | Zentralverriegelung: Relais zieht nicht an bei Entriegeln |
| 42 | 0x2A | Zentralverriegelung: Relais zieht nicht an bei Sichern |
| 43 | 0x2B | Zentralverriegelung: Relais zieht nicht an bei Verriegeln Fahrertuer |
| 44 | 0x2C | Fensterheber: Relais klebt bei Fahrertuer |
| 45 | 0x2D | Fensterheber: Relais klebt bei Beifahrertuer |
| 46 | 0x2E | Fensterheber: Relais klebt bei Fahrerseite hinten |
| 47 | 0x2F | Fensterheber: Relais klebt bei Beifahrerseite hinten |
| 48 | 0x30 | K-Bus oder Steuergeraet fuer Instrumenten-Kombination (Gateway) |
| 68 | 0x44 | Grundmodul V: uncodiert oder Codierung verloren |
| 75 | 0x4B | Interner Fehler im Grundmodul V: Checksum ROM |
| 49 | 0x31 | Wischerschalter (Potentiometer): Leitungsunterbrechung oder Kurzschluss gegen U-Batt |
| 50 | 0x32 | Wischerschalter (Potentiometer): Kurzschluss gegen Masse |
| 51 | 0x33 | Wischer: blockiert oder Rueckstellkontakt |
| 54 | 0x36 | Wischer: Relais oder Leitung fuer Wischer ein |
| 55 | 0x37 | Wischer: Relais fehlt oder Relais / Leitung fuer Wischerstufe 2 |
| 56 | 0x38 | Wischer: Pumpe fuer Scheibenwaschen oder Behaelter leer |
| 1 | 0x01 | Wischer: Sicherung fuer Pumpe, Innenlicht, Verbraucherabschaltung |
| 58 | 0x3A | Wischer: Relais Pumpe oder Leitung fuer Scheinwerferreinigung |
| 59 | 0x3B | Innenlicht: Kurzschluss |
| 72 | 0x48 | Innenlicht: Leitungsunterbrechung |
| 73 | 0x49 | Verbraucherabschaltung 2: Kurzschluss gegen U-Batt |
| 60 | 0x3C | Verbraucherabschaltung 2: Kurzschluss gegen Masse |
| 74 | 0x4A | Verbraucherabschaltung 1: Kurzschluss gegen Masse |
| 2 | 0x02 | Zentralverriegelung: Sicherung |
| 3 | 0x03 | Zentralverriegelung: Crash-Eingang dauernd aktiv |
| 69 | 0x45 | Zentralverriegelung: Schlosskontakt Fahrertuer |
| 70 | 0x46 | Zentralverriegelung: Schlosskontakt Beifahrertuer |
| 61 | 0x3D | Zentralverriegelung: Kurzschluss oder Leitungsunterbrechung bei Antrieb Heckklappe |
| 63 | 0x3F | Zentralverriegelung: Kurzschluss gegen Masse oder Leitungsunterbrechung bei Relais fuer Entriegeln Heckscheibe |
| 6 | 0x06 | Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen U-Batt |
| 7 | 0x07 | Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen Masse oder Leitungsunterbrechung |
| 65 | 0x41 | Diebstahlwarnanlage: Neigungsgeber |
| 66 | 0x42 | Diebstahlwarnanlage: Innenraumschutz |
| 67 | 0x43 | Diebstahlwarnanlage: Innenraumschutz hinten |
| 8 | 0x08 | Fensterheber: Sicherung |
| 9 | 0x09 | Fensterheber: Unterbrechung Motor oder Relais Fahrertuer |
| 10 | 0x0A | Fensterheber: Unterbrechung Motor oder Relais Beifahrertuer |
| 13 | 0x0D | Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrertuer |
| 14 | 0x0E | Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrertuer |
| 11 | 0x0B | Fensterheber: Unterbrechung Motor oder Relais Fahrerseite hinten |
| 12 | 0x0C | Fensterheber: Unterbrechung Motor oder Relais Beifahrerseite hinten |
| 15 | 0x0F | Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrerseite hinten |
| 16 | 0x10 | Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrerseite hinten |
| 76 | 0x4C | Beifahrerspiegel: Interner Fehler: Timer Watchdog |
| 77 | 0x4D | Beifahrerspiegel: Unterbrechung Heizung |
| 78 | 0x4E | Beifahrerspiegel: Kurzschluss Heizung |
| 79 | 0x4F | Beifahrerspiegel: Potentiometer Achse 1/3 |
| 80 | 0x50 | Beifahrerspiegel: Potentiometer Achse 2/4 |
| 81 | 0x51 | Beifahrerspiegel: Unterbrechung Motor Achse 1/3 |
| 82 | 0x52 | Beifahrerspiegel: Kurzschluss Motor Achse 1/3 |
| 83 | 0x53 | Beifahrerspiegel: Unterbrechung Motor Achse 2/4 |
| 84 | 0x54 | Beifahrerspiegel: Kurzschluss Motor Achse 2/4 |
| 85 | 0x55 | Beifahrerspiegel: Unterbrechung Motor Einklappen |
| 86 | 0x56 | Beifahrerspiegel: Kurzschluss Motor Einklappen |
| 91 | 0x5B | Fahrerspiegel: Interner Fehler: Timer Watchdog |
| 92 | 0x5C | Fahrerspiegel: Unterbrechung Heizung |
| 93 | 0x5D | Fahrerspiegel: Kurzschluss Heizung |
| 94 | 0x5E | Fahrerspiegel: Potentiometer Achse 1/3 |
| 95 | 0x5F | Fahrerspiegel: Potentiometer Achse 2/4 |
| 96 | 0x60 | Fahrerspiegel: Unterbrechung Motor Achse 1/3 |
| 97 | 0x61 | Fahrerspiegel: Kurzschluss Motor Achse 1/3 |
| 98 | 0x62 | Fahrerspiegel: Unterbrechung Motor Achse 2/4 |
| 99 | 0x63 | Fahrerspiegel: Kurzschluss Motor Achse 2/4 |
| 100 | 0x64 | Fahrerspiegel: Unterbrechung Motor Einklappen |
| 101 | 0x65 | Fahrerspiegel: Kurzschluss Motor Einklappen |
| 106 | 0x6A | keine Antwort Schalterblock |
| 107 | 0x6B | keine Antwort Beifahrerspiegel |
| 108 | 0x6C | keine Antwort Fahrerspiegel |
| 109 | 0x6D | Fensterheberschalter VL Signal ungültig |
| 110 | 0x6E | Fensterheberschalter VR Signal ungültig |
| 111 | 0x6F | Fensterheberschalter HL Signal ungültig |
| 112 | 0x70 | Fensterheberschalter HR Signal ungültig |
| 113 | 0x71 | Spiegelverstellschalter (Horizontal) Signal ungültig |
| 114 | 0x72 | Spiegelverstellschalter (Vertikal) Signal ungültig |
| 115 | 0x73 | Linke Spritzdüsenheizung Kurzschluss gegen Masse |
| 116 | 0x74 | Linke Spritzdüsenheizung Leitungsunterbrechung |
| 117 | 0x75 | Rechte Spritzdüsenheizung Kurzschluss gegen Masse |
| 118 | 0x76 | Rechte Spritzdüsenheizung Leitungsunterbrechung |
| 119 | 0x77 | Vorfeldleuchte Kurzschluss gegen Masse oder Unterbrechung oder Kurzschluss gegen U-Batt |
| 120 | 0x78 | unbekannter Fehlerort |

### `f5745b` — Статус: бит 0x20 второго байта

Записей: **2** · метод: `b.c(int)` · объявлен в строке 7

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | sporadischer Fehler |
| 32 | 0x20 | statischer Fehler |

### `f5746c` — Статус активно/неактивно — НЕ ИСПОЛЬЗУЕТСЯ

Записей: **2** · метод: `нет вызовов` · объявлен в строке 8

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Fehler aktiv |
| 128 | 0x80 | Fehler inaktiv |

## IHKA / IHKR (климат, адрес 0x5B)

Источник: `r1/b/c.java`

### `f5753c` — Fehlerort, вариант IHKA38

Записей: **68** · метод: `c.a("IHKA38", code)` · объявлен в строке 8

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor links |
| 1 | 0x01 | Belueftungsklappenmotor rechts |
| 2 | 0x02 | Umluftklappenmotor |
| 3 | 0x03 | Entfrostungsklappenmotor |
| 4 | 0x04 | Fussraumklappenmotor links |
| 5 | 0x05 | Fussraumklappenmotor rechts |
| 6 | 0x06 | Schichtungsklappenmotor links |
| 7 | 0x07 | Schichtungsklappenmotor rechts |
| 8 | 0x08 | Fondraumklappenmotor |
| 9 | 0x09 | frei 0x09 |
| 10 | 0x0A | Frischluftklappenmotor |
| 11 | 0x0B | Frischluftklappenmotor IHKR |
| 12 | 0x0C | Zentralantrieb IHKR |
| 13 | 0x0D | Geblaesepotentiometer links |
| 14 | 0x0E | Geblaesepotentiometer rechts |
| 15 | 0x0F | AUC Sensor |
| 16 | 0x10 | Waermetauscherfuehler links |
| 17 | 0x11 | Waermetauscherfuehler rechts |
| 18 | 0x12 | Verdampferfuehler |
| 19 | 0x13 | Innenraumtemperaturfuehler |
| 20 | 0x14 | Geblaesepotentiometer IHKR |
| 21 | 0x15 | Klemme 30 |
| 22 | 0x16 | Potentiometer Luftverteilung IHKR |
| 23 | 0x17 | Innenfuehlergeblaese |
| 24 | 0x18 | frei 0x18 |
| 25 | 0x19 | AUC Heizung |
| 26 | 0x1A | DME-KO |
| 27 | 0x1B | DME-AC |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | Fondraumschalter |
| 30 | 0x1E | frei 0x1E |
| 31 | 0x1F | frei 0x1F |
| 32 | 0x20 | Belueftungstemperaturfuehler links |
| 33 | 0x21 | Belueftungstemperaturfuehler rechts |
| 34 | 0x22 | Schichtungspotentiometer vorne |
| 35 | 0x23 | Schichtungspotentiometer hinten |
| 36 | 0x24 | LED Heckscheibenheizung IHKR |
| 37 | 0x25 | LED Klima IHKR |
| 38 | 0x26 | LED Umluft IHKR |
| 39 | 0x27 | frei 0x27 |
| 40 | 0x28 | AUC Heizung |
| 41 | 0x29 | Relais Zusatzluefter |
| 42 | 0x2A | Relais Frontscheibenheizung |
| 43 | 0x2B | Relais Heckscheibenheizung |
| 44 | 0x2C | Magnetkupplung Klimakompressor |
| 45 | 0x2D | Zusatzwasserpumpe |
| 46 | 0x2E | Wasserventil links |
| 47 | 0x2F | Wasserventil rechts |
| 48 | 0x30 | Standheizung Sperrventil |
| 49 | 0x31 | Standheizung Weckleitung |
| 50 | 0x32 | Stellgroesse Y links |
| 51 | 0x33 | Stellgroesse Y rechts |
| 52 | 0x34 | Waermetauschersolltemperatur links |
| 53 | 0x35 | Waermetauschersolltemperatur rechts |
| 54 | 0x36 | Aussentemperatur |
| 55 | 0x37 | Fahrzeuggeschwindigkeit |
| 56 | 0x38 | Kuehlwassertemperatur |
| 57 | 0x39 | Motordrehzahl |
| 58 | 0x3A | Klemme 58 g |
| 59 | 0x3B | Motorhaube offen |
| 60 | 0x3C | Rueckwaertsgang eingelegt |
| 61 | 0x3D | Motor laeuft |
| 62 | 0x3E | Standlueftung ein/aus |
| 63 | 0x3F | Standheizung ein/aus |
| 64 | 0x40 | AUC Sensor |
| 65 | 0x41 | Eichschalter IHKR |
| 66 | 0x42 | Geblaesesteuerspannung |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5756f` — Fehlerort, варианты IHKA39 / IHKA39 2..4

Записей: **48** · метод: `c.a("IHKA39", code)` · объявлен в строке 11

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor |
| 1 | 0x01 | Umluftklappenmotor |
| 2 | 0x02 | Fussraumklappenmotor |
| 3 | 0x03 | Entfrostungsklappenmotor |
| 4 | 0x04 | Fondraumklappenmotor |
| 5 | 0x05 | Frischluftklappenmotor |
| 6 | 0x06 | Latentwaermespeicher Temperaturfuehler |
| 7 | 0x07 | Waermetauscherfuehler links |
| 8 | 0x08 | Waermetauscherfuehler rechts |
| 9 | 0x09 | Verdampferfuehler |
| 10 | 0x0A | AUC Sensor |
| 11 | 0x0B | Klemme 30 |
| 12 | 0x0C | frei 0x0C |
| 13 | 0x0D | Innenraumtemperaturfuehler |
| 14 | 0x0E | AUC Heizung |
| 15 | 0x0F | Relais Zusatzluefter |
| 16 | 0x10 | Relais Spritzduesenheizung |
| 17 | 0x11 | Relais Heckscheibenheizung |
| 18 | 0x12 | Magnetkupplung Klimakompressor |
| 19 | 0x13 | DME-KO |
| 20 | 0x14 | DME-AC |
| 21 | 0x15 | Zusatzwasserpumpe |
| 22 | 0x16 | Wasserventil links |
| 23 | 0x17 | Wasserventil rechts |
| 24 | 0x18 | Standheizung Sperrventil, Latentwaermespeicher Umschaltventil |
| 25 | 0x19 | Standheizung Weckleitung |
| 26 | 0x1A | Geblaesesteuerspannung |
| 27 | 0x1B | Stellgroesse Y links |
| 28 | 0x1C | Stellgroesse Y rechts |
| 29 | 0x1D | Waermetauschersolltemperatur links |
| 30 | 0x1E | Waermetauschersolltemperatur rechts |
| 31 | 0x1F | Aussentemperatur |
| 32 | 0x20 | Fahrzeuggeschwindigkeit |
| 33 | 0x21 | Kuehlwassertemperatur |
| 34 | 0x22 | Motordrehzahl |
| 35 | 0x23 | Klemme 58g |
| 36 | 0x24 | LCD Hinterleuchtung |
| 37 | 0x25 | Latentwaermespeicher Absperrventil |
| 38 | 0x26 | Motor laeuft |
| 39 | 0x27 | Standlueftung ein/aus |
| 39 | 0x27 | Standheizung ein/aus |
| 41 | 0x29 | Zuheizer |
| 42 | 0x2A | Innenfuehlergeblaese |
| 43 | 0x2B | Versorgungsspannung Fondraumpotentiometer |
| 44 | 0x2C | frei 0x2C |
| 45 | 0x2D | Fondraumpotentiometer |
| 46 | 0x2E | Drucksensor |
| 47 | 0x2F | unbekannter Fehlerort |

### `j` — Fehlerort, варианты IHKA46 / IHKA46 2

Записей: **53** · метод: `c.a("IHKA46", code)` · объявлен в строке 15

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor |
| 1 | 0x01 | Entfrostungsklappenmotor |
| 2 | 0x02 | Fussraumklappenmotor |
| 3 | 0x03 | Frischluft/Umluftklappenmotor links |
| 4 | 0x04 | Frischluft/Umluftklappenmotor rechts |
| 5 | 0x05 | frei 5 |
| 6 | 0x06 | Drucksensor, AUC Versorgung |
| 7 | 0x07 | frei 7 |
| 8 | 0x08 | frei 8 |
| 9 | 0x09 | frei 9 |
| 10 | 0x0A | frei 10 |
| 11 | 0x0B | Verdampferfuehler |
| 12 | 0x0C | frei 12 |
| 13 | 0x0D | Waermetauscherfuehler |
| 14 | 0x0E | frei 14 |
| 15 | 0x0F | frei 15 |
| 16 | 0x10 | frei 16 |
| 17 | 0x11 | frei 17 |
| 18 | 0x12 | Innenraumtemperaturfuehler |
| 19 | 0x13 | frei 19 |
| 20 | 0x14 | frei 20 |
| 21 | 0x15 | Relais Heckscheibenheizung |
| 22 | 0x16 | Zuheizer, Relais Frontscheibenheizung |
| 23 | 0x17 | Zusatzwasserpumpe |
| 24 | 0x18 | Wasserventil |
| 25 | 0x19 | Geblaesesteuerspannung |
| 26 | 0x1A | Innenfuehlergeblaese |
| 27 | 0x1B | Kommunikation mit dem Zuheizer |
| 28 | 0x1C | AUC Sensor |
| 29 | 0x1D | Drucksensor |
| 30 | 0x1E | AUC Heizung |
| 31 | 0x1F | Latentwaermespeicher Umschaltventil |
| 32 | 0x20 | Latentwaermespeicher Absperrventil |
| 33 | 0x21 | Solarsensor oder Latentwaermespeicher Temperaturfuehler |
| 34 | 0x22 | frei 34 |
| 35 | 0x23 | frei 35 |
| 36 | 0x24 | frei 36 |
| 37 | 0x25 | frei 37 |
| 38 | 0x26 | frei 38 |
| 39 | 0x27 | frei 39 |
| 40 | 0x28 | frei 40 |
| 41 | 0x29 | frei 41 |
| 42 | 0x2A | frei 42 |
| 43 | 0x2B | frei 43 |
| 44 | 0x2C | frei 44 |
| 45 | 0x2D | frei 45 |
| 46 | 0x2E | frei 46 |
| 47 | 0x2F | frei 47 |
| 48 | 0x30 | frei 48 |
| 49 | 0x31 | frei 49 |
| 50 | 0x32 | Falscher Klimakasten verbaut |
| 255 | 0xFF | Energiesparmode aktiviert |
| 51 | 0x33 | unbekannter Fehlerort |

### `o` — Fehlerort, варианты IHKA85 / IHKSA85

Записей: **61** · метод: `c.a("IHKA85", code)` · объявлен в строке 20

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Info Relais 1 HHS Monitor |
| 1 | 0x01 | Info Wasserventil Monitor |
| 2 | 0x02 | Kompressorkupplung |
| 3 | 0x03 | Info Klemme 15 |
| 4 | 0x04 | Info Zusatzwasserpumpe Monitor |
| 5 | 0x05 | Info Klemme 30 |
| 6 | 0x06 | Versorgung Drucksensor AUC |
| 7 | 0x07 | Info Geblaesesteuerspannung Ueberlast |
| 8 | 0x08 | Drucksensor |
| 9 | 0x09 | Info Verdampferfühler |
| 10 | 0x0A | Info Mischluftsensor 1 |
| 11 | 0x0B | Info Relais 2 HHS Monitor |
| 12 | 0x0C | frei 0x0C |
| 13 | 0x0D | Info Innentemperatursensor |
| 14 | 0x0E | Geblaesesteuerspannung |
| 15 | 0x0F | AUC Sensor |
| 16 | 0x10 | Info Potentiometer Luftverteilung |
| 17 | 0x11 | Potentiometer Geblaese |
| 18 | 0x12 | Potentiometer Temperatur |
| 19 | 0x13 | frei 0x13 |
| 20 | 0x14 | frei 0x14 |
| 21 | 0x15 | frei 0x15 |
| 22 | 0x16 | Relais 1 Heckscheibenheizung |
| 23 | 0x17 | Relais 2 Heckscheibenheizung |
| 24 | 0x18 | Zusatzwasserpumpe |
| 25 | 0x19 | Info Kompressorkupplung |
| 26 | 0x1A | Wasserventil |
| 27 | 0x1B | frei 0x1B |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | frei 0x1D |
| 30 | 0x1E | frei 0x1E |
| 31 | 0x1F | Motor Defrostklappe |
| 32 | 0x20 | Motor Belueftungsklappe |
| 33 | 0x21 | Motor Fussraumklappe |
| 34 | 0x22 | Motor Frischluft/Umluftklappe |
| 35 | 0x23 | Motor Temperaturmischklappe |
| 36 | 0x24 | Motor Luftverteilung Kulissenscheibe |
| 37 | 0x25 | Innentemperatursensor |
| 38 | 0x26 | Verdampfertemperatursensor |
| 39 | 0x27 | Mischlufttemperatursensor |
| 40 | 0x28 | frei 0x28 |
| 41 | 0x29 | frei 0x29 |
| 42 | 0x2A | frei 0x2A |
| 43 | 0x2B | frei 0x2B |
| 44 | 0x2C | frei 0x2C |
| 45 | 0x2D | Info Innentemperatur Sollwert |
| 46 | 0x2E | Info Reglergroesse Y 300 |
| 47 | 0x2F | Info Reglergroesse Y 100 |
| 48 | 0x30 | Info Ausblas-Solltemperatur |
| 49 | 0x31 | frei 0x31 |
| 50 | 0x32 | frei 0x32 |
| 51 | 0x33 | K-Bus Aussentemperatur |
| 52 | 0x34 | K-Bus Geschwindigkeit |
| 53 | 0x35 | K-Bus Drehzahl |
| 54 | 0x36 | K-Bus Kuehlmitteltemperatur |
| 55 | 0x37 | Microschalter Kulissenscheibe |
| 80 | 0x50 | falscher Klimakasten verbaut |
| 81 | 0x51 | LL / RL unplausible Kodierung |
| 86 | 0x56 | Info falsche Checksumme |
| 255 | 0xFF | Energiesparmode aktiv |
| 87 | 0x57 | unbekannter Fehlerort |

### `f5752b` — Fehlerort, вариант IHKR38

Записей: **68** · метод: `c.a("IHKR38", code)` · объявлен в строке 7

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor links IHKA |
| 1 | 0x01 | Belueftungsklappenmotor rechts IHKA |
| 2 | 0x02 | Umluftklappenmotor IHKA |
| 3 | 0x03 | Entfrostungsklappenmotor IHKA |
| 4 | 0x04 | Fussraumklappenmotor links IHKA |
| 5 | 0x05 | Fussraumklappenmotor rechts IHKA |
| 6 | 0x06 | Schichtungsklappenmotor links IHKA |
| 7 | 0x07 | Schichtungsklappenmotor rechts IHKA |
| 8 | 0x08 | Fondraumklappenmotor IHKA |
| 9 | 0x09 | frei 0x09 |
| 10 | 0x0A | Frischluftklappenmotor IHKA |
| 11 | 0x0B | Frischluftklappenmotor |
| 12 | 0x0C | Zentralantrieb |
| 13 | 0x0D | Geblaesepotentiometer links IHKA |
| 14 | 0x0E | Geblaesepotentiometer rechts IHKA |
| 15 | 0x0F | AUC Sensor |
| 16 | 0x10 | Waermetauscherfuehler links |
| 17 | 0x11 | Waermetauscherfuehler rechts |
| 18 | 0x12 | Verdampferfuehler |
| 19 | 0x13 | Innenraumtemperaturfuehler |
| 20 | 0x14 | Geblaesepotentiometer |
| 21 | 0x15 | Klemme 30 |
| 22 | 0x16 | Potentiometer Luftverteilung |
| 23 | 0x17 | Innenfuehlergeblaese |
| 24 | 0x18 | frei 0x018 |
| 25 | 0x19 | AUC Heizung |
| 26 | 0x1A | DME-KO |
| 27 | 0x1B | DME-AC |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | Fondraumschalter |
| 30 | 0x1E | frei 0x1E |
| 31 | 0x1F | frei 0x1F |
| 32 | 0x20 | Belueftungstemperaturfuehler links IHKA |
| 33 | 0x21 | Belueftungstemperaturfuehler rechts IHKA |
| 34 | 0x22 | Schichtungspotentiometer vorne IHKA |
| 35 | 0x23 | Schichtungspotentiometer hinten IHKA |
| 36 | 0x24 | LED Heckscheibenheizung |
| 37 | 0x25 | LED Klima |
| 38 | 0x26 | LED Umluft |
| 39 | 0x27 | frei 0x27 |
| 40 | 0x28 | AUC Heizung |
| 41 | 0x29 | Relais Zusatzluefter |
| 42 | 0x2A | Relais Frontscheibenheizung |
| 43 | 0x2B | Relais Heckscheibenheizung |
| 44 | 0x2C | Magnetkupplung Klimakompressor |
| 45 | 0x2D | Zusatzwasserpumpe |
| 46 | 0x2E | Wasserventil links |
| 47 | 0x2F | Wasserventil rechts |
| 48 | 0x30 | Standheizung Sperrventil |
| 49 | 0x31 | Standheizung Weckleitung |
| 50 | 0x32 | Stellgroesse Y links |
| 51 | 0x33 | Stellgroesse Y rechts |
| 52 | 0x34 | Waermetauschersolltemperatur links |
| 53 | 0x35 | Waermetauschersolltemperatur rechts |
| 54 | 0x36 | Aussentemperatur |
| 55 | 0x37 | Fahrzeuggeschwindigkeit |
| 56 | 0x38 | Kuehlwassertemperatur |
| 57 | 0x39 | Motordrehzahl |
| 58 | 0x3A | Klemme 58 g |
| 59 | 0x3B | Motorhaube offen |
| 60 | 0x3C | Rueckwaertsgang eingelegt |
| 61 | 0x3D | Motor laeuft |
| 62 | 0x3E | Standlueftung ein/aus |
| 63 | 0x3F | Standheizung ein/aus |
| 64 | 0x40 | AUC Sensor |
| 65 | 0x41 | Eichschalter |
| 66 | 0x42 | Geblaesesteuerspannung |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5759i` — Fehlerort, вариант IHKR39

Записей: **37** · метод: `c.a("IHKR39", code)` · объявлен в строке 14

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | frei 0x00 |
| 1 | 0x01 | Frischluftklappenmotor |
| 2 | 0x02 | Innenraumtemperaturfuehler ( Fussraum ) |
| 3 | 0x03 | Waermetauscherfuehler |
| 4 | 0x04 | Verdampferfuehler |
| 5 | 0x05 | Drucksensor |
| 6 | 0x06 | Latentwaermespeicher Temperaturfuehler |
| 7 | 0x07 | Klemme 30 |
| 8 | 0x08 | Geblaesepotentiometer |
| 9 | 0x09 | Sollwertsteller |
| 10 | 0x0A | Relais Zusatzluefter |
| 11 | 0x0B | Relais Spritzduesenheizung |
| 12 | 0x0C | Relais Heckscheibenheizung |
| 13 | 0x0D | Magnetkupplung Klimakompressor |
| 14 | 0x0E | Zusatzwasserpumpe |
| 15 | 0x0F | Wasserventil |
| 16 | 0x10 | Standheizung Sperrventil |
| 17 | 0x11 | Standheizung Weckleitung |
| 18 | 0x12 | Latentwaermespeicher Absperrventil |
| 19 | 0x13 | Zuheizer |
| 20 | 0x14 | Geblaesesteuerspannung |
| 21 | 0x15 | Versorgungsspannung Sensor |
| 22 | 0x16 | Stellgroesse Y |
| 23 | 0x17 | Waermetauschersolltemperatur |
| 24 | 0x18 | DME-KO |
| 25 | 0x19 | DME-AC |
| 26 | 0x1A | Aussentemperatur |
| 27 | 0x1B | Fahrzeuggeschwindigkeit |
| 28 | 0x1C | Kuehlwassertemperatur |
| 29 | 0x1D | Motordrehzahl |
| 30 | 0x1E | Klemme 58g |
| 31 | 0x1F | frei 0x1F |
| 32 | 0x20 | Motor laeuft |
| 33 | 0x21 | Standlueftung ein/aus |
| 34 | 0x22 | Standheizung ein/aus |
| 35 | 0x23 | Energiesparmode aktiviert |
| 255 | 0xFF | unbekannter Fehlerort |

### `l` — Fehlerort, вариант IHKR46

Записей: **34** · метод: `c.a("IHKR46", code)` · объявлен в строке 17

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Frischluft/Umluftklappenmotor links |
| 1 | 0x01 | Frischluft/Umluftklappenmotor rechts |
| 2 | 0x02 | Luftverteilung Motor |
| 3 | 0x03 | Waermetauscherfuehler |
| 4 | 0x04 | Verdampferfuehler |
| 5 | 0x05 | Drucksensor |
| 6 | 0x06 | Luftverteilung Potentiometer |
| 7 | 0x07 | frei 0x07 |
| 8 | 0x08 | frei 0x08 |
| 9 | 0x09 | frei 0x09 |
| 10 | 0x0A | Gebläseendstufe oder Gebläsemotor |
| 11 | 0x0B | Sollwertsteller |
| 12 | 0x0C | Geblaesesteuerspannung |
| 13 | 0x0D | frei 0x0D |
| 14 | 0x0E | frei 0x0E |
| 15 | 0x0F | frei 0x0F |
| 16 | 0x10 | frei 0x10 |
| 17 | 0x11 | Relais Heckscheibenheizung |
| 18 | 0x12 | Wasserventil |
| 19 | 0x13 | frei 0x13 |
| 20 | 0x14 | frei 0x14 |
| 21 | 0x15 | Zusatzwasserpumpe |
| 22 | 0x16 | frei 0x16 |
| 23 | 0x17 | frei 0x17 |
| 24 | 0x18 | frei 0x18 |
| 25 | 0x19 | frei 0x19 |
| 26 | 0x1A | frei 0x1A |
| 27 | 0x1B | frei 0x1B |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | frei 0x1D |
| 30 | 0x1E | Luftverteilung Schalter |
| 50 | 0x32 | Falscher Klimakasten verbaut |
| 255 | 0xFF | Energiesparmode aktiviert |
| 51 | 0x33 | unbekannter Fehlerort |

### `m` — Fehlerort, вариант IHKS52

Записей: **21** · метод: `c.a("IHKS52", code)` · объявлен в строке 18

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Fussraumklappenmotor |
| 1 | 0x01 | Entfrostungsklappenmotor |
| 2 | 0x02 | Umluftklappenmotor |
| 3 | 0x03 | Belueftungsklappenmotor |
| 4 | 0x04 | Temperatur-Mischklappenmotor |
| 5 | 0x05 | Frischluftklappenmotor |
| 6 | 0x06 | Drucksensor |
| 7 | 0x07 | Verdampferfuehler |
| 8 | 0x08 | Klemme 30 |
| 9 | 0x09 | Versorgungsspannung Sensor |
| 10 | 0x0A | Programmwahl Schalter Potentiometer |
| 11 | 0x0B | Potentiometer Luftverteilung |
| 12 | 0x0C | Sollwertsteller |
| 13 | 0x0D | frei 0x0D |
| 14 | 0x0E | Relais Heckscheibenheizung |
| 15 | 0x0F | Relais Geblaese max |
| 16 | 0x10 | Zusatzwasserpumpe |
| 17 | 0x11 | Standheizung Sperrventil |
| 18 | 0x12 | frei 0x12 |
| 19 | 0x13 | frei 0x13 |
| 255 | 0xFF | unbekannter Fehlerort |

### `p` — Fehlerort, вариант IHKAR50

Записей: **12** · метод: `c.a("IHKAR50", code)` · объявлен в строке 21

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | Solarsensor Fehler |
| 2 | 0x02 | Innenraumtemperaturfuehler Fehler |
| 3 | 0x03 | Heizluft aus Fehler |
| 4 | 0x04 | Verteilung Fehler |
| 5 | 0x05 | Mischklappe Fehler |
| 6 | 0x06 | Geblaese (-) Fehler |
| 7 | 0x07 | Geblaese (+) Fehler |
| 8 | 0x08 | Absauggeraet Fehler |
| 9 | 0x09 | Luftverteilungsmotor Fehler |
| 10 | 0x0A | Mischklappenmotor Fehler |
| 254 | 0xFE | Energiesparmode aktiviert |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5754d` — Fehlerort, вариант IHKA38 2

Записей: **71** · метод: `c.a("IHKA38 2", code)` · объявлен в строке 9

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor links |
| 1 | 0x01 | Belueftungsklappenmotor rechts |
| 2 | 0x02 | Umluftklappenmotor |
| 3 | 0x03 | Entfrostungsklappenmotor |
| 4 | 0x04 | Fussraumklappenmotor links |
| 5 | 0x05 | Fussraumklappenmotor rechts |
| 6 | 0x06 | Schichtungsklappenmotor links |
| 7 | 0x07 | Schichtungsklappenmotor rechts |
| 8 | 0x08 | Fondraumklappenmotor |
| 9 | 0x09 | frei 0x09 |
| 10 | 0x0A | Frischluftklappenmotor |
| 11 | 0x0B | frei 0x0B |
| 12 | 0x0C | Innenraumtemperaturfuehler |
| 13 | 0x0D | Verdampferfuehler |
| 14 | 0x0E | Waermetauscherfuehler rechts |
| 15 | 0x0F | Waermetauscherfuehler links |
| 16 | 0x10 | frei 0x10 |
| 17 | 0x11 | frei 0x11 |
| 18 | 0x12 | frei 0x12 |
| 19 | 0x13 | frei 0x13 |
| 20 | 0x14 | Schichtungspotentiometer hinten |
| 21 | 0x15 | Schichtungspotentiometer vorne |
| 22 | 0x16 | Belueftungstemperaturfuehler rechts |
| 23 | 0x17 | Belueftungstemperaturfuehler links |
| 24 | 0x18 | frei 0x18 |
| 25 | 0x19 | frei 0x19 |
| 26 | 0x1A | frei 0x1A |
| 27 | 0x1B | frei 0x1B |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | frei 0x1D |
| 30 | 0x1E | frei 0x1E |
| 31 | 0x1F | frei 0x1F |
| 32 | 0x20 | frei 0x20 |
| 33 | 0x21 | frei 0x21 |
| 34 | 0x22 | frei 0x22 |
| 35 | 0x23 | frei 0x23 |
| 36 | 0x24 | frei 0x24 |
| 37 | 0x25 | frei 0x25 |
| 38 | 0x26 | frei 0x26 |
| 39 | 0x27 | frei 0x27 |
| 40 | 0x28 | frei 0x28 |
| 41 | 0x29 | Relais Zusatzluefter |
| 42 | 0x2A | Relais Frontscheibenheizung |
| 43 | 0x2B | Relais Heckscheibenheizung |
| 44 | 0x2C | Magnetkupplung Klimakompressor |
| 45 | 0x2D | Zusatzwasserpumpe |
| 46 | 0x2E | Wasserventil links |
| 47 | 0x2F | Wasserventil rechts |
| 48 | 0x30 | Standheizung Sperrventil |
| 49 | 0x31 | frei 0x31 |
| 50 | 0x32 | frei 0x32 |
| 51 | 0x33 | frei 0x33 |
| 52 | 0x34 | frei 0x34 |
| 53 | 0x35 | frei 0x35 |
| 54 | 0x36 | frei 0x36 |
| 55 | 0x37 | frei 0x37 |
| 56 | 0x38 | frei 0x38 |
| 57 | 0x39 | frei 0x39 |
| 58 | 0x3A | frei 0x3A |
| 59 | 0x3B | frei 0x3B |
| 60 | 0x3C | frei 0x3C |
| 61 | 0x3D | frei 0x3D |
| 62 | 0x3E | frei 0x3E |
| 63 | 0x3F | frei 0x3F |
| 64 | 0x40 | AUC Sensor |
| 65 | 0x41 | frei 0x41 |
| 66 | 0x42 | Geblaesesteuerspannung |
| 67 | 0x43 | frei 0x43 |
| 68 | 0x44 | frei 0x44 |
| 69 | 0x45 | frei 0x45 |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5755e` — Fehlerort, вариант IHKA38 3

Записей: **71** · метод: `c.a("IHKA38 3", code)` · объявлен в строке 10

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor links |
| 1 | 0x01 | Belueftungsklappenmotor rechts |
| 2 | 0x02 | Umluftklappenmotor |
| 3 | 0x03 | Entfrostungsklappenmotor |
| 4 | 0x04 | Fussraumklappenmotor links |
| 5 | 0x05 | Fussraumklappenmotor rechts |
| 6 | 0x06 | Schichtungsklappenmotor links |
| 7 | 0x07 | Schichtungsklappenmotor rechts |
| 8 | 0x08 | Fondraumklappenmotor |
| 9 | 0x09 | frei 0x09 |
| 10 | 0x0A | Frischluftklappenmotor |
| 11 | 0x0B | frei 0x0B |
| 12 | 0x0C | Innenraumtemperaturfuehler |
| 13 | 0x0D | Verdampferfuehler |
| 14 | 0x0E | Waermetauscherfuehler rechts |
| 15 | 0x0F | Waermetauscherfuehler links |
| 16 | 0x10 | frei 0x10 |
| 17 | 0x11 | Drucksensor |
| 18 | 0x12 | frei 0x12 |
| 19 | 0x13 | Solarsensor rechts |
| 20 | 0x14 | Schichtungspotentiometer hinten |
| 21 | 0x15 | Schichtungspotentiometer vorne |
| 22 | 0x16 | Belueftungstemperaturfuehler rechts |
| 23 | 0x17 | Belueftungstemperaturfuehler links |
| 24 | 0x18 | frei 0x18 |
| 25 | 0x19 | frei 0x19 |
| 26 | 0x1A | frei 0x1A |
| 27 | 0x1B | Solarsensor links |
| 28 | 0x1C | frei 0x1C |
| 29 | 0x1D | frei 0x1D |
| 30 | 0x1E | frei 0x1E |
| 31 | 0x1F | frei 0x1F |
| 32 | 0x20 | Zuheizer |
| 33 | 0x21 | Standheizung Unterspannung |
| 34 | 0x22 | Standheizung Stoerung |
| 35 | 0x23 | frei 0x23 |
| 36 | 0x24 | frei 0x24 |
| 37 | 0x25 | frei 0x25 |
| 38 | 0x26 | frei 0x26 |
| 39 | 0x27 | frei 0x27 |
| 40 | 0x28 | frei 0x28 |
| 41 | 0x29 | Relais Zusatzluefter |
| 42 | 0x2A | Relais Frontscheibenheizung |
| 43 | 0x2B | Relais Heckscheibenheizung |
| 44 | 0x2C | Magnetkupplung Klimakompressor |
| 45 | 0x2D | Zusatzwasserpumpe |
| 46 | 0x2E | Wasserventil links |
| 47 | 0x2F | Wasserventil rechts |
| 48 | 0x30 | Standheizung Sperrventil |
| 49 | 0x31 | frei 0x31 |
| 50 | 0x32 | frei 0x32 |
| 51 | 0x33 | frei 0x33 |
| 52 | 0x34 | frei 0x34 |
| 53 | 0x35 | frei 0x35 |
| 54 | 0x36 | frei 0x36 |
| 55 | 0x37 | frei 0x37 |
| 56 | 0x38 | frei 0x38 |
| 57 | 0x39 | frei 0x39 |
| 58 | 0x3A | frei 0x3A |
| 59 | 0x3B | frei 0x3B |
| 60 | 0x3C | frei 0x3C |
| 61 | 0x3D | frei 0x3D |
| 62 | 0x3E | frei 0x3E |
| 63 | 0x3F | frei 0x3F |
| 64 | 0x40 | AUC Sensor |
| 65 | 0x41 | frei 0x41 |
| 66 | 0x42 | Geblaesesteuerspannung |
| 67 | 0x43 | frei 0x43 |
| 68 | 0x44 | frei 0x44 |
| 69 | 0x45 | frei 0x45 |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5757g` — Fehlerort, вариант IHKA39 5

Записей: **54** · метод: `c.a("IHKA39 5", code)` · объявлен в строке 12

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor |
| 1 | 0x01 | Staudruckklappenmotor |
| 2 | 0x02 | Fussraumklappenmotor |
| 3 | 0x03 | Entfrostungsklappenmotor |
| 4 | 0x04 | Fondraumklappenmotor |
| 5 | 0x05 | Frischluft/Umluftklappenmotor |
| 6 | 0x06 | Reserve-Motor |
| 7 | 0x07 | Geblaesesteuerspannung |
| 8 | 0x08 | Innenraumtemperaturfuehler im Bedienteil |
| 9 | 0x09 | Phototransistor im Bedienteil |
| 10 | 0x0A | AUC Sensor |
| 11 | 0x0B | Waermetauscherfuehler rechts |
| 12 | 0x0C | Latentwaermespeicher Temperaturfuehler |
| 13 | 0x0D | Beschlagsensor |
| 14 | 0x0E | Fondraumpotentiometer |
| 15 | 0x0F | Fondgeblaese |
| 16 | 0x10 | Klemme 30 |
| 17 | 0x11 | Solarsensor rechts |
| 18 | 0x12 | Verdampferfuehler |
| 19 | 0x13 | Waermetauscherfuehler links |
| 20 | 0x14 | Solarsensor links |
| 21 | 0x15 | Drucksensor |
| 22 | 0x16 | Versorgungsspannung Fondraumpotentiometer |
| 23 | 0x17 | AUC Heizung |
| 24 | 0x18 | Relais Zusatzluefter |
| 25 | 0x19 | Relais Spritzduesenheizung |
| 26 | 0x1A | Relais Heckscheibenheizung |
| 27 | 0x1B | Magnetkupplung Klimakompressor |
| 28 | 0x1C | frei 28 |
| 29 | 0x1D | frei 29 |
| 30 | 0x1E | Zusatzwasserpumpe |
| 31 | 0x1F | Wasserventil links |
| 32 | 0x20 | Wasserventil rechts |
| 33 | 0x21 | Standheizung Sperrventil, Latentwaermespeicher Umschaltventil |
| 34 | 0x22 | frei 34 |
| 35 | 0x23 | Geblaesesteuerspannung |
| 36 | 0x24 | Stellgroesse Y links |
| 37 | 0x25 | Stellgroesse Y rechts |
| 38 | 0x26 | Waermetauschersolltemperatur links |
| 39 | 0x27 | Waermetauschersolltemperatur rechts |
| 39 | 0x27 | Aussentemperatur |
| 41 | 0x29 | Fahrzeuggeschwindigkeit |
| 42 | 0x2A | Kuehlwassertemperatur |
| 43 | 0x2B | Motordrehzahl |
| 44 | 0x2C | Klemme 58g |
| 45 | 0x2D | LCD Hinterleuchtung |
| 46 | 0x2E | Latentwaermespeicher Absperrventil |
| 47 | 0x2F | Motor laeuft |
| 48 | 0x30 | Standlueftung ein/aus |
| 49 | 0x31 | Standheizung ein/aus |
| 50 | 0x32 | Zuheizer |
| 51 | 0x33 | Innenfuehlergeblaese |
| 52 | 0x34 | Energiesparmode aktiviert |
| 53 | 0x35 | unbekannter Fehlerort |

### `k` — Fehlerort, вариант IHKA46 3

Записей: **23** · метод: `c.a("IHKA46 3", code)` · объявлен в строке 16

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor |
| 1 | 0x01 | Entfrostungsklappenmotor |
| 2 | 0x02 | Fussraumklappenmotor |
| 3 | 0x03 | Frischluft/Umluftklappenmotor links |
| 4 | 0x04 | Frischluft/Umluftklappenmotor rechts |
| 5 | 0x05 | Falsches Klimageraet IHKR |
| 6 | 0x06 | Drucksensor, AUC Versorgung |
| 11 | 0x0B | Verdampferfuehler |
| 13 | 0x0D | Waermetauscherfuehler |
| 18 | 0x12 | Innenraumtemperaturfuehler |
| 23 | 0x17 | Relais Heckscheibenheizung |
| 24 | 0x18 | Zuheizer Relais |
| 25 | 0x19 | Zusatzwasserpumpe |
| 26 | 0x1A | Wasserventil |
| 27 | 0x1B | Geblaesesteuerspannung |
| 28 | 0x1C | Innenfuehlergeblaese |
| 29 | 0x1D | Kommunikation mit dem Zuheizer |
| 30 | 0x1E | AUC Sensor |
| 31 | 0x1F | Drucksensor |
| 32 | 0x20 | AUC Heizung |
| 33 | 0x21 | Solarsensor |
| 255 | 0xFF | Energiesparmode aktiv |
| 34 | 0x22 | unbekannter Fehlerort |

### `q` — Fehlerort, вариант IHKAR50R

Записей: **12** · метод: `c.a("IHKAR50R", code)` · объявлен в строке 22

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Waermetauscherfuehler |
| 1 | 0x01 | RMP Motor Temperaturmischklappe |
| 4 | 0x04 | Solarsensor |
| 6 | 0x06 | RMP Motor Luftverteilungsklappe |
| 7 | 0x07 | Innenraumtemperaturfuehler |
| 8 | 0x08 | Versorgungsspannung RMP |
| 9 | 0x09 | Geblaesesteuerspannung |
| 10 | 0x0A | Innenfuehlergeblaese |
| 11 | 0x0B | Motor Luftverteilungsklappe |
| 12 | 0x0C | Motor Temperaturmischklappe |
| 99 | 0x63 | Energiesparmode aktiv |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5751a` — Fehlerort, вариант ATC40

Записей: **10** · метод: `c.a("ATC40", code)` · объявлен в строке 6

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 17 | 0x11 | Innenraumtemperaturfuehler |
| 18 | 0x12 | Aussentemperatur |
| 19 | 0x13 | Verdampferfuehler |
| 20 | 0x14 | Waermetauscherfuehler |
| 33 | 0x21 | Solarsensor links |
| 34 | 0x22 | Solarsensor rechts |
| 49 | 0x31 | Temperatur-Mischklappenmotor oder Potentiometer links |
| 50 | 0x32 | Temperatur-Mischklappenmotor oder Potentiometer rechts |
| 51 | 0x33 | Luftverteilungsklappenmotor oder Potentiometer |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5758h` — Fehlerort, вариант IHR39

Записей: **19** · метод: `c.a("IHR39", code)` · объявлен в строке 13

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 11 | 0x0B | Frischluftklappenmotor |
| 13 | 0x0D | Sollwertsteller links |
| 14 | 0x0E | Sollwertsteller rechts |
| 16 | 0x10 | Waermetauscherfuehler links |
| 17 | 0x11 | Waermetauscherfuehler rechts |
| 32 | 0x20 | Fussraumtemperaturfuehler links |
| 33 | 0x21 | Fussraumtemperaturfuehler rechts |
| 36 | 0x24 | Heckscheibenheizung Taste mit LED |
| 38 | 0x26 | Umluft Taste mit LED |
| 42 | 0x2A | Relais Spritzduesenheizung |
| 43 | 0x2B | Relais Heckscheibenheizung |
| 45 | 0x2D | Zusatzwasserpumpe |
| 46 | 0x2E | Wasserventil links |
| 47 | 0x2F | Wasserventil rechts |
| 48 | 0x30 | Standheizung Sperrventil, Latentwaermespeicher Umschaltventil |
| 49 | 0x31 | Standheizung Weckleitung, Latentwaermespeicher Geblaeserelais |
| 50 | 0x32 | Latentwaermespeicher Temperaturfuehler |
| 51 | 0x33 | Latentwaermespeicher Absperrventil |
| 255 | 0xFF | unbekannter Fehlerort |

### `n` — Fehlerort — НЕ ИСПОЛЬЗУЕТСЯ (переключатель не ссылается)

Записей: **23** · метод: `нет вызовов` · объявлен в строке 19

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Belueftungsklappenmotor |
| 1 | 0x01 | Entfrostungsklappenmotor |
| 2 | 0x02 | Fussraumklappenmotor |
| 3 | 0x03 | Frischluft/Umluftklappenmotor links |
| 4 | 0x04 | Frischluft/Umluftklappenmotor rechts |
| 5 | 0x05 | Falsches Klimageraet IHKR |
| 6 | 0x06 | Drucksensor, AUC Versorgung |
| 11 | 0x0B | Verdampferfuehler |
| 13 | 0x0D | Waermetauscherfuehler |
| 18 | 0x12 | Innenraumtemperaturfuehler |
| 23 | 0x17 | Relais Heckscheibenheizung |
| 24 | 0x18 | Zuheizer Relais |
| 25 | 0x19 | Zusatzwasserpumpe |
| 26 | 0x1A | Wasserventil |
| 27 | 0x1B | Geblaesesteuerspannung |
| 28 | 0x1C | Innenfuehlergeblaese |
| 29 | 0x1D | Kommunikation mit dem Zuheizer |
| 30 | 0x1E | AUC Sensor |
| 31 | 0x1F | Drucksensor |
| 32 | 0x20 | AUC Heizung |
| 33 | 0x21 | Solarsensor |
| 255 | 0xFF | Energiesparmode aktiv |
| 34 | 0x22 | unbekannter Fehlerort |

### `r` — Fehlerart (битовая маска)

Записей: **8** · метод: `c.b(int)` · объявлен в строке 23

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | -- |
| 1 | 0x01 | Kurzschluss gegen U-Batt |
| 2 | 0x02 | Kurzschluss gegen Masse |
| 4 | 0x04 | Leitungsunterbrechung |
| 8 | 0x08 | unplausibler Wert, ungueltiger Arbeitsbereich |
| 64 | 0x40 | Fehler momentan vorhanden |
| 128 | 0x80 | sporadischer Fehler |
| 255 | 0xFF | unbekannte Fehlerart |

## LCM / LSZ (свет, адрес 0xD0)

Источник: `r1/b/d.java`

### `f5760a` — Fehlerort LCM (варианты LCM, LCM A..IV, LME38)

Записей: **95** · метод: `d.a(int)` · объявлен в строке 6

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 10 | 0x0A | RAM-Fehler des Mikro-Prozessors |
| 11 | 0x0B | ROM-Fehler des Mikro-Prozessors |
| 12 | 0x0C | EEPROM-Fehler des Mikro-Prozessors |
| 13 | 0x0D | redundante Eingaenge melden Widerspruch |
| 14 | 0x0E | PowerMOS-Statusleitung 1 staendig aktiv |
| 15 | 0x0F | PowerMOS-Statusleitung 2 staendig aktiv |
| 16 | 0x10 | PowerMOS-Statusleitung 3 staendig aktiv |
| 17 | 0x11 | Reserve Block 1 |
| 20 | 0x14 | Bremslichtschalter, Leitung offen |
| 21 | 0x15 | Bremslichtschalter, Kurzschluss gegen Masse |
| 22 | 0x16 | LWR-Potentiometer offen |
| 23 | 0x17 | Dimmer-Potentiometer offen |
| 24 | 0x18 | Verbindung zum AHM ist gestoert |
| 25 | 0x19 | BLK-Schalter / Leitung, Kurzschluss gegen Masse |
| 26 | 0x1A | FL-/LH-Schalter, Kurzschluss gegen Masse |
| 27 | 0x1B | Reserve Block 2 |
| 28 | 0x1C | Reserve Block 2 |
| 29 | 0x1D | Reserve Block 2 |
| 30 | 0x1E | Fehler am Treiberbaustein LWR |
| 31 | 0x1F | Ansteuerung Q21/Q22 LWR |
| 32 | 0x20 | Ansteuerung Q11/Q12 LWR |
| 33 | 0x21 | Reserve Block 3 |
| 40 | 0x28 | thermischer Oelsensor defekt |
| 41 | 0x29 | Reserve Block 4 |
| 42 | 0x2A | Reserve Block 4 |
| 50 | 0x32 | eine Klemme 30 fehlt |
| 51 | 0x33 | Klemme R fehlt |
| 52 | 0x34 | Klemme 15 fehlt |
| 53 | 0x35 | Reserve Block 5 |
| 54 | 0x36 | Reserve Block 5 |
| 60 | 0x3C | Fehler Kommunikation mit Regen/Licht - Sensor |
| 61 | 0x3D | Energiesparmode aktiv |
| 62 | 0x3E | Fehler ALC Steuergerät |
| 63 | 0x3F | Reserve Block 6 |
| 64 | 0x40 | Reserve Block 6 |
| 70 | 0x46 | sporadischer Fehler beim Ansteuern des LWR-Treibers |
| 71 | 0x47 | Reserve Block 7 |
| 72 | 0x48 | Reserve Block 7 |
| 73 | 0x49 | Reserve Block 7 |
| 80 | 0x50 | EEPROM CCM |
| 81 | 0x51 | Panzertuer offen |
| 82 | 0x52 | Bremsfluessigkeit pruefen |
| 83 | 0x53 | Oeldruck Motor |
| 84 | 0x54 | Kuehlwassertemperatur |
| 85 | 0x55 | Katalysator zu heiss |
| 86 | 0x56 | Einspritzanlage |
| 87 | 0x57 | Niveauregulierung |
| 88 | 0x58 | Motornotprogramm |
| 89 | 0x59 | Getriebenotprogramm |
| 90 | 0x5A | Bremsbelaege |
| 91 | 0x5B | Waschwasserstand |
| 92 | 0x5C | Luftanlage pruefen |
| 93 | 0x5D | Feuerloeschanlage pruefen |
| 94 | 0x5E | Funkschluessel-Batterie |
| 95 | 0x5F | Kuehlwasser pruefen |
| 96 | 0x60 | Oelstand Motor, TOG |
| 97 | 0x61 | Reifen defekt |
| 98 | 0x62 | SBE-MRS-Fehler |
| 99 | 0x63 | Getriebe ueberhitzt |
| 100 | 0x64 | Reserve Block 9 |
| 101 | 0x65 | Reserve Block 9 |
| 102 | 0x66 | Reserve Block 9 |
| 103 | 0x67 | Reserve Block 9 |
| 104 | 0x68 | Reserve Block 9 |
| 105 | 0x69 | Reserve Block 9 |
| 106 | 0x6A | Reserve Block 9 |
| 107 | 0x6B | Reserve Block 9 |
| 108 | 0x6C | Reserve Block 9 |
| 109 | 0x6D | Reserve Block 9 |
| 110 | 0x6E | Reserve Block A |
| 120 | 0x78 | Abblendlicht links defekt |
| 121 | 0x79 | Abblendlicht rechts defekt |
| 122 | 0x7A | Standlicht vorne links defekt |
| 123 | 0x7B | Standlicht vorne rechts defekt |
| 124 | 0x7C | Blinker vorne links defekt |
| 125 | 0x7D | Blinker vorne rechts defekt |
| 126 | 0x7E | Nebelscheinwerfer rechts defekt |
| 127 | 0x7F | Nebelscheinwerfer links defekt |
| 128 | 0x80 | Fernlicht links defekt |
| 129 | 0x81 | Fernlicht rechts defekt |
| 140 | 0x8C | Ruecklicht links defekt |
| 141 | 0x8D | Ruecklicht rechts defekt |
| 142 | 0x8E | Ruecklicht innen links defekt |
| 143 | 0x8F | Ruecklicht innen rechts defekt |
| 144 | 0x90 | Blinker hinten links defekt |
| 145 | 0x91 | Blinker hinten rechts defekt |
| 146 | 0x92 | Bremslicht links defekt |
| 147 | 0x93 | Bremslicht rechts defekt |
| 148 | 0x94 | Nebelschlusslicht links defekt |
| 149 | 0x95 | Nebelschlusslicht rechts defekt |
| 150 | 0x96 | Rueckfahrscheinwerfer links defekt |
| 151 | 0x97 | Rueckfahrscheinwerfer rechts defekt |
| 152 | 0x98 | Bremslicht mitte defekt |
| 153 | 0x99 | Kennzeichenlicht defekt |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5761b` — Fehlerort LSZ (варианты LSZ / LSZ 2)

Записей: **65** · метод: `d.d(int)` · объявлен в строке 7

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 10 | 0x0A | RAM-Fehler des Mikro-Prozessors |
| 11 | 0x0B | ROM-Fehler des Mikro-Prozessors |
| 12 | 0x0C | EEPROM-Fehler des Mikro-Prozessors |
| 13 | 0x0D | Diagnose-Leitung U12/2 defekt |
| 14 | 0x0E | Diagnose-Leitung U12/1 defekt |
| 15 | 0x0F | Diagnose-Leitung U11/2 defekt |
| 16 | 0x10 | Kl. 30 A fehlerhaft |
| 17 | 0x11 | Kl. 30 B fehlerhaft |
| 18 | 0x12 | Diagnose-Leitung U11/1 defekt |
| 19 | 0x13 | Diagnose-Leitung U10 defekt |
| 20 | 0x14 | Leitung Bremslichtschalter, Unterbrechung |
| 21 | 0x15 | Leitung Bremslichtschalter, Kurzschluss gegen Masse |
| 22 | 0x16 | Leitung / Schalter Blinker, Kurzschluss gegen Masse |
| 23 | 0x17 | Leitung / Schalter Fernlicht/Lichthupe, Kurzschluss gegen Masse |
| 24 | 0x18 | Verbindung zum AHM ist gestoert |
| 25 | 0x19 | Abblendlichtschalter- Eingaenge widerspruechlich |
| 26 | 0x1A | Reserve Block 2 |
| 27 | 0x1B | Reserve Block 2 |
| 30 | 0x1E | Steuergeraetefehler im LWR-Teil |
| 31 | 0x1F | Spulen Schrittmotoren defekt |
| 32 | 0x20 | Reserve Block 3 |
| 33 | 0x21 | LWR, vorderer Beladungssensor Unterbrechung |
| 34 | 0x22 | LWR, vorderer Beladungssensor Kurzschluss nach Masse |
| 35 | 0x23 | LWR, hinterer Beladungssensor Unterbrechung |
| 36 | 0x24 | LWR, hinterer Beladungssensor Kurzschluss nach Masse |
| 37 | 0x25 | Reserve Block 3 |
| 40 | 0x28 | Klemme R fehlt |
| 41 | 0x29 | Klemme 15 fehlt |
| 42 | 0x2A | LWR-Poti defekt |
| 43 | 0x2B | Dimmer-Poti defekt |
| 44 | 0x2C | Reserve Block 4 |
| 45 | 0x2D | Reserve Block 4 |
| 46 | 0x2E | Reserve Block 4 |
| 47 | 0x2F | Reserve Block 4 |
| 50 | 0x32 | Bremslicht Mitte defekt |
| 51 | 0x33 | Positionslicht rechts vorn defekt |
| 52 | 0x34 | Bremslicht (E46/5 > 09/01: Schlusslicht) links defekt |
| 53 | 0x35 | Bremslicht (E46/5 > 09/01: Schlusslicht) rechts defekt |
| 54 | 0x36 | Blinker links vorn defekt |
| 55 | 0x37 | Blinker rechts vorn defekt |
| 56 | 0x38 | Positionslicht links vorn defekt |
| 57 | 0x39 | Fernlicht  (E85 > 01/06: Positionslicht vorn) links defekt |
| 58 | 0x3A | Fernlicht  (E85 > 01/06: Positionslicht vorn) rechts defekt |
| 59 | 0x3B | Schlusslicht (E46/5 > 09/01: Bremslicht) links defekt |
| 60 | 0x3C | Kennzeichenlicht defekt |
| 61 | 0x3D | Schlusslicht (E46/5 > 09/01: Bremslicht) rechts defekt |
| 62 | 0x3E | Nebelschlusslicht (E46/4 > 09/01: Schlusslicht 2 links,  E85US > 01/06: zweistufiges Bremslicht links) defekt |
| 63 | 0x3F | Blinker links hinten defekt |
| 64 | 0x40 | Blinker rechts hinten defekt |
| 65 | 0x41 | Abblendlicht rechts defekt |
| 66 | 0x42 | Abblendlicht links defekt |
| 67 | 0x43 | Zusatzblinker links defekt |
| 68 | 0x44 | Zusatzblinker rechts defekt |
| 69 | 0x45 | Schlusslicht 2 (E85: Blinker vorn) rechts defekt |
| 70 | 0x46 | Schlusslicht 3 (E85: Blinker vorn) links defekt |
| 71 | 0x47 | Schlusslicht 3 (E85 > 01/06: zweistufiges Bremslicht) rechts defekt |
| 72 | 0x48 | ein Scheinwerfer nicht aktiviert wegen Blendgefahr durch Kurvenlicht |
| 73 | 0x49 | Reserve Block 7 |
| 74 | 0x4A | Anhaenger, Blinker links defekt |
| 75 | 0x4B | Anhaenger, Blinker rechts defekt |
| 76 | 0x4C | Reserve Block 7 |
| 77 | 0x4D | Reserve Block 7 |
| 80 | 0x50 | sporadischer Fehler bei Ansteuerung LWR-Treiber |
| 81 | 0x51 | FWT-Mode |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5762c` — Fehlerort/сообщения варианта LME38

Записей: **9** · метод: `d.c(int)` · объявлен в строке 8

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Bremslichtschalter defekt |
| 1 | 0x01 | Leitung Dimmerpoti, Unterbrechung |
| 2 | 0x02 | Klemme 15 |
| 3 | 0x03 | Klemme 30, A oder B fehlt |
| 4 | 0x04 | Kommunikation Anhaengermodul unterbrochen |
| 5 | 0x05 | LM-interner Datenbus defekt |
| 6 | 0x06 | LM-interne Schalterabfrageschaltung defekt |
| 7 | 0x07 | LM-interne Versorgungsspannung fehlerhaft |
| 255 | 0xFF | unbekannte Fehlerart |

### `f5763d` — Статус: бит 0x20 второго байта

Записей: **2** · метод: `d.b(int)` · объявлен в строке 9

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Fehler momentan nicht vorhanden |
| 32 | 0x20 | Fehler momentan vorhanden |

## PDC (парктроник, адрес 0x60)

Источник: `r1/b/e.java`

### `f5764a` — Fehlerort, вариант PDCE38 (DiagIndex 0)

Записей: **14** · метод: `e.d(int)` · объявлен в строке 6

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | Wandler vorne Mitte rechts |
| 2 | 0x02 | Wandler vorne Mitte links |
| 4 | 0x04 | Wandler vorne rechts |
| 5 | 0x05 | Weggeber |
| 6 | 0x06 | Wandler vorne links |
| 8 | 0x08 | Wandler hinten Mitte rechts |
| 9 | 0x09 | Tongeber vorne |
| 10 | 0x0A | Wandler hinten Mitte links |
| 12 | 0x0C | Wandler hinten rechts |
| 13 | 0x0D | Wandler hinten links |
| 19 | 0x13 | Taste |
| 21 | 0x15 | Tongeber hinten |
| 22 | 0x16 | Kontrollsignal |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5765b` — Fehlerort-индекс, вариант PDCACT (DiagIndex != 0)

Записей: **19** · метод: `e.a(int)/e.g()` · объявлен в строке 7

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 16 | 0x10 | Wandler hinten links |
| 17 | 0x11 | Wandler hinten rechts |
| 18 | 0x12 | Wandler hinten Mitte links |
| 19 | 0x13 | Wandler hinten Mitte rechts |
| 20 | 0x14 | Wandler vorne links |
| 21 | 0x15 | Wandler vorne rechts |
| 22 | 0x16 | Wandler vorne Mitte links |
| 23 | 0x17 | Wandler vorne Mitte rechts |
| 24 | 0x18 | Spannung Wandler allgemein |
| 32 | 0x20 | Tongeber hinten aus |
| 33 | 0x21 | Tongeber hinten ein |
| 34 | 0x22 | Tongeber vorne aus |
| 35 | 0x23 | Tongeber vorne ein |
| 36 | 0x24 | Funktionsanzeige aus |
| 37 | 0x25 | Funktionsanzeige ein |
| 38 | 0x26 | Weggeber |
| 39 | 0x27 | Taste |
| 40 | 0x28 | Mikrocomputer |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5766c` — Fehlerart (вариант PDCE38)

Записей: **14** · метод: `e.e(int)` · объявлен в строке 8

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | -- |
| 2 | 0x02 | Wandlerleitung: Kurzschluss gegen Masse |
| 3 | 0x03 | Leitungsunterbrechung |
| 4 | 0x04 | Ausschwingfehler (Wandler schwingt zu lange nach) |
| 5 | 0x05 | Schirm: Kurzschluss gegen Masse |
| 6 | 0x06 | Kurzschluss Schirm Wandlerleitung |
| 7 | 0x07 | Fehler momentan vorhanden |
| 8 | 0x08 | sporadischer Fehler |
| 16 | 0x10 | Kurzschluss gegen U-Batt |
| 32 | 0x20 | Kurzschluss gegen Masse |
| 48 | 0x30 | Leitungsunterbrechung |
| 112 | 0x70 | Fehler momentan vorhanden |
| 128 | 0x80 | sporadischer Fehler |
| 255 | 0xFF | -- |

### `f5767d` — Fehlerart (вариант PDCACT)

Записей: **18** · метод: `e.b(int)` · объявлен в строке 9

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | -- |
| 1 | 0x01 | Kurzschluss Datenleitung gegen U-Batt |
| 2 | 0x02 | Kurzschluss Versorgungs-/Datenleitung gegen Masse |
| 3 | 0x03 | Leitungsunterbrechung |
| 4 | 0x04 | Ausschwingfehler |
| 5 | 0x05 | Fehler momentan vorhanden |
| 6 | 0x06 | sporadischer Fehler |
| 7 | 0x07 | Kurzschluss gegen U-Batt |
| 8 | 0x08 | Kurzschluss gegen Masse |
| 9 | 0x09 | Leitungsunterbrechung |
| 10 | 0x0A | Fehler momentan vorhanden |
| 11 | 0x0B | sporadischer Fehler |
| 12 | 0x0C | Fehler im RAM |
| 13 | 0x0D | Fehler Checksumme ROM |
| 14 | 0x0E | Fehler Checksumme EEPROM |
| 15 | 0x0F | Fehler momentan vorhanden |
| 16 | 0x10 | sporadischer Fehler |
| 255 | 0xFF | -- |

## DSP (цифровой усилитель, адрес 0x6A)

Источник: `r1/b/a.java`

### `f5739a` — Ошибки шины/связи DSP (DiagIndex 1)

Записей: **5** · метод: `a.c(int)` · объявлен в строке 6

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | I-BUS-Kollision |
| 2 | 0x02 | kein polling des DSP |
| 4 | 0x04 | kein I-BUS Echo am DSP |
| 5 | 0x05 | unbekannten Diagnosebefehl erhalten |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5740b` — Fehlerort, вариант TOP DSP (DiagIndex 3)

Записей: **14** · метод: `a.e(int)` · объявлен в строке 7

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | Fehler DSP_1 |
| 2 | 0x02 | Fehler DSP_2 |
| 3 | 0x03 | Fehler externes RAM |
| 4 | 0x04 | Checksummenfehler Controller-Flash |
| 5 | 0x05 | Checksummenfehler im internen EEPROM |
| 6 | 0x06 | Checksummenfehler im externen EEPROM (Lear) |
| 7 | 0x07 | Checksummenfehler im externen EEPROM (BMW) |
| 8 | 0x08 | Initialisierungsfehler AK-Receiver |
| 9 | 0x09 | Uebertemperatur InRoom1 - Subwooferabschaltung |
| 16 | 0x10 | Uebertemperatur InRoom2 - Endstufenabschaltung |
| 17 | 0x11 | Uebertemperatur Schaltnetzteil - Subwooferabschaltung |
| 18 | 0x12 | Unterspannung Klemme 30 bei Selbsttest erkannt |
| 19 | 0x13 | Unterspannung Radio ein bei Selbsttest erkannt |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5741c` — Fehlerort, варианты DSP2 R / TOP DSP2 (DiagIndex 4 и 6)

Записей: **13** · метод: `a.b(int)` · объявлен в строке 8

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | Fehler DSP_1 |
| 2 | 0x02 | Fehler DSP_2 |
| 3 | 0x03 | Fehler externes RAM |
| 4 | 0x04 | Checksummenfehler Controller-Flash |
| 5 | 0x05 | Checksummenfehler im internen EEPROM |
| 6 | 0x06 | Checksummenfehler im externen EEPROM (Lear) |
| 7 | 0x07 | Checksummenfehler im externen EEPROM (BMW) |
| 8 | 0x08 | Initialisierungsfehler AK-Receiver |
| 9 | 0x09 | Uebertemperatur 1 - Subwooferabschaltung |
| 16 | 0x10 | Uebertemperatur 2 - Notabschaltung |
| 18 | 0x12 | Unterspannung Klemme 30 bei Selbsttest erkannt |
| 19 | 0x13 | Unterspannung Radio ein bei Selbsttest erkannt |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5742d` — Fehlerort, прочие варианты (DiagIndex 0,2,5,7+)

Записей: **12** · метод: `a.a(int)` · объявлен в строке 9

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 1 | 0x01 | Fehler DSP Funktion links |
| 2 | 0x02 | Fehler DSP Funktion rechts |
| 3 | 0x03 | Fehler externes RAM links |
| 4 | 0x04 | Fehler externes RAM rechts |
| 5 | 0x05 | DSP konnte nicht initialisiert werden |
| 6 | 0x06 | Unterspannung Klemme 30 bei Selbsttest erkannt |
| 7 | 0x07 | Unterspannung Radio ein bei Selbsttest erkannt |
| 8 | 0x08 | Uebertemperatur SW-Kanal abgeschaltet |
| 9 | 0x09 | Checksummenfehler im internen EEPROM (UTL) |
| 16 | 0x10 | Checksummenfehler im externen EEPROM (UTL) |
| 17 | 0x11 | Checksummenfehler im externen EEPROM (BMW) |
| 255 | 0xFF | unbekannter Fehlerort |

### `f5743e` — Статус: бит 0x20 второго байта

Записей: **2** · метод: `a.d(int)` · объявлен в строке 10

| Код (dec) | Код (hex) | Текст в приложении |
|---|---|---|
| 0 | 0x00 | Fehler momentan nicht vorhanden |
| 32 | 0x20 | Fehler momentan vorhanden |

