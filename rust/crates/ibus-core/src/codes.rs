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
//! Всего 1545 записей в 38 таблицах.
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
    Module { name: "GM", addr: 0x00, title: "Grundmodul — базовый модуль кузова" },
    Module { name: "IHKA", addr: 0x5B, title: "отопитель и кондиционер" },
    Module { name: "PDC", addr: 0x60, title: "парктроник" },
    Module { name: "DSP", addr: 0x6A, title: "цифровой усилитель" },
    Module { name: "LCM", addr: 0xD0, title: "модуль света" },
];

/// Полная таблица кодов: 1545 записей, порядок — как в дампе приложения.
pub static CODES: &[Dtc] = &[
    // GM / BC1RD — Fehlerort, вариант BC1RD, массив `f5750g`
    Dtc { code: "GM/BC1RD/0x00", module: "GM", addr: 0x00, variant: "BC1RD", dec: 0, hex: "0x00", table: "f5750g", de: "Interner Fehler: interne Spannung", ru: "Внутренняя неисправность: внутреннее напряжение" },
    Dtc { code: "GM/BC1RD/0x01", module: "GM", addr: 0x00, variant: "BC1RD", dec: 1, hex: "0x01", table: "f5750g", de: "Wischer: Sicherung fuer Pumpe, Innenlicht, Verbraucherabschaltung", ru: "Стеклоочиститель: предохранитель насоса, освещения салона и отключения потребителей" },
    Dtc { code: "GM/BC1RD/0x02", module: "GM", addr: 0x00, variant: "BC1RD", dec: 2, hex: "0x02", table: "f5750g", de: "Zentralverriegelung: Sicherung", ru: "Центральный замок: предохранитель" },
    Dtc { code: "GM/BC1RD/0x03", module: "GM", addr: 0x00, variant: "BC1RD", dec: 3, hex: "0x03", table: "f5750g", de: "Zentralverriegelung: Crash-Eingang dauernd aktiv/Crash-Sensor ausgelöst", ru: "Центральный замок: вход сигнала удара постоянно активен, датчик удара сработал" },
    Dtc { code: "GM/BC1RD/0x04", module: "GM", addr: 0x00, variant: "BC1RD", dec: 4, hex: "0x04", table: "f5750g", de: "Energiesparmode gesetzt", ru: "Режим энергосбережения установлен" },
    Dtc { code: "GM/BC1RD/0x05", module: "GM", addr: 0x00, variant: "BC1RD", dec: 5, hex: "0x05", table: "f5750g", de: "BC1rd Kodierung im Anlieferzustand", ru: "BC1rd: кодирование в заводском состоянии" },
    Dtc { code: "GM/BC1RD/0x06", module: "GM", addr: 0x00, variant: "BC1RD", dec: 6, hex: "0x06", table: "f5750g", de: "Diebstahlwarnanlage: Sirene Kurzschluss gegen U-Batt", ru: "Сирена: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x07", module: "GM", addr: 0x00, variant: "BC1RD", dec: 7, hex: "0x07", table: "f5750g", de: "Diebstahlwarnanlage: STDWA Kurzschluss gegen U-Batt", ru: "Линия STDWA: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x08", module: "GM", addr: 0x00, variant: "BC1RD", dec: 8, hex: "0x08", table: "f5750g", de: "Fensterheber: Sicherung", ru: "Стеклоподъёмники: предохранитель" },
    Dtc { code: "GM/BC1RD/0x09", module: "GM", addr: 0x00, variant: "BC1RD", dec: 9, hex: "0x09", table: "f5750g", de: "Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrertuer", ru: "Стеклоподъёмник двери водителя: обрыв электромотора или реле" },
    Dtc { code: "GM/BC1RD/0x0A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 10, hex: "0x0A", table: "f5750g", de: "Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: обрыв электромотора или реле" },
    Dtc { code: "GM/BC1RD/0x0B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 11, hex: "0x0B", table: "f5750g", de: "Fensterheber: Unterbrechung Elektro-Motor oder Relais Fahrerseite hinten", ru: "Задний левый стеклоподъёмник: обрыв электромотора или реле" },
    Dtc { code: "GM/BC1RD/0x0C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 12, hex: "0x0C", table: "f5750g", de: "Fensterheber: Unterbrechung Elektro-Motor oder Relais Beifahrerseite hinten", ru: "Задний правый стеклоподъёмник: обрыв электромотора или реле" },
    Dtc { code: "GM/BC1RD/0x0D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 13, hex: "0x0D", table: "f5750g", de: "Fensterheber: Unterbrechung Einklemmschutzleiste Fahrertuer", ru: "Стеклоподъёмник двери водителя: обрыв защитной планки антизажима" },
    Dtc { code: "GM/BC1RD/0x0E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 14, hex: "0x0E", table: "f5750g", de: "Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: обрыв защитной планки антизажима" },
    Dtc { code: "GM/BC1RD/0x0F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 15, hex: "0x0F", table: "f5750g", de: "Fensterheber: Unterbrechung Einklemmschutzleiste Fahrerseite hinten", ru: "Задний левый стеклоподъёмник: обрыв защитной планки антизажима" },
    Dtc { code: "GM/BC1RD/0x10", module: "GM", addr: 0x00, variant: "BC1RD", dec: 16, hex: "0x10", table: "f5750g", de: "Fensterheber: Unterbrechung Einklemmschutzleiste Beifahrerseite hinten", ru: "Задний правый стеклоподъёмник: обрыв защитной планки антизажима" },
    Dtc { code: "GM/BC1RD/0x20", module: "GM", addr: 0x00, variant: "BC1RD", dec: 32, hex: "0x20", table: "f5750g", de: "Interner Fehler: Prozessor Watchdog", ru: "Внутренняя неисправность: сторожевой таймер процессора" },
    Dtc { code: "GM/BC1RD/0x21", module: "GM", addr: 0x00, variant: "BC1RD", dec: 33, hex: "0x21", table: "f5750g", de: "Interner Fehler: Prozessor ROM", ru: "Внутренняя неисправность: ПЗУ процессора" },
    Dtc { code: "GM/BC1RD/0x22", module: "GM", addr: 0x00, variant: "BC1RD", dec: 34, hex: "0x22", table: "f5750g", de: "Interner Fehler: Taktgeber", ru: "Внутренняя неисправность: тактовый генератор" },
    Dtc { code: "GM/BC1RD/0x23", module: "GM", addr: 0x00, variant: "BC1RD", dec: 35, hex: "0x23", table: "f5750g", de: "Interner Fehler: EEPROM schreiben", ru: "Внутренняя неисправность: запись EEPROM" },
    Dtc { code: "GM/BC1RD/0x24", module: "GM", addr: 0x00, variant: "BC1RD", dec: 36, hex: "0x24", table: "f5750g", de: "Zentralverriegelung Relais Verriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле запирания: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/BC1RD/0x25", module: "GM", addr: 0x00, variant: "BC1RD", dec: 37, hex: "0x25", table: "f5750g", de: "Zentralverriegelung Relais Entriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле отпирания: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/BC1RD/0x26", module: "GM", addr: 0x00, variant: "BC1RD", dec: 38, hex: "0x26", table: "f5750g", de: "Zentralverriegelung Relais Sichern: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле постановки на охрану: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/BC1RD/0x27", module: "GM", addr: 0x00, variant: "BC1RD", dec: 39, hex: "0x27", table: "f5750g", de: "Zentralverriegelung Relais Verriegeln Fahrertuer: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле запирания двери водителя: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/BC1RD/0x28", module: "GM", addr: 0x00, variant: "BC1RD", dec: 40, hex: "0x28", table: "f5750g", de: "Zentralverriegelung: Relais zieht nicht an bei Verriegeln", ru: "Центральный замок: реле не срабатывает при запирании" },
    Dtc { code: "GM/BC1RD/0x29", module: "GM", addr: 0x00, variant: "BC1RD", dec: 41, hex: "0x29", table: "f5750g", de: "Zentralverriegelung: Relais zieht nicht an bei Entriegeln", ru: "Центральный замок: реле не срабатывает при отпирании" },
    Dtc { code: "GM/BC1RD/0x2A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 42, hex: "0x2A", table: "f5750g", de: "Zentralverriegelung: Relais zieht nicht an bei Sichern", ru: "Центральный замок: реле не срабатывает при постановке на охрану" },
    Dtc { code: "GM/BC1RD/0x2B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 43, hex: "0x2B", table: "f5750g", de: "Zentralverriegelung: Relais zieht nicht an bei Verriegeln Fahrertuer", ru: "Центральный замок: реле не срабатывает при запирании двери водителя" },
    Dtc { code: "GM/BC1RD/0x2C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 44, hex: "0x2C", table: "f5750g", de: "Fensterheber: Relais klebt bei Fahrertuer", ru: "Стеклоподъёмник двери водителя: реле залипло" },
    Dtc { code: "GM/BC1RD/0x2D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 45, hex: "0x2D", table: "f5750g", de: "Fensterheber: Relais klebt bei Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: реле залипло" },
    Dtc { code: "GM/BC1RD/0x30", module: "GM", addr: 0x00, variant: "BC1RD", dec: 48, hex: "0x30", table: "f5750g", de: "K-Bus oder Steuergeraet fuer Instrumenten-Kombination (Gateway)", ru: "K-Bus или блок управления комбинации приборов (шлюз)" },
    Dtc { code: "GM/BC1RD/0x31", module: "GM", addr: 0x00, variant: "BC1RD", dec: 49, hex: "0x31", table: "f5750g", de: "Wischerschalter (Potentiometer): Leitungsunterbrechung oder Kurzschluss gegen U-Batt", ru: "Выключатель стеклоочистителя (потенциометр): обрыв цепи или короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x32", module: "GM", addr: 0x00, variant: "BC1RD", dec: 50, hex: "0x32", table: "f5750g", de: "Wischerschalter (Potentiometer): Kurzschluss gegen Masse", ru: "Выключатель стеклоочистителя (потенциометр): короткое замыкание на массу" },
    Dtc { code: "GM/BC1RD/0x33", module: "GM", addr: 0x00, variant: "BC1RD", dec: 51, hex: "0x33", table: "f5750g", de: "Wischer vorne: blockiert oder Rueckstellkontakt", ru: "Передний стеклоочиститель: блокировка или контакт возврата" },
    Dtc { code: "GM/BC1RD/0x34", module: "GM", addr: 0x00, variant: "BC1RD", dec: 52, hex: "0x34", table: "f5750g", de: "Wischer vorne: Relais oder Leitung WI1 Kurzschluss gegen U-Batt fuer Wischer ein", ru: "Передний стеклоочиститель: реле или провод WI1 включения — короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x35", module: "GM", addr: 0x00, variant: "BC1RD", dec: 53, hex: "0x35", table: "f5750g", de: "Wischer vorne: Relais oder Leitung WI2 Kurzschluss gegen U-Batt fuer Wischer ein", ru: "Передний стеклоочиститель: реле или провод WI2 включения — короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x36", module: "GM", addr: 0x00, variant: "BC1RD", dec: 54, hex: "0x36", table: "f5750g", de: "Wischer vorne: Relais fehlt oder Leitung fuer Wischer ein Kurzschluss gegen Masse oder Leitungsunterbrechung", ru: "Передний стеклоочиститель: нет реле либо провод включения замкнут на массу или оборван" },
    Dtc { code: "GM/BC1RD/0x37", module: "GM", addr: 0x00, variant: "BC1RD", dec: 55, hex: "0x37", table: "f5750g", de: "Wischer vorne: Relais fehlt oder Leitung fuer Wischerstufe 2 Kurzschluss gegen Masse oder Leitungsunterbrechung", ru: "Передний стеклоочиститель: нет реле либо провод 2-й ступени замкнут на массу или оборван" },
    Dtc { code: "GM/BC1RD/0x38", module: "GM", addr: 0x00, variant: "BC1RD", dec: 56, hex: "0x38", table: "f5750g", de: "Wischer vorne: Pumpe fuer Scheibenwaschen oder Behaelter leer", ru: "Передний стеклоочиститель: насос омывателя неисправен или бачок пуст" },
    Dtc { code: "GM/BC1RD/0x39", module: "GM", addr: 0x00, variant: "BC1RD", dec: 57, hex: "0x39", table: "f5750g", de: "Scheinwerferpumpe: Relais oder Leitung SRA Kurzschluss gegen U-Batt", ru: "Насос омывателя фар (реле или провод SRA): короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x3A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 58, hex: "0x3A", table: "f5750g", de: "Scheinwerferreinigung: Relais oder Leitung fuer Pumpe Kurzschluss gegen Masse oder Leitungsunterbrechung", ru: "Омыватель фар: короткое замыкание на массу или обрыв цепи (реле или провод насоса)" },
    Dtc { code: "GM/BC1RD/0x3B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 59, hex: "0x3B", table: "f5750g", de: "Innenlicht: Kurzschluss", ru: "Внутреннее освещение: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0x3C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 60, hex: "0x3C", table: "f5750g", de: "Zentralverriegelung: Leitungsunterbrechung bei Antrieb Heckklappe", ru: "Привод крышки багажника: обрыв цепи" },
    Dtc { code: "GM/BC1RD/0x3D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 61, hex: "0x3D", table: "f5750g", de: "Zentralverriegelung: Kurzschluss bei Antrieb Heckklappe", ru: "Привод крышки багажника: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0x3E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 62, hex: "0x3E", table: "f5750g", de: "Heckscheibe: Aggregat oder Leitung RERHS Kurzschluss gegen U-Batt", ru: "Обогрев заднего стекла (агрегат или провод RERHS): короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x3F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 63, hex: "0x3F", table: "f5750g", de: "Zentralverriegelung: Kurzschluss gegen Masse oder Leitungsunterbrechung bei Relais fuer Entriegeln Heckscheibe", ru: "Реле разблокировки крышки багажника: короткое замыкание на массу или обрыв цепи" },
    Dtc { code: "GM/BC1RD/0x40", module: "GM", addr: 0x00, variant: "BC1RD", dec: 64, hex: "0x40", table: "f5750g", de: "Diebstahlwarnanlage: DWA-LED oder Leitung DWALED Kurzschluss gegen U-Batt", ru: "Светодиод охранной сигнализации или провод DWALED: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/BC1RD/0x41", module: "GM", addr: 0x00, variant: "BC1RD", dec: 65, hex: "0x41", table: "f5750g", de: "Diebstahlwarnanlage: Neigungsgeber", ru: "Датчик наклона" },
    Dtc { code: "GM/BC1RD/0x42", module: "GM", addr: 0x00, variant: "BC1RD", dec: 66, hex: "0x42", table: "f5750g", de: "Diebstahlwarnanlage: Innenraumschutz", ru: "Датчик объёма салона" },
    Dtc { code: "GM/BC1RD/0x43", module: "GM", addr: 0x00, variant: "BC1RD", dec: 67, hex: "0x43", table: "f5750g", de: "Diebstahlwarnanlage: Innenraumschutz hinten", ru: "Датчик объёма салона, задняя часть" },
    Dtc { code: "GM/BC1RD/0x44", module: "GM", addr: 0x00, variant: "BC1RD", dec: 68, hex: "0x44", table: "f5750g", de: "BC1rd: uncodiert oder Codierung verloren", ru: "BC1rd: не закодирован или кодировка утеряна" },
    Dtc { code: "GM/BC1RD/0x45", module: "GM", addr: 0x00, variant: "BC1RD", dec: 69, hex: "0x45", table: "f5750g", de: "Zentralverriegelung: Schlosskontakt Fahrertuer ERFT und VRFT gleichzeitig aktiv", ru: "Замок двери водителя: контакты ERFT и VRFT активны одновременно" },
    Dtc { code: "GM/BC1RD/0x46", module: "GM", addr: 0x00, variant: "BC1RD", dec: 70, hex: "0x46", table: "f5750g", de: "Zentralverriegelung: Schlosskontakt Beifahrertuer ERBT und VRBT gleichzeitig aktiv", ru: "Замок двери пассажира: контакты ERBT и VRBT активны одновременно" },
    Dtc { code: "GM/BC1RD/0x47", module: "GM", addr: 0x00, variant: "BC1RD", dec: 71, hex: "0x47", table: "f5750g", de: "Interner Fehler: Prozessor Interrupt", ru: "Внутренняя неисправность: прерывание процессора" },
    Dtc { code: "GM/BC1RD/0x48", module: "GM", addr: 0x00, variant: "BC1RD", dec: 72, hex: "0x48", table: "f5750g", de: "Innenlicht: Leitungsunterbrechung", ru: "Внутреннее освещение: обрыв цепи" },
    Dtc { code: "GM/BC1RD/0x4A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 74, hex: "0x4A", table: "f5750g", de: "Verbraucherabschaltung 1: Kurzschluss gegen Masse", ru: "Отключение потребителей 1: короткое замыкание на массу" },
    Dtc { code: "GM/BC1RD/0x4B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 75, hex: "0x4B", table: "f5750g", de: "Interner Fehler: Checksum ROM", ru: "Внутренняя неисправность: контрольная сумма ПЗУ" },
    Dtc { code: "GM/BC1RD/0x4C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 76, hex: "0x4C", table: "f5750g", de: "MuW Master (vorn links): defekt", ru: "Модуль MuW, ведущий (спереди слева): неисправен" },
    Dtc { code: "GM/BC1RD/0x4D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 77, hex: "0x4D", table: "f5750g", de: "MuW Slave1 (vorn rechts): defekt", ru: "Модуль MuW, ведомый 1 (спереди справа): неисправен" },
    Dtc { code: "GM/BC1RD/0x4E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 78, hex: "0x4E", table: "f5750g", de: "MuW Slave2 (hinten rechts):defekt", ru: "Модуль MuW, ведомый 2 (сзади справа): неисправен" },
    Dtc { code: "GM/BC1RD/0x4F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 79, hex: "0x4F", table: "f5750g", de: "MuW Slave3 (hinten links): defekt", ru: "Модуль MuW, ведомый 3 (сзади слева): неисправен" },
    Dtc { code: "GM/BC1RD/0x50", module: "GM", addr: 0x00, variant: "BC1RD", dec: 80, hex: "0x50", table: "f5750g", de: "49VR: Blinker vorne rechts Kurzschluss", ru: "Передний правый указатель поворота: короткое замыкание (49VR)" },
    Dtc { code: "GM/BC1RD/0x51", module: "GM", addr: 0x00, variant: "BC1RD", dec: 81, hex: "0x51", table: "f5750g", de: "49VL: Blinker vorne links Kurzschluss", ru: "Передний левый указатель поворота: короткое замыкание (49VL)" },
    Dtc { code: "GM/BC1RD/0x52", module: "GM", addr: 0x00, variant: "BC1RD", dec: 82, hex: "0x52", table: "f5750g", de: "49HR+49ZR: Blinker hinten rechts und Zusatzblinker rechts Kurzschluss", ru: "Задний правый указатель поворота и правый дополнительный указатель поворота: короткое замыкание (49HR+49ZR)" },
    Dtc { code: "GM/BC1RD/0x53", module: "GM", addr: 0x00, variant: "BC1RD", dec: 83, hex: "0x53", table: "f5750g", de: "49HL+49ZL: Blinker hinten links und Zusatzblinker links Kurzschluss", ru: "Задний левый указатель поворота и левый дополнительный указатель поворота: короткое замыкание (49HL+49ZL)" },
    Dtc { code: "GM/BC1RD/0x54", module: "GM", addr: 0x00, variant: "BC1RD", dec: 84, hex: "0x54", table: "f5750g", de: "54R: Bremslicht rechts Kurzschluss", ru: "Правый стоп-сигнал: короткое замыкание (54R)" },
    Dtc { code: "GM/BC1RD/0x55", module: "GM", addr: 0x00, variant: "BC1RD", dec: 85, hex: "0x55", table: "f5750g", de: "54L: Bremslicht links Kurzschluss", ru: "Левый стоп-сигнал: короткое замыкание (54L)" },
    Dtc { code: "GM/BC1RD/0x56", module: "GM", addr: 0x00, variant: "BC1RD", dec: 86, hex: "0x56", table: "f5750g", de: "54M: Bremslicht Mitte Kurzschluss", ru: "Центральный стоп-сигнал: короткое замыкание (54M)" },
    Dtc { code: "GM/BC1RD/0x57", module: "GM", addr: 0x00, variant: "BC1RD", dec: 87, hex: "0x57", table: "f5750g", de: "55V RA Kurzschluss", ru: "Реле противотуманных фар: короткое замыкание (55V)" },
    Dtc { code: "GM/BC1RD/0x58", module: "GM", addr: 0x00, variant: "BC1RD", dec: 88, hex: "0x58", table: "f5750g", de: "55HR: Nebelschlusslicht rechts Kurzschluss", ru: "Правый задний противотуманный фонарь: короткое замыкание (55HR)" },
    Dtc { code: "GM/BC1RD/0x59", module: "GM", addr: 0x00, variant: "BC1RD", dec: 89, hex: "0x59", table: "f5750g", de: "55HL: Nebelschlusslicht links Kurzschluss", ru: "Левый задний противотуманный фонарь: короткое замыкание (55HL)" },
    Dtc { code: "GM/BC1RD/0x5A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 90, hex: "0x5A", table: "f5750g", de: "56AR: Fernlicht rechts Kurzschluss", ru: "Правый дальний свет: короткое замыкание (56AR)" },
    Dtc { code: "GM/BC1RD/0x5B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 91, hex: "0x5B", table: "f5750g", de: "56AL: Fernlicht links Kurzschluss", ru: "Левый дальний свет: короткое замыкание (56AL)" },
    Dtc { code: "GM/BC1RD/0x5C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 92, hex: "0x5C", table: "f5750g", de: "56BR: Abblendlicht rechts Kurzschluss", ru: "Правый ближний свет: короткое замыкание (56BR)" },
    Dtc { code: "GM/BC1RD/0x5D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 93, hex: "0x5D", table: "f5750g", de: "56BL: Abblendlicht links Kurzschluss", ru: "Левый ближний свет: короткое замыкание (56BL)" },
    Dtc { code: "GM/BC1RD/0x5E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 94, hex: "0x5E", table: "f5750g", de: "56Z RA Kurzschluss", ru: "Реле дополнительных фар: короткое замыкание (56Z)" },
    Dtc { code: "GM/BC1RD/0x5F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 95, hex: "0x5F", table: "f5750g", de: "58VR/58IVR/58IHR: Standlicht vorne rechts oder Seitenmarkierungslicht vorne rechts oder Seitenmarkierungslicht hinten rechts Kurzschluss", ru: "Передний правый габаритный огонь или передний и задний правые боковые габаритные фонари: короткое замыкание (58VR/58IVR/58IHR)" },
    Dtc { code: "GM/BC1RD/0x60", module: "GM", addr: 0x00, variant: "BC1RD", dec: 96, hex: "0x60", table: "f5750g", de: "58VL/58IVL/58IHL: Standlicht vorne links oder Seitenmarkierungslicht vorne links oder Seitenmarkierungslicht hinten links Kurzschluss", ru: "Передний левый габаритный огонь или передний и задний левые боковые габаритные фонари: короткое замыкание (58VL/58IVL/58IHL)" },
    Dtc { code: "GM/BC1RD/0x61", module: "GM", addr: 0x00, variant: "BC1RD", dec: 97, hex: "0x61", table: "f5750g", de: "58HR: Schlusslicht rechts hinten Kurzschluss", ru: "Задний правый габаритный огонь: короткое замыкание (58HR)" },
    Dtc { code: "GM/BC1RD/0x62", module: "GM", addr: 0x00, variant: "BC1RD", dec: 98, hex: "0x62", table: "f5750g", de: "58HL: Schlusslicht links hinten Kurzschluss", ru: "Задний левый габаритный огонь: короткое замыкание (58HL)" },
    Dtc { code: "GM/BC1RD/0x63", module: "GM", addr: 0x00, variant: "BC1RD", dec: 99, hex: "0x63", table: "f5750g", de: "58K: Kennzeichenleuchte Kurzschluss", ru: "Подсветка номерного знака: короткое замыкание (58K)" },
    Dtc { code: "GM/BC1RD/0x64", module: "GM", addr: 0x00, variant: "BC1RD", dec: 100, hex: "0x64", table: "f5750g", de: "49VR: Blinker vorne rechts Unterbrechung", ru: "Передний правый указатель поворота: обрыв (49VR)" },
    Dtc { code: "GM/BC1RD/0x65", module: "GM", addr: 0x00, variant: "BC1RD", dec: 101, hex: "0x65", table: "f5750g", de: "49VL: Blinker vorne links Unterbrechung", ru: "Передний левый указатель поворота: обрыв (49VL)" },
    Dtc { code: "GM/BC1RD/0x66", module: "GM", addr: 0x00, variant: "BC1RD", dec: 102, hex: "0x66", table: "f5750g", de: "49HR: und 49ZR Blinker hinten rechts und Zusatzblinker rechts Unterbrechung", ru: "Задний правый указатель поворота и правый дополнительный указатель поворота: обрыв (49HR, 49ZR)" },
    Dtc { code: "GM/BC1RD/0x67", module: "GM", addr: 0x00, variant: "BC1RD", dec: 103, hex: "0x67", table: "f5750g", de: "49HR: Blinker hinten rechts Unterbrechung", ru: "Задний правый указатель поворота: обрыв (49HR)" },
    Dtc { code: "GM/BC1RD/0x68", module: "GM", addr: 0x00, variant: "BC1RD", dec: 104, hex: "0x68", table: "f5750g", de: "49ZR: Zusatzblinker rechts Unterbrechung", ru: "Правый дополнительный указатель поворота: обрыв (49ZR)" },
    Dtc { code: "GM/BC1RD/0x69", module: "GM", addr: 0x00, variant: "BC1RD", dec: 105, hex: "0x69", table: "f5750g", de: "49HL und 49ZL Blinker hinten links und Zusatzblinker links Unterbrechung", ru: "Задний левый указатель поворота и левый дополнительный указатель поворота: обрыв (49HL, 49ZL)" },
    Dtc { code: "GM/BC1RD/0x6A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 106, hex: "0x6A", table: "f5750g", de: "49HL: Blinker hinten links Unterbrechung", ru: "Задний левый указатель поворота: обрыв (49HL)" },
    Dtc { code: "GM/BC1RD/0x6B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 107, hex: "0x6B", table: "f5750g", de: "49ZL: Zusatzblinker links Unterbrechung", ru: "Левый дополнительный указатель поворота: обрыв (49ZL)" },
    Dtc { code: "GM/BC1RD/0x6C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 108, hex: "0x6C", table: "f5750g", de: "54R: Bremslicht rechts Unterbrechung", ru: "Правый стоп-сигнал: обрыв (54R)" },
    Dtc { code: "GM/BC1RD/0x6D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 109, hex: "0x6D", table: "f5750g", de: "54L: Bremslicht links Unterbrechung", ru: "Левый стоп-сигнал: обрыв (54L)" },
    Dtc { code: "GM/BC1RD/0x6E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 110, hex: "0x6E", table: "f5750g", de: "54M: Bremslicht Mitte Unterbrechung", ru: "Центральный стоп-сигнал: обрыв (54M)" },
    Dtc { code: "GM/BC1RD/0x6F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 111, hex: "0x6F", table: "f5750g", de: "55V RA Unterbrechung", ru: "Реле противотуманных фар: обрыв (55V)" },
    Dtc { code: "GM/BC1RD/0x70", module: "GM", addr: 0x00, variant: "BC1RD", dec: 112, hex: "0x70", table: "f5750g", de: "55HR: Nebelschlusslicht rechts Unterbrechung", ru: "Правый задний противотуманный фонарь: обрыв (55HR)" },
    Dtc { code: "GM/BC1RD/0x71", module: "GM", addr: 0x00, variant: "BC1RD", dec: 113, hex: "0x71", table: "f5750g", de: "55HL: Nebelschlusslicht links Unterbrechung", ru: "Левый задний противотуманный фонарь: обрыв (55HL)" },
    Dtc { code: "GM/BC1RD/0x72", module: "GM", addr: 0x00, variant: "BC1RD", dec: 114, hex: "0x72", table: "f5750g", de: "56AR: Fernlicht rechts Unterbrechung", ru: "Правый дальний свет: обрыв (56AR)" },
    Dtc { code: "GM/BC1RD/0x73", module: "GM", addr: 0x00, variant: "BC1RD", dec: 115, hex: "0x73", table: "f5750g", de: "56AL: Fernlicht links Unterbrechung", ru: "Левый дальний свет: обрыв (56AL)" },
    Dtc { code: "GM/BC1RD/0x74", module: "GM", addr: 0x00, variant: "BC1RD", dec: 116, hex: "0x74", table: "f5750g", de: "56BR: Abblendlicht rechts Unterbrechung", ru: "Правый ближний свет: обрыв (56BR)" },
    Dtc { code: "GM/BC1RD/0x75", module: "GM", addr: 0x00, variant: "BC1RD", dec: 117, hex: "0x75", table: "f5750g", de: "56BL: Abblendlicht links Unterbrechung", ru: "Левый ближний свет: обрыв (56BL)" },
    Dtc { code: "GM/BC1RD/0x76", module: "GM", addr: 0x00, variant: "BC1RD", dec: 118, hex: "0x76", table: "f5750g", de: "56Z RA Unterbrechung", ru: "Реле дополнительных фар: обрыв (56Z)" },
    Dtc { code: "GM/BC1RD/0x77", module: "GM", addr: 0x00, variant: "BC1RD", dec: 119, hex: "0x77", table: "f5750g", de: "58VR: und 58IVR und 58IHR: Standlicht vorne rechts und Seitenmarkierungslicht vorne rechts und Seitenmarkierungslicht hinten rechts Unterbrechung", ru: "Передний правый габаритный огонь, передний и задний правые боковые габаритные фонари: обрыв цепи (58VR, 58IVR, 58IHR)" },
    Dtc { code: "GM/BC1RD/0x78", module: "GM", addr: 0x00, variant: "BC1RD", dec: 120, hex: "0x78", table: "f5750g", de: "58VL: und 58IVL und 58IHL: Standlicht vorne links und Seitenmarkierungslicht vorne links und Seitenmarkierungslicht hinten links Unterbrechung", ru: "Передний левый габаритный огонь, передний и задний левые боковые габаритные фонари: обрыв цепи (58VL, 58IVL, 58IHL)" },
    Dtc { code: "GM/BC1RD/0x79", module: "GM", addr: 0x00, variant: "BC1RD", dec: 121, hex: "0x79", table: "f5750g", de: "58HR: Schlusslicht rechts hinten Unterbrechung", ru: "Задний правый габаритный огонь: обрыв (58HR)" },
    Dtc { code: "GM/BC1RD/0x7A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 122, hex: "0x7A", table: "f5750g", de: "58HL: Schlusslicht links hinten Unterbrechung", ru: "Задний левый габаритный огонь: обрыв (58HL)" },
    Dtc { code: "GM/BC1RD/0x7B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 123, hex: "0x7B", table: "f5750g", de: "58K: Kennzeichenleuchte Unterbrechung", ru: "Подсветка номерного знака: обрыв (58K)" },
    Dtc { code: "GM/BC1RD/0x7C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 124, hex: "0x7C", table: "f5750g", de: "KRB: Kofferraumbeleuchtung Unterbrechung", ru: "Подсветка багажника: обрыв (KRB)" },
    Dtc { code: "GM/BC1RD/0x7D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 125, hex: "0x7D", table: "f5750g", de: "KRB: Kofferraumbeleuchtung Kurzschluss", ru: "Подсветка багажника: короткое замыкание (KRB)" },
    Dtc { code: "GM/BC1RD/0x7E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 126, hex: "0x7E", table: "f5750g", de: "MFL12V: Versorgungsspannung MFL Kurzschluss gegen Masse", ru: "Напряжение питания MFL: короткое замыкание на массу (MFL12V)" },
    Dtc { code: "GM/BC1RD/0x7F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 127, hex: "0x7F", table: "f5750g", de: "MFL12V: Versorgungsspannung MFL Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Напряжение питания MFL: обрыв или короткое замыкание на плюс бортсети (MFL12V)" },
    Dtc { code: "GM/BC1RD/0x80", module: "GM", addr: 0x00, variant: "BC1RD", dec: 128, hex: "0x80", table: "f5750g", de: "HFS LED: Frontscheibenheizung LED Kurzschluss gegen Masse", ru: "Светодиод обогрева лобового стекла: короткое замыкание на массу (HFS LED)" },
    Dtc { code: "GM/BC1RD/0x81", module: "GM", addr: 0x00, variant: "BC1RD", dec: 129, hex: "0x81", table: "f5750g", de: "HFS LED: Frontscheibenheizung LED Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Светодиод обогрева лобового стекла: обрыв или короткое замыкание на плюс бортсети (HFS LED)" },
    Dtc { code: "GM/BC1RD/0x82", module: "GM", addr: 0x00, variant: "BC1RD", dec: 130, hex: "0x82", table: "f5750g", de: "HFS RA: Frontscheibenheizung Relais Kurzschluss gegen U-Batt", ru: "Реле обогрева лобового стекла: короткое замыкание на плюс бортсети (HFS RA)" },
    Dtc { code: "GM/BC1RD/0x83", module: "GM", addr: 0x00, variant: "BC1RD", dec: 131, hex: "0x83", table: "f5750g", de: "HFS RA: Frontscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле обогрева лобового стекла: обрыв или короткое замыкание на массу (HFS RA)" },
    Dtc { code: "GM/BC1RD/0x84", module: "GM", addr: 0x00, variant: "BC1RD", dec: 132, hex: "0x84", table: "f5750g", de: "55V RA: Nebelscheinwerfer Relais Kurzschluss gegen U-Batt", ru: "Реле противотуманных фар: короткое замыкание на плюс бортсети (55V RA)" },
    Dtc { code: "GM/BC1RD/0x85", module: "GM", addr: 0x00, variant: "BC1RD", dec: 133, hex: "0x85", table: "f5750g", de: "55V RA: Nebelscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле противотуманных фар: обрыв или короткое замыкание на массу (55V RA)" },
    Dtc { code: "GM/BC1RD/0x86", module: "GM", addr: 0x00, variant: "BC1RD", dec: 134, hex: "0x86", table: "f5750g", de: "56Z RA: Zusatzscheinwerfer Relais Kurzschluss gegen U-Batt", ru: "Реле дополнительных фар: короткое замыкание на плюс бортсети (56Z RA)" },
    Dtc { code: "GM/BC1RD/0x87", module: "GM", addr: 0x00, variant: "BC1RD", dec: 135, hex: "0x87", table: "f5750g", de: "56Z RA: Zusatzscheinwerfer Relais Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле дополнительных фар: обрыв или короткое замыкание на массу (56Z RA)" },
    Dtc { code: "GM/BC1RD/0x88", module: "GM", addr: 0x00, variant: "BC1RD", dec: 136, hex: "0x88", table: "f5750g", de: "WI H: Relais Wischer hinten Kurzschluss gegen U-Batt", ru: "Реле заднего стеклоочистителя: короткое замыкание на плюс бортсети (WI H)" },
    Dtc { code: "GM/BC1RD/0x89", module: "GM", addr: 0x00, variant: "BC1RD", dec: 137, hex: "0x89", table: "f5750g", de: "WI H: Relais Wischer hinten Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле заднего стеклоочистителя: обрыв или короткое замыкание на массу (WI H)" },
    Dtc { code: "GM/BC1RD/0x8A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 138, hex: "0x8A", table: "f5750g", de: "HHS RA: Heckscheibenheizung Relais Kurzschluss gegen U-Batt", ru: "Реле обогрева заднего стекла: короткое замыкание на плюс бортсети (HHS RA)" },
    Dtc { code: "GM/BC1RD/0x8B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 139, hex: "0x8B", table: "f5750g", de: "HHS RA: Heckscheibenheizung Relais Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле обогрева заднего стекла: обрыв или короткое замыкание на массу (HHS RA)" },
    Dtc { code: "GM/BC1RD/0x8C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 140, hex: "0x8C", table: "f5750g", de: "GEBL RA: Gebläsemotor Relais Kurzschluss gegen U-Batt", ru: "Реле мотора вентилятора: короткое замыкание на плюс бортсети (GEBL RA)" },
    Dtc { code: "GM/BC1RD/0x8E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 142, hex: "0x8E", table: "f5750g", de: "GEBL RA: Gebläsemotor Relais Unterbrechung oder Kurzschluss gegen Masse", ru: "Реле мотора вентилятора: обрыв или короткое замыкание на массу (GEBL RA)" },
    Dtc { code: "GM/BC1RD/0x8F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 143, hex: "0x8F", table: "f5750g", de: "UML LED: Umluft LED Kurzschluss gegen Masse", ru: "Светодиод рециркуляции: короткое замыкание на массу (UML LED)" },
    Dtc { code: "GM/BC1RD/0x90", module: "GM", addr: 0x00, variant: "BC1RD", dec: 144, hex: "0x90", table: "f5750g", de: "UML LED: Umluft LED Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Светодиод рециркуляции: обрыв или короткое замыкание на плюс бортсети (UML LED)" },
    Dtc { code: "GM/BC1RD/0x91", module: "GM", addr: 0x00, variant: "BC1RD", dec: 145, hex: "0x91", table: "f5750g", de: "HHS LED: Heckscheibenheizung LED Unterbrechung oder Kurzschluss gegen Masse", ru: "Светодиод обогрева заднего стекла: обрыв или короткое замыкание на массу (HHS LED)" },
    Dtc { code: "GM/BC1RD/0x92", module: "GM", addr: 0x00, variant: "BC1RD", dec: 146, hex: "0x92", table: "f5750g", de: "HHS LED: Heckscheibenheizung LED Kurzschluss gegen U-Batt", ru: "Светодиод обогрева заднего стекла: короткое замыкание на плюс бортсети (HHS LED)" },
    Dtc { code: "GM/BC1RD/0x93", module: "GM", addr: 0x00, variant: "BC1RD", dec: 147, hex: "0x93", table: "f5750g", de: "55 LED: Nebelschlusslicht LED Kurzschluss gegen Masse", ru: "Светодиод заднего противотуманного фонаря: короткое замыкание на массу (55 LED)" },
    Dtc { code: "GM/BC1RD/0x94", module: "GM", addr: 0x00, variant: "BC1RD", dec: 148, hex: "0x94", table: "f5750g", de: "55 LED: Nebelschlusslicht LED Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Светодиод заднего противотуманного фонаря: обрыв или короткое замыкание на плюс бортсети (55 LED)" },
    Dtc { code: "GM/BC1RD/0x95", module: "GM", addr: 0x00, variant: "BC1RD", dec: 149, hex: "0x95", table: "f5750g", de: "DWALED: DWA LED Kurzschluss gegen Masse", ru: "Светодиод охранной сигнализации: короткое замыкание на массу (DWALED)" },
    Dtc { code: "GM/BC1RD/0x96", module: "GM", addr: 0x00, variant: "BC1RD", dec: 150, hex: "0x96", table: "f5750g", de: "DWALED: DWA LED Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Светодиод охранной сигнализации: обрыв или короткое замыкание на плюс бортсети (DWALED)" },
    Dtc { code: "GM/BC1RD/0x97", module: "GM", addr: 0x00, variant: "BC1RD", dec: 151, hex: "0x97", table: "f5750g", de: "AC LED: Klimaanlage LED Kurzschluss gegen Masse", ru: "Светодиод кондиционера: короткое замыкание на массу (AC LED)" },
    Dtc { code: "GM/BC1RD/0x98", module: "GM", addr: 0x00, variant: "BC1RD", dec: 152, hex: "0x98", table: "f5750g", de: "AC LED: Klimaanlage LED Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Светодиод кондиционера: обрыв или короткое замыкание на плюс бортсети (AC LED)" },
    Dtc { code: "GM/BC1RD/0x99", module: "GM", addr: 0x00, variant: "BC1RD", dec: 153, hex: "0x99", table: "f5750g", de: "Interner Fehler: ADC defekt", ru: "Внутренняя неисправность: АЦП неисправен" },
    Dtc { code: "GM/BC1RD/0x9A", module: "GM", addr: 0x00, variant: "BC1RD", dec: 154, hex: "0x9A", table: "f5750g", de: "Trailer", ru: "Прицеп" },
    Dtc { code: "GM/BC1RD/0x9B", module: "GM", addr: 0x00, variant: "BC1RD", dec: 155, hex: "0x9B", table: "f5750g", de: "Trailer BLK L", ru: "Контрольная лампа указателя поворота прицепа левая" },
    Dtc { code: "GM/BC1RD/0x9C", module: "GM", addr: 0x00, variant: "BC1RD", dec: 156, hex: "0x9C", table: "f5750g", de: "Trailer BLK R", ru: "Контрольная лампа указателя поворота прицепа правая" },
    Dtc { code: "GM/BC1RD/0x9D", module: "GM", addr: 0x00, variant: "BC1RD", dec: 157, hex: "0x9D", table: "f5750g", de: "Trailer BL", ru: "Указатель поворота прицепа левый" },
    Dtc { code: "GM/BC1RD/0x9E", module: "GM", addr: 0x00, variant: "BC1RD", dec: 158, hex: "0x9E", table: "f5750g", de: "Trailer SL L", ru: "Задний габаритный фонарь прицепа левый" },
    Dtc { code: "GM/BC1RD/0x9F", module: "GM", addr: 0x00, variant: "BC1RD", dec: 159, hex: "0x9F", table: "f5750g", de: "Trailer SL R", ru: "Задний габаритный фонарь прицепа правый" },
    Dtc { code: "GM/BC1RD/0xA0", module: "GM", addr: 0x00, variant: "BC1RD", dec: 160, hex: "0xA0", table: "f5750g", de: "Trailer NSL RF", ru: "Задний противотуманный фонарь и фонарь заднего хода прицепа" },
    Dtc { code: "GM/BC1RD/0xA1", module: "GM", addr: 0x00, variant: "BC1RD", dec: 161, hex: "0xA1", table: "f5750g", de: "FUSE 30DW", ru: "Предохранитель 30DW" },
    Dtc { code: "GM/BC1RD/0xA2", module: "GM", addr: 0x00, variant: "BC1RD", dec: 162, hex: "0xA2", table: "f5750g", de: "FUSE 30PW", ru: "Предохранитель 30PW" },
    Dtc { code: "GM/BC1RD/0xA3", module: "GM", addr: 0x00, variant: "BC1RD", dec: 163, hex: "0xA3", table: "f5750g", de: "FUSE 30CDL", ru: "Предохранитель 30CDL" },
    Dtc { code: "GM/BC1RD/0xA4", module: "GM", addr: 0x00, variant: "BC1RD", dec: 164, hex: "0xA4", table: "f5750g", de: "FUSE 30IB", ru: "Предохранитель 30IB" },
    Dtc { code: "GM/BC1RD/0xA5", module: "GM", addr: 0x00, variant: "BC1RD", dec: 165, hex: "0xA5", table: "f5750g", de: "FUSE 30A", ru: "Предохранитель 30A" },
    Dtc { code: "GM/BC1RD/0xA6", module: "GM", addr: 0x00, variant: "BC1RD", dec: 166, hex: "0xA6", table: "f5750g", de: "FUSE 30B", ru: "Предохранитель 30B" },
    Dtc { code: "GM/BC1RD/0xA7", module: "GM", addr: 0x00, variant: "BC1RD", dec: 167, hex: "0xA7", table: "f5750g", de: "FUSE 30E", ru: "Предохранитель 30E" },
    Dtc { code: "GM/BC1RD/0xB2", module: "GM", addr: 0x00, variant: "BC1RD", dec: 178, hex: "0xB2", table: "f5750g", de: "Interner Fehler: EEPROM lesen", ru: "Внутренняя неисправность: чтение EEPROM" },
    Dtc { code: "GM/BC1RD/0xC0", module: "GM", addr: 0x00, variant: "BC1RD", dec: 192, hex: "0xC0", table: "f5750g", de: "FLASH BEAM Schalter Kurzschluss", ru: "Выключатель светового сигнала: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xC1", module: "GM", addr: 0x00, variant: "BC1RD", dec: 193, hex: "0xC1", table: "f5750g", de: "DIRECTION INDICATOR Schalter Kurzschluss", ru: "Выключатель указателей поворота: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xC2", module: "GM", addr: 0x00, variant: "BC1RD", dec: 194, hex: "0xC2", table: "f5750g", de: "Bremslicht Schalter Kurzschluss", ru: "Выключатель стоп-сигналов: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xC3", module: "GM", addr: 0x00, variant: "BC1RD", dec: 195, hex: "0xC3", table: "f5750g", de: "Umluft Motor FRISCH Kurzschluss", ru: "Мотор заслонки приточного воздуха: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xC4", module: "GM", addr: 0x00, variant: "BC1RD", dec: 196, hex: "0xC4", table: "f5750g", de: "Umluft Motor UMLUFT Kurzschluss", ru: "Мотор заслонки рециркуляции: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xC8", module: "GM", addr: 0x00, variant: "BC1RD", dec: 200, hex: "0xC8", table: "f5750g", de: "Klima Kompressor antwortet nicht zum BC1", ru: "Компрессор кондиционера не отвечает BC1" },
    Dtc { code: "GM/BC1RD/0xC9", module: "GM", addr: 0x00, variant: "BC1RD", dec: 201, hex: "0xC9", table: "f5750g", de: "LWR Treiberfehler", ru: "LWR: неисправность драйвера" },
    Dtc { code: "GM/BC1RD/0xCA", module: "GM", addr: 0x00, variant: "BC1RD", dec: 202, hex: "0xCA", table: "f5750g", de: "LWR Spulenfehler", ru: "LWR: неисправность обмотки" },
    Dtc { code: "GM/BC1RD/0xCB", module: "GM", addr: 0x00, variant: "BC1RD", dec: 203, hex: "0xCB", table: "f5750g", de: "LWR vorderer Sensor Unterbrechung", ru: "LWR: обрыв переднего датчика" },
    Dtc { code: "GM/BC1RD/0xCC", module: "GM", addr: 0x00, variant: "BC1RD", dec: 204, hex: "0xCC", table: "f5750g", de: "LWR hinterer Sensor Unterbrechung", ru: "LWR: обрыв заднего датчика" },
    Dtc { code: "GM/BC1RD/0xCD", module: "GM", addr: 0x00, variant: "BC1RD", dec: 205, hex: "0xCD", table: "f5750g", de: "Wischer hinten: blockiert oder Rueckstellkontakt", ru: "Задний стеклоочиститель: блокировка или контакт возврата" },
    Dtc { code: "GM/BC1RD/0xCE", module: "GM", addr: 0x00, variant: "BC1RD", dec: 206, hex: "0xCE", table: "f5750g", de: "Keine Rückmeldung vom Regensensor", ru: "Нет сигнала обратной связи от датчика дождя" },
    Dtc { code: "GM/BC1RD/0xCF", module: "GM", addr: 0x00, variant: "BC1RD", dec: 207, hex: "0xCF", table: "f5750g", de: "IB2 Vorfeldleuchte Kurzschluss", ru: "Фонарь подсветки зоны входа IB2: короткое замыкание" },
    Dtc { code: "GM/BC1RD/0xD0", module: "GM", addr: 0x00, variant: "BC1RD", dec: 208, hex: "0xD0", table: "f5750g", de: "IB2 Vorfeldleuchte Unterbrechung", ru: "Фонарь подсветки зоны входа IB2: обрыв" },
    Dtc { code: "GM/BC1RD/0xD1", module: "GM", addr: 0x00, variant: "BC1RD", dec: 209, hex: "0xD1", table: "f5750g", de: "WWA-LED: Kurzschluss", ru: "Светодиод омывателя стекла: короткое замыкание (WWA-LED)" },
    Dtc { code: "GM/BC1RD/0xD2", module: "GM", addr: 0x00, variant: "BC1RD", dec: 210, hex: "0xD2", table: "f5750g", de: "WWA-LED: Unterbrechung", ru: "Светодиод омывателя стекла: обрыв (WWA-LED)" },
    Dtc { code: "GM/BC1RD/0xD3", module: "GM", addr: 0x00, variant: "BC1RD", dec: 211, hex: "0xD3", table: "f5750g", de: "Regen/Licht-Sensor: Fehler oder unplausibles Signal (FLC in Fail Save Mode)", ru: "Датчик дождя и света: неисправность или недостоверный сигнал (FLC в аварийном режиме)" },
    Dtc { code: "GM/BC1RD/0xE7", module: "GM", addr: 0x00, variant: "BC1RD", dec: 231, hex: "0xE7", table: "f5750g", de: "58VR+58IVR+58IHR+58HR: mehrdeutige Fehlerkombination", ru: "Передний и задний правые габаритные огни и боковые габаритные фонари: неоднозначная комбинация неисправностей (58VR+58IVR+58IHR+58HR)" },
    Dtc { code: "GM/BC1RD/0xE8", module: "GM", addr: 0x00, variant: "BC1RD", dec: 232, hex: "0xE8", table: "f5750g", de: "58VL+58IVL+58IHL+58HL: mehrdeutige Fehlerkombination", ru: "Передний и задний левые габаритные огни и боковые габаритные фонари: неоднозначная комбинация неисправностей (58VL+58IVL+58IHL+58HL)" },
    Dtc { code: "GM/BC1RD/0xEB", module: "GM", addr: 0x00, variant: "BC1RD", dec: 235, hex: "0xEB", table: "f5750g", de: "58K+KRB: mehrdeutige Fehlerkombination", ru: "Подсветка номерного знака и подсветка багажника: неоднозначная комбинация неисправностей (58K+KRB)" },
    Dtc { code: "GM/BC1RD/0xFF", module: "GM", addr: 0x00, variant: "BC1RD", dec: 255, hex: "0xFF", table: "f5750g", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // GM / BC1 — Fehlerort, вариант BC1, массив `f5749f`
    Dtc { code: "GM/BC1/0x00", module: "GM", addr: 0x00, variant: "BC1", dec: 0, hex: "0x00", table: "f5749f", de: "DATENBUS FEHLER", ru: "Шина данных: неисправность" },
    Dtc { code: "GM/BC1/0x01", module: "GM", addr: 0x00, variant: "BC1", dec: 1, hex: "0x01", table: "f5749f", de: "FAHRER-RELAIS NC FEHLER", ru: "Реле водительской двери, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x02", module: "GM", addr: 0x00, variant: "BC1", dec: 2, hex: "0x02", table: "f5749f", de: "GEMEINS. RELAIS NC FEHLER", ru: "Общее реле, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x03", module: "GM", addr: 0x00, variant: "BC1", dec: 3, hex: "0x03", table: "f5749f", de: "RUHERELAIS NC FEHLER", ru: "Реле покоя, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x04", module: "GM", addr: 0x00, variant: "BC1", dec: 4, hex: "0x04", table: "f5749f", de: "SUPER-RELAIS NC FEHLER", ru: "Главное реле, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x05", module: "GM", addr: 0x00, variant: "BC1", dec: 5, hex: "0x05", table: "f5749f", de: "FAH FEN HEBEN RELAIS NC FEHLER", ru: "Реле подъёма левого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x06", module: "GM", addr: 0x00, variant: "BC1", dec: 6, hex: "0x06", table: "f5749f", de: "FAH FEN HEBEN RELAIS NO FEHLER", ru: "Реле подъёма левого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x07", module: "GM", addr: 0x00, variant: "BC1", dec: 7, hex: "0x07", table: "f5749f", de: "FAH FEN SENKEN RELAIS NC FEHLER", ru: "Реле опускания левого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x08", module: "GM", addr: 0x00, variant: "BC1", dec: 8, hex: "0x08", table: "f5749f", de: "FAH FEN SENKEN RELAIS NO FEHLER", ru: "Реле опускания левого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x09", module: "GM", addr: 0x00, variant: "BC1", dec: 9, hex: "0x09", table: "f5749f", de: "BEIF FEN HEBEN RELAIS NC FEHLER", ru: "Реле подъёма правого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0A", module: "GM", addr: 0x00, variant: "BC1", dec: 10, hex: "0x0A", table: "f5749f", de: "BEIF FEN HEBEN RELAIS NO FEHLER", ru: "Реле подъёма правого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0B", module: "GM", addr: 0x00, variant: "BC1", dec: 11, hex: "0x0B", table: "f5749f", de: "BEIF FEN SENKEN RELAIS NC FEHLER", ru: "Реле опускания правого переднего стеклоподъёмника, нормально замкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0C", module: "GM", addr: 0x00, variant: "BC1", dec: 12, hex: "0x0C", table: "f5749f", de: "BEIF FEN SENKEN RELAIS NO FEHLER", ru: "Реле опускания правого переднего стеклоподъёмника, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0D", module: "GM", addr: 0x00, variant: "BC1", dec: 13, hex: "0x0D", table: "f5749f", de: "FAHRER-RELAIS NO FEHLER", ru: "Реле водительской двери, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0E", module: "GM", addr: 0x00, variant: "BC1", dec: 14, hex: "0x0E", table: "f5749f", de: "GEMEINS. RELAIS NO FEHLER", ru: "Общее реле, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x0F", module: "GM", addr: 0x00, variant: "BC1", dec: 15, hex: "0x0F", table: "f5749f", de: "RUHERELAIS NO FEHLER", ru: "Реле покоя, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x10", module: "GM", addr: 0x00, variant: "BC1", dec: 16, hex: "0x10", table: "f5749f", de: "SUPER-RELAIS NO FEHLER", ru: "Главное реле, нормально разомкнутый контакт: неисправность" },
    Dtc { code: "GM/BC1/0x80", module: "GM", addr: 0x00, variant: "BC1", dec: 128, hex: "0x80", table: "f5749f", de: "FAH FEN AUSGANG EIN FEHLER", ru: "Выход левого переднего стеклоподъёмника: неисправность при включении" },
    Dtc { code: "GM/BC1/0x81", module: "GM", addr: 0x00, variant: "BC1", dec: 129, hex: "0x81", table: "f5749f", de: "BEIF FEN AUSGANG EIN FEHLER", ru: "Выход правого переднего стеклоподъёмника: неисправность при включении" },
    Dtc { code: "GM/BC1/0x82", module: "GM", addr: 0x00, variant: "BC1", dec: 130, hex: "0x82", table: "f5749f", de: "FAH FEN AUSGANG AUS FEHLER", ru: "Выход левого переднего стеклоподъёмника: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x83", module: "GM", addr: 0x00, variant: "BC1", dec: 131, hex: "0x83", table: "f5749f", de: "BEIF FEN AUSGANG AUS FEHLER", ru: "Выход правого переднего стеклоподъёмника: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x84", module: "GM", addr: 0x00, variant: "BC1", dec: 132, hex: "0x84", table: "f5749f", de: "FRONTWISCHER EIN FEHLER", ru: "Передний стеклоочиститель: неисправность при включении" },
    Dtc { code: "GM/BC1/0x85", module: "GM", addr: 0x00, variant: "BC1", dec: 133, hex: "0x85", table: "f5749f", de: "FRONTWISCHER GESCHW EIN FEHLER", ru: "Передний стеклоочиститель, высокая скорость: неисправность при включении" },
    Dtc { code: "GM/BC1/0x86", module: "GM", addr: 0x00, variant: "BC1", dec: 134, hex: "0x86", table: "f5749f", de: "FRISCHLUFT EIN FEHLER", ru: "Приточный воздух: неисправность при включении" },
    Dtc { code: "GM/BC1/0x87", module: "GM", addr: 0x00, variant: "BC1", dec: 135, hex: "0x87", table: "f5749f", de: "UMLUFT EIN FEHLER O. FRISCHLUFT EIN FEHLER", ru: "Рециркуляция или приточный воздух: неисправность при включении" },
    Dtc { code: "GM/BC1/0x89", module: "GM", addr: 0x00, variant: "BC1", dec: 137, hex: "0x89", table: "f5749f", de: "HECKWISCHER EIN FEHLER", ru: "Задний стеклоочиститель: неисправность при включении" },
    Dtc { code: "GM/BC1/0x8A", module: "GM", addr: 0x00, variant: "BC1", dec: 138, hex: "0x8A", table: "f5749f", de: "REGENSENSOR FEHLER", ru: "Датчик дождя: неисправность" },
    Dtc { code: "GM/BC1/0x8B", module: "GM", addr: 0x00, variant: "BC1", dec: 139, hex: "0x8B", table: "f5749f", de: "HHS EIN FEHLER", ru: "Обогрев заднего стекла: неисправность при включении" },
    Dtc { code: "GM/BC1/0x8C", module: "GM", addr: 0x00, variant: "BC1", dec: 140, hex: "0x8C", table: "f5749f", de: "FRONTWISCHER AUS FEHLER", ru: "Передний стеклоочиститель: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x8D", module: "GM", addr: 0x00, variant: "BC1", dec: 141, hex: "0x8D", table: "f5749f", de: "FRONTWISCHER GESCHW AUS FEHLER", ru: "Передний стеклоочиститель, высокая скорость: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x8E", module: "GM", addr: 0x00, variant: "BC1", dec: 142, hex: "0x8E", table: "f5749f", de: "FRISCHLUFT AUS FEHLER", ru: "Приточный воздух: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x8F", module: "GM", addr: 0x00, variant: "BC1", dec: 143, hex: "0x8F", table: "f5749f", de: "UMLUFT AUS FEHLER", ru: "Рециркуляция: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x91", module: "GM", addr: 0x00, variant: "BC1", dec: 145, hex: "0x91", table: "f5749f", de: "HECKWISCHER AUS FEHLER", ru: "Задний стеклоочиститель: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x93", module: "GM", addr: 0x00, variant: "BC1", dec: 147, hex: "0x93", table: "f5749f", de: "HHS AUS FEHLER", ru: "Обогрев заднего стекла: неисправность при выключении" },
    Dtc { code: "GM/BC1/0x94", module: "GM", addr: 0x00, variant: "BC1", dec: 148, hex: "0x94", table: "f5749f", de: "FRONTWISCHER RÜCKMELD FEHLER", ru: "Передний стеклоочиститель: нет сигнала обратной связи" },
    Dtc { code: "GM/BC1/0x95", module: "GM", addr: 0x00, variant: "BC1", dec: 149, hex: "0x95", table: "f5749f", de: "FRONTWISCHER BLOCKIERT FEHLER", ru: "Передний стеклоочиститель: блокировка" },
    Dtc { code: "GM/BC1/0x96", module: "GM", addr: 0x00, variant: "BC1", dec: 150, hex: "0x96", table: "f5749f", de: "HECKWISCHER BLOCKIERT FEHLER", ru: "Задний стеклоочиститель: блокировка" },
    Dtc { code: "GM/BC1/0x9A", module: "GM", addr: 0x00, variant: "BC1", dec: 154, hex: "0x9A", table: "f5749f", de: "KLIMAKOMPRESSOR FEHLER", ru: "Компрессор кондиционера: неисправность" },
    Dtc { code: "GM/BC1/0x9B", module: "GM", addr: 0x00, variant: "BC1", dec: 155, hex: "0x9B", table: "f5749f", de: "HFS EIN FEHLER", ru: "Обогрев лобового стекла: неисправность при включении" },
    Dtc { code: "GM/BC1/0x9C", module: "GM", addr: 0x00, variant: "BC1", dec: 156, hex: "0x9C", table: "f5749f", de: "HFS AUS FEHLER", ru: "Обогрев лобового стекла: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xAA", module: "GM", addr: 0x00, variant: "BC1", dec: 170, hex: "0xAA", table: "f5749f", de: "BLINKER LINKS AUS FEHLER", ru: "Левый указатель поворота: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xAC", module: "GM", addr: 0x00, variant: "BC1", dec: 172, hex: "0xAC", table: "f5749f", de: "BLINKER RECHTS AUS FEHLER", ru: "Правый указатель поворота: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xB1", module: "GM", addr: 0x00, variant: "BC1", dec: 177, hex: "0xB1", table: "f5749f", de: "NSW EIN FEHLER", ru: "Противотуманные фары: неисправность при включении" },
    Dtc { code: "GM/BC1/0xB2", module: "GM", addr: 0x00, variant: "BC1", dec: 178, hex: "0xB2", table: "f5749f", de: "NSW AUS FEHLER", ru: "Противотуманные фары: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xB3", module: "GM", addr: 0x00, variant: "BC1", dec: 179, hex: "0xB3", table: "f5749f", de: "ZUSATZLEUCHTE EIN FEHLER", ru: "Дополнительный фонарь: неисправность при включении" },
    Dtc { code: "GM/BC1/0xB4", module: "GM", addr: 0x00, variant: "BC1", dec: 180, hex: "0xB4", table: "f5749f", de: "ZUSATZLEUCHTE AUS FEHLER", ru: "Дополнительный фонарь: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xB5", module: "GM", addr: 0x00, variant: "BC1", dec: 181, hex: "0xB5", table: "f5749f", de: "GEBLÄSEMOTOR EIN FEHLER", ru: "Мотор вентилятора: неисправность при включении" },
    Dtc { code: "GM/BC1/0xB6", module: "GM", addr: 0x00, variant: "BC1", dec: 182, hex: "0xB6", table: "f5749f", de: "GEBLÄSEMOTOR AUS FEHLER", ru: "Мотор вентилятора: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xBD", module: "GM", addr: 0x00, variant: "BC1", dec: 189, hex: "0xBD", table: "f5749f", de: "WASCHANLAGE EIN FEHLER", ru: "Омыватель стекла: неисправность при включении" },
    Dtc { code: "GM/BC1/0xBE", module: "GM", addr: 0x00, variant: "BC1", dec: 190, hex: "0xBE", table: "f5749f", de: "WASCHANLAGE AUS FEHLER", ru: "Омыватель стекла: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xBF", module: "GM", addr: 0x00, variant: "BC1", dec: 191, hex: "0xBF", table: "f5749f", de: "BBUS SCHÄRFEN ENTSCHÄRFEN EIN FEHLER", ru: "Постановка и снятие с охраны BBUS: неисправность при включении" },
    Dtc { code: "GM/BC1/0xC0", module: "GM", addr: 0x00, variant: "BC1", dec: 192, hex: "0xC0", table: "f5749f", de: "BBUS SCHÄRFEN ENTSCHÄRFEN AUS FEHLER", ru: "Постановка и снятие с охраны BBUS: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xC1", module: "GM", addr: 0x00, variant: "BC1", dec: 193, hex: "0xC1", table: "f5749f", de: "BBUS AKUST. ALARM EIN FEHLER", ru: "Акустическая сигнализация BBUS: неисправность при включении" },
    Dtc { code: "GM/BC1/0xC2", module: "GM", addr: 0x00, variant: "BC1", dec: 194, hex: "0xC2", table: "f5749f", de: "BBUS AKUST. ALARM AUS FEHLER", ru: "Акустическая сигнализация BBUS: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xC4", module: "GM", addr: 0x00, variant: "BC1", dec: 196, hex: "0xC4", table: "f5749f", de: "GEPÄCKR. ENTRIEG. AUS FEHLER", ru: "Разблокировка крышки багажника: неисправность при выключении" },
    Dtc { code: "GM/BC1/0xC5", module: "GM", addr: 0x00, variant: "BC1", dec: 197, hex: "0xC5", table: "f5749f", de: "FAH FEN EINKLEMMSCHUTZ FEHLER", ru: "Защита от зажима левого переднего стеклоподъёмника: неисправность" },
    Dtc { code: "GM/BC1/0xC6", module: "GM", addr: 0x00, variant: "BC1", dec: 198, hex: "0xC6", table: "f5749f", de: "BEIF FEN EINKLEMMSCHUTZ FEHLER", ru: "Защита от зажима правого переднего стеклоподъёмника: неисправность" },
    Dtc { code: "GM/BC1/0xFF", module: "GM", addr: 0x00, variant: "BC1", dec: 255, hex: "0xFF", table: "f5749f", de: "Unbekannter Fehler", ru: "Неизвестная неисправность" },
    // GM / ZKE3-GM1-GM5 — Fehlerort, варианты ZKE3 GM1 / GM5, массив `f5744a`
    Dtc { code: "GM/ZKE3-GM1-GM5/0xB4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 180, hex: "0xB4", table: "f5744a", de: "Energiesparmode gesetzt", ru: "Режим энергосбережения установлен" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x01", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 1, hex: "0x01", table: "f5744a", de: "Sicherung Fensterheber hinten", ru: "Предохранитель задних стеклоподъёмников" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x02", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 2, hex: "0x02", table: "f5744a", de: "Sicherung Innenraumbeleuchtung", ru: "Предохранитель освещения салона" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x03", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 3, hex: "0x03", table: "f5744a", de: "Sicherung DWA-Horn", ru: "Предохранитель сирены охранной сигнализации" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x04", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 4, hex: "0x04", table: "f5744a", de: "Leitung Klemme R am GM III", ru: "Провод клеммы R в GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x08", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 8, hex: "0x08", table: "f5744a", de: "Codierung Block 0 nicht erfolgt", ru: "Кодирование блока 0 не выполнено" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x09", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 9, hex: "0x09", table: "f5744a", de: "Codierung Block 1 oder Block 2 nicht erfolgt", ru: "Кодирование блока 1 или блока 2 не выполнено" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x0A", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 10, hex: "0x0A", table: "f5744a", de: "Codierung Block 0 nicht korrekt", ru: "Кодирование блока 0 некорректно" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x0B", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 11, hex: "0x0B", table: "f5744a", de: "Codierung Block 1 oder Block 2 nicht korrekt", ru: "Кодирование блока 1 или блока 2 некорректно" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x30", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 48, hex: "0x30", table: "f5744a", de: "Wischerschalter, Potentiometer", ru: "Выключатель стеклоочистителя, потенциометр" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x31", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 49, hex: "0x31", table: "f5744a", de: "Wischermotor blockiert, Rueckstellkontakt, Wischerrelais", ru: "Мотор стеклоочистителя: блокировка, контакт возврата или реле стеклоочистителя" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x32", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 50, hex: "0x32", table: "f5744a", de: "Wascherpumpe Unterbrechung", ru: "Насос омывателя стекла: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x33", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 51, hex: "0x33", table: "f5744a", de: "Kurzschluss Wascherpumpe", ru: "Насос омывателя стекла: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x34", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 52, hex: "0x34", table: "f5744a", de: "Unterbrechung ADV-Motor", ru: "Мотор ADV: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x35", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 53, hex: "0x35", table: "f5744a", de: "Kurzschluss ADV-Motor", ru: "Мотор ADV: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x36", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 54, hex: "0x36", table: "f5744a", de: "Nockenschalter", ru: "Кулачковый выключатель" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x37", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 55, hex: "0x37", table: "f5744a", de: "Unterbrechung Ansteuerung SIR, DRM 2", ru: "Управление SIR, DRM 2: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x38", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 56, hex: "0x38", table: "f5744a", de: "Unterbrechung Ansteuerung SRA, DRM 2", ru: "Управление SRA, DRM 2: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x39", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 57, hex: "0x39", table: "f5744a", de: "Relaiskleber nach U-Batt im DRM 2", ru: "Реле залипло: замыкание на плюс бортсети, блок DRM 2" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x48", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 72, hex: "0x48", table: "f5744a", de: "Leitung WI1 Kurzschluss gegen U-Batt oder Wischerrelais 1", ru: "Провод WI1 или реле стеклоочистителя 1: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x49", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 73, hex: "0x49", table: "f5744a", de: "Leitung WI1 Unterbrechung oder Wischerrelais 1", ru: "Провод WI1 или реле стеклоочистителя 1: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x4A", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 74, hex: "0x4A", table: "f5744a", de: "Leitung WI2 Kurzschluss gegen U-Batt oder Wischerrelais 2", ru: "Провод WI2 или реле стеклоочистителя 2: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x4B", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 75, hex: "0x4B", table: "f5744a", de: "Leitung WI2 Unterbrechung oder Wischerrelais 2", ru: "Провод WI2 или реле стеклоочистителя 2: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x40", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 64, hex: "0x40", table: "f5744a", de: "Leitungsunterbrechung Innenraumbeleuchtung", ru: "Освещение салона: обрыв цепи" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x41", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 65, hex: "0x41", table: "f5744a", de: "Kurzschluss Innenraumbeleuchtung", ru: "Освещение салона: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x42", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 66, hex: "0x42", table: "f5744a", de: "Kurzschluss VA", ru: "Короткое замыкание в цепи VA" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x44", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 68, hex: "0x44", table: "f5744a", de: "Leitungsunterbrechung Tuerschlossheizung", ru: "Обогрев замка двери: обрыв цепи" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x45", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 69, hex: "0x45", table: "f5744a", de: "Kurzschluss Tuerschlossheizung", ru: "Обогрев замка двери: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x46", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 70, hex: "0x46", table: "f5744a", de: "Unterbrechung OEH oder Zuleitung", ru: "Обогрев OEH или питающий провод: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x47", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 71, hex: "0x47", table: "f5744a", de: "Kurzschluss OEH oder Zuleitung", ru: "Обогрев OEH или питающий провод: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x50", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 80, hex: "0x50", table: "f5744a", de: "Relaiskleber Signal MER nach U-Batt im GM III", ru: "Реле сигнала MER залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x51", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 81, hex: "0x51", table: "f5744a", de: "Relaiskleber Signal MER nach Masse im GM III", ru: "Реле сигнала MER залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x52", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 82, hex: "0x52", table: "f5744a", de: "Relaiskleber Signal MVR nach U-Batt im GM III", ru: "Реле сигнала MVR залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x53", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 83, hex: "0x53", table: "f5744a", de: "Relaiskleber Signal MVR nach Masse im GM III", ru: "Реле сигнала MVR залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x54", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 84, hex: "0x54", table: "f5744a", de: "Relaiskleber Signal MZS nach U-Batt im GM III", ru: "Реле сигнала MZS залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x55", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 85, hex: "0x55", table: "f5744a", de: "Relaiskleber Signal MZS nach Masse im GM III", ru: "Реле сигнала MZS залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x56", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 86, hex: "0x56", table: "f5744a", de: "Relaiskleber Signal MERHK nach U-Batt im GM III", ru: "Реле сигнала MERHK залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x57", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 87, hex: "0x57", table: "f5744a", de: "Relaiskleber Signal MERHK nach Masse im GM III", ru: "Реле сигнала MERHK залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x58", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 88, hex: "0x58", table: "f5744a", de: "Crash-Sensor dauernd aktiv", ru: "Датчик удара постоянно активен" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x59", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 89, hex: "0x59", table: "f5744a", de: "ZV-Antrieb FT unterbrochen", ru: "Привод центрального замка левой двери: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x5A", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 90, hex: "0x5A", table: "f5744a", de: "ZV-Antrieb BT unterbrochen", ru: "Привод центрального замка правой двери: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x5B", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 91, hex: "0x5B", table: "f5744a", de: "ZV-Antrieb FT kurzgeschlossen", ru: "Привод центрального замка левой двери: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x5C", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 92, hex: "0x5C", table: "f5744a", de: "ZV-Antrieb BT kurzgeschlossen", ru: "Привод центрального замка правой двери: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x5D", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 93, hex: "0x5D", table: "f5744a", de: "ZV-Antrieb FT oder Leitung STZVFT defekt", ru: "Привод центрального замка левой двери или провод STZVFT: неисправен" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x5E", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 94, hex: "0x5E", table: "f5744a", de: "ZV-Antrieb BT oder Leitung STZVBT defekt", ru: "Привод центрального замка правой двери или провод STZVBT: неисправен" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x60", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 96, hex: "0x60", table: "f5744a", de: "Relaiskleber Signal MFFA nach U-Batt im PM FT", ru: "Реле сигнала MFFA залипло: замыкание на плюс бортсети, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x61", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 97, hex: "0x61", table: "f5744a", de: "Relaiskleber Signal MFFA nach Masse im PM FT", ru: "Реле сигнала MFFA залипло: замыкание на массу, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x62", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 98, hex: "0x62", table: "f5744a", de: "Relaiskleber Signal MFFZ nach U-Batt im PM FT", ru: "Реле сигнала MFFZ залипло: замыкание на плюс бортсети, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x63", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 99, hex: "0x63", table: "f5744a", de: "Relaiskleber Signal MFFZ nach Masse im PM FT", ru: "Реле сигнала MFFZ залипло: замыкание на массу, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x64", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 100, hex: "0x64", table: "f5744a", de: "Relaiskleber Signal MFBA nach U-Batt im PM BT", ru: "Реле сигнала MFBA залипло: замыкание на плюс бортсети, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x65", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 101, hex: "0x65", table: "f5744a", de: "Relaiskleber Signal MFBA nach Masse im PM BT", ru: "Реле сигнала MFBA залипло: замыкание на массу, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x66", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 102, hex: "0x66", table: "f5744a", de: "Relaiskleber Signal MFBZ nach U-Batt im PM BT", ru: "Реле сигнала MFBZ залипло: замыкание на плюс бортсети, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x67", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 103, hex: "0x67", table: "f5744a", de: "Relaiskleber Signal MFBZ nach Masse im PM BT", ru: "Реле сигнала MFBZ залипло: замыкание на массу, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x68", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 104, hex: "0x68", table: "f5744a", de: "Relaiskleber Signal MFFHA nach U-Batt im GM III", ru: "Реле сигнала MFFHA залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x69", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 105, hex: "0x69", table: "f5744a", de: "Relaiskleber Signal MFFHA nach Masse im GM III", ru: "Реле сигнала MFFHA залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6A", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 106, hex: "0x6A", table: "f5744a", de: "Relaiskleber Signal MFFHZ nach U-Batt im GM III", ru: "Реле сигнала MFFHZ залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6B", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 107, hex: "0x6B", table: "f5744a", de: "Relaiskleber Signal MFFHZ nach Masse im GM III", ru: "Реле сигнала MFFHZ залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6C", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 108, hex: "0x6C", table: "f5744a", de: "Relaiskleber Signal MFBHA nach U-Batt im GM III", ru: "Реле сигнала MFBHA залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6D", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 109, hex: "0x6D", table: "f5744a", de: "Relaiskleber Signal MFBHA nach Masse im GM III", ru: "Реле сигнала MFBHA залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6E", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 110, hex: "0x6E", table: "f5744a", de: "Relaiskleber Signal MFBHZ nach U-Batt im GM III", ru: "Реле сигнала MFBHZ залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x6F", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 111, hex: "0x6F", table: "f5744a", de: "Relaiskleber Signal MFBHZ nach Masse im GM III", ru: "Реле сигнала MFBHZ залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x70", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 112, hex: "0x70", table: "f5744a", de: "PM Schalterblock", ru: "Блок выключателей PM" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x7C", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 124, hex: "0x7C", table: "f5744a", de: "SHD-Motor blockiert oder PM SHD defekt", ru: "Мотор люка заблокирован или блок PM SHD неисправен" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x7E", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 126, hex: "0x7E", table: "f5744a", de: "SHD-Schalter oder Zuleitungen NIO", ru: "Выключатель люка или его проводка не в порядке (NIO)" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x7F", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 127, hex: "0x7F", table: "f5744a", de: "PM SHD defekt (Relais)", ru: "Люк PM (SHD): реле неисправно" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x80", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 128, hex: "0x80", table: "f5744a", de: "Unterbrechung Servoventil oder Leitungen", ru: "Сервоклапан или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x81", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 129, hex: "0x81", table: "f5744a", de: "Kurzschluss Servoventil oder Leitungen", ru: "Сервоклапан или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x82", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 130, hex: "0x82", table: "f5744a", de: "Leitung Tacho A oder IKE fehlt", ru: "Провод Tacho A или IKE: отсутствует" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x83", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 131, hex: "0x83", table: "f5744a", de: "Leitung Tacho A oder IKE unplausibel", ru: "Провод Tacho A или IKE: недостоверный сигнал" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x91", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 145, hex: "0x91", table: "f5744a", de: "Kurzschluss Signal DWAH oder Leitungen", ru: "Сигнал DWAH или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x92", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 146, hex: "0x92", table: "f5744a", de: "Neigungsgeber: Sicherung oder Leitung", ru: "Датчик наклона: предохранитель или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x93", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 147, hex: "0x93", table: "f5744a", de: "DWA-LED: Kurzschluss gegen U-Batt oder Leitung DWAL", ru: "Светодиод охранной сигнализации: короткое замыкание на плюс бортсети или провод DWAL" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x94", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 148, hex: "0x94", table: "f5744a", de: "DWA-LED: Unterbrechung oder Leitung DWAL, KL30", ru: "Светодиод охранной сигнализации: обрыв или провод DWAL, клемма 30" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x95", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 149, hex: "0x95", table: "f5744a", de: "Innenraumschutz: Sicherung oder Leitung", ru: "Датчик объёма салона: предохранитель или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x96", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 150, hex: "0x96", table: "f5744a", de: "Innenraumschutz hinten: Sicherung oder Leitung", ru: "Датчик объёма салона, задняя часть: предохранитель или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 160, hex: "0xA0", table: "f5744a", de: "Unterbrechung Spiegelheizung FT oder Leitungen", ru: "Обогрев левого зеркала или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 161, hex: "0xA1", table: "f5744a", de: "Kurzschluss Spiegelheizung FT oder Leitungen", ru: "Обогрев левого зеркала или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 162, hex: "0xA2", table: "f5744a", de: "Unterbrechung Spiegelheizung BT oder Leitungen", ru: "Обогрев правого зеркала или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 163, hex: "0xA3", table: "f5744a", de: "Kurzschluss Spiegelheizung BT oder Leitungen", ru: "Обогрев правого зеркала или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 164, hex: "0xA4", table: "f5744a", de: "Spiegel FT, Potentiometer Vertikal oder Leitungen", ru: "Потенциометр вертикали левого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA5", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 165, hex: "0xA5", table: "f5744a", de: "Spiegel FT, Potentiometer Horizontal oder Leitungen", ru: "Потенциометр горизонтали левого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA6", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 166, hex: "0xA6", table: "f5744a", de: "Spiegel BT, Potentiometer Vertikal oder Leitungen", ru: "Потенциометр вертикали правого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA7", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 167, hex: "0xA7", table: "f5744a", de: "Spiegel BT, Potentiometer Horizontal oder Leitungen", ru: "Потенциометр горизонтали правого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA8", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 168, hex: "0xA8", table: "f5744a", de: "Unterbrechung Spiegelmotor FT Vertikal", ru: "Мотор привода левого зеркала по вертикали: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xA9", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 169, hex: "0xA9", table: "f5744a", de: "Kurzschluss Spiegelmotor FT Vertikal", ru: "Мотор привода левого зеркала по вертикали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAA", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 170, hex: "0xAA", table: "f5744a", de: "Unterbrechung Spiegelmotor FT Horizontal", ru: "Мотор привода левого зеркала по горизонтали: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAB", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 171, hex: "0xAB", table: "f5744a", de: "Kurzschluss Spiegelmotor FT Horizontal", ru: "Мотор привода левого зеркала по горизонтали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAC", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 172, hex: "0xAC", table: "f5744a", de: "Unterbrechung Spiegelmotor BT Vertikal", ru: "Мотор привода правого зеркала по вертикали: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAD", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 173, hex: "0xAD", table: "f5744a", de: "Kurzschluss Spiegelmotor BT Vertikal", ru: "Мотор привода правого зеркала по вертикали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAE", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 174, hex: "0xAE", table: "f5744a", de: "Unterbrechung Spiegelmotor BT Horizontal", ru: "Мотор привода правого зеркала по горизонтали: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xAF", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 175, hex: "0xAF", table: "f5744a", de: "Kurzschluss Spiegelmotor BT Horizontal", ru: "Мотор привода правого зеркала по горизонтали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xB0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 176, hex: "0xB0", table: "f5744a", de: "Unterbrechung Spiegelmotor FT Einklappen", ru: "Мотор складывания левого зеркала: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xB1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 177, hex: "0xB1", table: "f5744a", de: "Kurzschluss Spiegelmotor FT Einklappen", ru: "Мотор складывания левого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xB2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 178, hex: "0xB2", table: "f5744a", de: "Unterbrechung Spiegelmotor BT Einklappen", ru: "Мотор складывания правого зеркала: обрыв" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xB3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 179, hex: "0xB3", table: "f5744a", de: "Kurzschluss Spiegelmotor BT Einklappen", ru: "Мотор складывания правого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 192, hex: "0xC0", table: "f5744a", de: "FS Laengsverstellung: Uebertragungsfehler", ru: "Продольная регулировка сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 193, hex: "0xC1", table: "f5744a", de: "FS Laengsverstellung: Kurzschluss", ru: "Продольная регулировка сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 194, hex: "0xC2", table: "f5744a", de: "FS Laengsverstellung: Blockierung vorne", ru: "Продольная регулировка сиденья водителя: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 195, hex: "0xC3", table: "f5744a", de: "FS Laengsverstellung: Blockierung hinten", ru: "Продольная регулировка сиденья водителя: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 196, hex: "0xC4", table: "f5744a", de: "FS Sitzhoehe: Uebertragungsfehler", ru: "Высота сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC5", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 197, hex: "0xC5", table: "f5744a", de: "FS Sitzhoehe: Kurzschluss", ru: "Высота сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC6", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 198, hex: "0xC6", table: "f5744a", de: "FS Sitzhoehe: Blockierung oben", ru: "Высота сиденья водителя: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC7", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 199, hex: "0xC7", table: "f5744a", de: "FS Sitzhoehe: Blockierung unten", ru: "Высота сиденья водителя: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC8", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 200, hex: "0xC8", table: "f5744a", de: "FS Sitzneigung: Uebertragungsfehler", ru: "Наклон сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xC9", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 201, hex: "0xC9", table: "f5744a", de: "FS Sitzneigung: Kurzschluss", ru: "Наклон сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCA", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 202, hex: "0xCA", table: "f5744a", de: "FS Sitzneigung: Blockierung oben", ru: "Наклон сиденья водителя: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCB", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 203, hex: "0xCB", table: "f5744a", de: "FS Sitzneigung: Blockierung unten", ru: "Наклон сиденья водителя: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCC", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 204, hex: "0xCC", table: "f5744a", de: "FS Sitzlehne: Uebertragungsfehler", ru: "Спинка сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCD", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 205, hex: "0xCD", table: "f5744a", de: "FS Sitzlehne: Kurzschluss", ru: "Спинка сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCE", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 206, hex: "0xCE", table: "f5744a", de: "FS Sitzlehne: Blockierung vorne", ru: "Спинка сиденья водителя: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xCF", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 207, hex: "0xCF", table: "f5744a", de: "FS Sitzlehne: Blockierung hinten", ru: "Спинка сиденья водителя: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 208, hex: "0xD0", table: "f5744a", de: "FS Kopfstuetze: Uebertragungsfehler", ru: "Подголовник сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 209, hex: "0xD1", table: "f5744a", de: "FS Kopfstuetze: Kurzschluss", ru: "Подголовник сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 210, hex: "0xD2", table: "f5744a", de: "FS Kopfstuetze: Blockierung oben", ru: "Подголовник сиденья водителя: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 211, hex: "0xD3", table: "f5744a", de: "FS Kopfstuetze: Blockierung unten", ru: "Подголовник сиденья водителя: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 212, hex: "0xD4", table: "f5744a", de: "FS Sitztiefe: Uebertragungsfehler", ru: "Глубина сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD5", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 213, hex: "0xD5", table: "f5744a", de: "FS Sitztiefe: Kurzschluss", ru: "Глубина сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD6", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 214, hex: "0xD6", table: "f5744a", de: "FS Sitztiefe: Blockierung oben", ru: "Глубина сиденья водителя: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD7", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 215, hex: "0xD7", table: "f5744a", de: "FS Sitztiefe: Blockierung unten", ru: "Глубина сиденья водителя: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD8", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 216, hex: "0xD8", table: "f5744a", de: "FS Lehnenkopf: Uebertragungsfehler", ru: "Верхняя часть спинки сиденья водителя: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xD9", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 217, hex: "0xD9", table: "f5744a", de: "FS Lehnenkopf: Kurzschluss", ru: "Верхняя часть спинки сиденья водителя: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDA", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 218, hex: "0xDA", table: "f5744a", de: "FS Lehnenkopf: Blockierung vorne", ru: "Верхняя часть спинки сиденья водителя: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDB", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 219, hex: "0xDB", table: "f5744a", de: "FS Lehnenkopf: Blockierung hinten", ru: "Верхняя часть спинки сиденья водителя: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDC", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 220, hex: "0xDC", table: "f5744a", de: "LS Neigung: Uebertragungsfehler", ru: "Наклон поясничной опоры: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDD", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 221, hex: "0xDD", table: "f5744a", de: "LS Neigung: Kurzschluss", ru: "Наклон поясничной опоры: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDE", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 222, hex: "0xDE", table: "f5744a", de: "LS Neigung: Blockierung oben", ru: "Наклон поясничной опоры: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xDF", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 223, hex: "0xDF", table: "f5744a", de: "LS Neigung: Blockierung unten", ru: "Наклон поясничной опоры: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 224, hex: "0xE0", table: "f5744a", de: "LS Laengsverstellung: Uebertragungsfehler", ru: "Продольная регулировка поясничной опоры: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 225, hex: "0xE1", table: "f5744a", de: "LS Laengsverstellung: Kurzschluss", ru: "Продольная регулировка поясничной опоры: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 226, hex: "0xE2", table: "f5744a", de: "LS Laengsverstellung: Blockierung vorne", ru: "Продольная регулировка поясничной опоры: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 227, hex: "0xE3", table: "f5744a", de: "LS Laengsverstellung: Blockierung hinten", ru: "Продольная регулировка поясничной опоры: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 228, hex: "0xE4", table: "f5744a", de: "BFS Laengsverstellung: Uebertragungsfehler", ru: "Продольная регулировка сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE5", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 229, hex: "0xE5", table: "f5744a", de: "BFS Laengsverstellung: Kurzschluss", ru: "Продольная регулировка сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE6", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 230, hex: "0xE6", table: "f5744a", de: "BFS Laengsverstellung: Blockierung vorne", ru: "Продольная регулировка сиденья пассажира: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE7", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 231, hex: "0xE7", table: "f5744a", de: "BFS Laengsverstellung: Blockierung hinten", ru: "Продольная регулировка сиденья пассажира: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE8", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 232, hex: "0xE8", table: "f5744a", de: "BFS Sitzhoehe: Uebertragungsfehler", ru: "Высота сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xE9", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 233, hex: "0xE9", table: "f5744a", de: "BFS Sitzhoehe: Kurzschluss", ru: "Высота сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xEA", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 234, hex: "0xEA", table: "f5744a", de: "BFS Sitzhoehe: Blockierung oben", ru: "Высота сиденья пассажира: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xEB", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 235, hex: "0xEB", table: "f5744a", de: "BFS Sitzhoehe: Blockierung unten", ru: "Высота сиденья пассажира: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xEC", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 236, hex: "0xEC", table: "f5744a", de: "BFS Sitzneigung: Uebertragungsfehler", ru: "Наклон сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xED", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 237, hex: "0xED", table: "f5744a", de: "BFS Sitzneigung: Kurzschluss", ru: "Наклон сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xEE", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 238, hex: "0xEE", table: "f5744a", de: "BFS Sitzneigung: Blockierung oben", ru: "Наклон сиденья пассажира: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xEF", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 239, hex: "0xEF", table: "f5744a", de: "BFS Sitzneigung: Blockierung unten", ru: "Наклон сиденья пассажира: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF0", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 240, hex: "0xF0", table: "f5744a", de: "BFS Sitzlehne: Uebertragungsfehler", ru: "Спинка сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF1", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 241, hex: "0xF1", table: "f5744a", de: "BFS Sitzlehne: Kurzschluss", ru: "Спинка сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF2", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 242, hex: "0xF2", table: "f5744a", de: "BFS Sitzlehne: Blockierung vorne", ru: "Спинка сиденья пассажира: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF3", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 243, hex: "0xF3", table: "f5744a", de: "BFS Sitzlehne: Blockierung hinten", ru: "Спинка сиденья пассажира: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF4", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 244, hex: "0xF4", table: "f5744a", de: "BFS Kopfstuetze: Uebertragungsfehler", ru: "Подголовник сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF5", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 245, hex: "0xF5", table: "f5744a", de: "BFS Kopfstuetze: Kurzschluss", ru: "Подголовник сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF6", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 246, hex: "0xF6", table: "f5744a", de: "BFS Kopfstuetze: Blockierung oben", ru: "Подголовник сиденья пассажира: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF7", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 247, hex: "0xF7", table: "f5744a", de: "BFS Kopfstuetze: Blockierung unten", ru: "Подголовник сиденья пассажира: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF8", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 248, hex: "0xF8", table: "f5744a", de: "BFS Sitztiefe: Uebertragungsfehler", ru: "Глубина сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xF9", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 249, hex: "0xF9", table: "f5744a", de: "BFS Sitztiefe: Kurzschluss", ru: "Глубина сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFA", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 250, hex: "0xFA", table: "f5744a", de: "BFS Sitztiefe: Blockierung oben", ru: "Глубина сиденья пассажира: блокировка вверху" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFB", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 251, hex: "0xFB", table: "f5744a", de: "BFS Sitztiefe: Blockierung unten", ru: "Глубина сиденья пассажира: блокировка внизу" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFC", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 252, hex: "0xFC", table: "f5744a", de: "BFS Lehnenkopf: Uebertragungsfehler", ru: "Верхняя часть спинки сиденья пассажира: ошибка передачи данных" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFD", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 253, hex: "0xFD", table: "f5744a", de: "BFS Lehnenkopf: Kurzschluss", ru: "Верхняя часть спинки сиденья пассажира: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFE", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 254, hex: "0xFE", table: "f5744a", de: "BFS Lehnenkopf: Blockierung vorne", ru: "Верхняя часть спинки сиденья пассажира: блокировка впереди" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0xFF", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 255, hex: "0xFF", table: "f5744a", de: "BFS Lehnenkopf: Blockierung hinten", ru: "Верхняя часть спинки сиденья пассажира: блокировка сзади" },
    Dtc { code: "GM/ZKE3-GM1-GM5/0x00", module: "GM", addr: 0x00, variant: "ZKE3-GM1-GM5", dec: 0, hex: "0x00", table: "f5744a", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // GM / ZKE3-GM4-GM6 — Fehlerort, варианты ZKE3 GM4 / GM6, массив `f5747d`
    Dtc { code: "GM/ZKE3-GM4-GM6/0xB4", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 180, hex: "0xB4", table: "f5747d", de: "Energiesparmode gesetzt", ru: "Режим энергосбережения установлен" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x01", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 1, hex: "0x01", table: "f5747d", de: "Sicherung Fensterheber hinten", ru: "Предохранитель задних стеклоподъёмников" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x02", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 2, hex: "0x02", table: "f5747d", de: "Sicherung Innenraumbeleuchtung", ru: "Предохранитель освещения салона" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x04", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 4, hex: "0x04", table: "f5747d", de: "Leitung Klemme R am GM III", ru: "Провод клеммы R в GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x08", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 8, hex: "0x08", table: "f5747d", de: "Codierung Block 0 nicht erfolgt", ru: "Кодирование блока 0 не выполнено" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x09", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 9, hex: "0x09", table: "f5747d", de: "Codierung Block 1 oder Block 2 nicht erfolgt", ru: "Кодирование блока 1 или блока 2 не выполнено" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x0A", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 10, hex: "0x0A", table: "f5747d", de: "Codierung Block 0 nicht korrekt", ru: "Кодирование блока 0 некорректно" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x0B", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 11, hex: "0x0B", table: "f5747d", de: "Codierung Block 1 oder Block 2 nicht korrekt", ru: "Кодирование блока 1 или блока 2 некорректно" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x30", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 48, hex: "0x30", table: "f5747d", de: "Wischerschalter, Potentiometer", ru: "Выключатель стеклоочистителя, потенциометр" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x32", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 50, hex: "0x32", table: "f5747d", de: "Wascherpumpe Unterbrechung", ru: "Насос омывателя стекла: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x31", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 49, hex: "0x31", table: "f5747d", de: "Wischermotor blockiert, Rueckstellkontakt, Wischerrelais", ru: "Мотор стеклоочистителя: блокировка, контакт возврата или реле стеклоочистителя" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x33", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 51, hex: "0x33", table: "f5747d", de: "Kurzschluss Wascherpumpe", ru: "Насос омывателя стекла: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x38", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 56, hex: "0x38", table: "f5747d", de: "Leitung SRA Unterbrechung oder Relais SRA", ru: "Провод или реле SRA: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x39", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 57, hex: "0x39", table: "f5747d", de: "Relaiskleber nach U-Batt im DRM 2", ru: "Реле залипло: замыкание на плюс бортсети, блок DRM 2" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x48", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 72, hex: "0x48", table: "f5747d", de: "Leitung WI1 Kurzschluss gegen U-Batt oder Wischerrelais 1", ru: "Провод WI1 или реле стеклоочистителя 1: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x49", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 73, hex: "0x49", table: "f5747d", de: "Leitung WI1 Unterbrechung oder Wischerrelais 1", ru: "Провод WI1 или реле стеклоочистителя 1: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x4A", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 74, hex: "0x4A", table: "f5747d", de: "Leitung WI2 Kurzschluss gegen U-Batt oder Wischerrelais 2", ru: "Провод WI2 или реле стеклоочистителя 2: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x4B", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 75, hex: "0x4B", table: "f5747d", de: "Leitung WI2 Unterbrechung oder Wischerrelais 2", ru: "Провод WI2 или реле стеклоочистителя 2: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x40", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 64, hex: "0x40", table: "f5747d", de: "Leitungsunterbrechung Innenraumbeleuchtung", ru: "Освещение салона: обрыв цепи" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x41", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 65, hex: "0x41", table: "f5747d", de: "Kurzschluss Innenraumbeleuchtung", ru: "Освещение салона: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x42", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 66, hex: "0x42", table: "f5747d", de: "Kurzschluss VA", ru: "Короткое замыкание в цепи VA" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x46", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 70, hex: "0x46", table: "f5747d", de: "Unterbrechung OEH oder Zuleitung", ru: "Обогрев OEH или питающий провод: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x47", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 71, hex: "0x47", table: "f5747d", de: "Kurzschluss OEH oder Zuleitung", ru: "Обогрев OEH или питающий провод: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x50", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 80, hex: "0x50", table: "f5747d", de: "Relaiskleber Signal MER nach U-Batt im GM III", ru: "Реле сигнала MER залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x51", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 81, hex: "0x51", table: "f5747d", de: "Relaiskleber Signal MER nach Masse im GM III", ru: "Реле сигнала MER залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x52", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 82, hex: "0x52", table: "f5747d", de: "Relaiskleber Signal MVR nach U-Batt im GM III", ru: "Реле сигнала MVR залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x53", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 83, hex: "0x53", table: "f5747d", de: "Relaiskleber Signal MVR nach Masse im GM III", ru: "Реле сигнала MVR залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x54", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 84, hex: "0x54", table: "f5747d", de: "Relaiskleber Signal MZS nach U-Batt im GM III", ru: "Реле сигнала MZS залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x55", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 85, hex: "0x55", table: "f5747d", de: "Relaiskleber Signal MZS nach Masse im GM III", ru: "Реле сигнала MZS залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x56", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 86, hex: "0x56", table: "f5747d", de: "Relaiskleber Signal MERHK nach U-Batt im GM III", ru: "Реле сигнала MERHK залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x57", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 87, hex: "0x57", table: "f5747d", de: "Relaiskleber Signal MERHK nach Masse im GM III", ru: "Реле сигнала MERHK залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x58", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 88, hex: "0x58", table: "f5747d", de: "Crash-Sensor dauernd aktiv", ru: "Датчик удара постоянно активен" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x59", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 89, hex: "0x59", table: "f5747d", de: "ZV-Antrieb FT unterbrochen", ru: "Привод центрального замка левой двери: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x5A", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 90, hex: "0x5A", table: "f5747d", de: "ZV-Antrieb BT unterbrochen", ru: "Привод центрального замка правой двери: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x5B", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 91, hex: "0x5B", table: "f5747d", de: "ZV-Antrieb FT kurzgeschlossen", ru: "Привод центрального замка левой двери: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x5C", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 92, hex: "0x5C", table: "f5747d", de: "ZV-Antrieb BT kurzgeschlossen", ru: "Привод центрального замка правой двери: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x60", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 96, hex: "0x60", table: "f5747d", de: "Relaiskleber Signal MFFA nach U-Batt im PM FT", ru: "Реле сигнала MFFA залипло: замыкание на плюс бортсети, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x61", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 97, hex: "0x61", table: "f5747d", de: "Relaiskleber Signal MFFA nach Masse im PM FT", ru: "Реле сигнала MFFA залипло: замыкание на массу, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x62", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 98, hex: "0x62", table: "f5747d", de: "Relaiskleber Signal MFFZ nach U-Batt im PM FT", ru: "Реле сигнала MFFZ залипло: замыкание на плюс бортсети, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x63", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 99, hex: "0x63", table: "f5747d", de: "Relaiskleber Signal MFFZ nach Masse im PM FT", ru: "Реле сигнала MFFZ залипло: замыкание на массу, блок PM FT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x64", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 100, hex: "0x64", table: "f5747d", de: "Relaiskleber Signal MFBA nach U-Batt im PM BT", ru: "Реле сигнала MFBA залипло: замыкание на плюс бортсети, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x65", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 101, hex: "0x65", table: "f5747d", de: "Relaiskleber Signal MFBA nach Masse im PM BT", ru: "Реле сигнала MFBA залипло: замыкание на массу, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x66", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 102, hex: "0x66", table: "f5747d", de: "Relaiskleber Signal MFBZ nach U-Batt im PM BT", ru: "Реле сигнала MFBZ залипло: замыкание на плюс бортсети, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x67", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 103, hex: "0x67", table: "f5747d", de: "Relaiskleber Signal MFBZ nach Masse im PM BT", ru: "Реле сигнала MFBZ залипло: замыкание на массу, блок PM BT" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x68", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 104, hex: "0x68", table: "f5747d", de: "Relaiskleber Signal MFFHA nach U-Batt im GM III", ru: "Реле сигнала MFFHA залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x69", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 105, hex: "0x69", table: "f5747d", de: "Relaiskleber Signal MFFHA nach Masse im GM III", ru: "Реле сигнала MFFHA залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6A", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 106, hex: "0x6A", table: "f5747d", de: "Relaiskleber Signal MFFHZ nach U-Batt im GM III", ru: "Реле сигнала MFFHZ залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6B", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 107, hex: "0x6B", table: "f5747d", de: "Relaiskleber Signal MFFHZ nach Masse im GM III", ru: "Реле сигнала MFFHZ залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6C", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 108, hex: "0x6C", table: "f5747d", de: "Relaiskleber Signal MFBHA nach U-Batt im GM III", ru: "Реле сигнала MFBHA залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6D", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 109, hex: "0x6D", table: "f5747d", de: "Relaiskleber Signal MFBHA nach Masse im GM III", ru: "Реле сигнала MFBHA залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6E", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 110, hex: "0x6E", table: "f5747d", de: "Relaiskleber Signal MFBHZ nach U-Batt im GM III", ru: "Реле сигнала MFBHZ залипло: замыкание на плюс бортсети, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x6F", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 111, hex: "0x6F", table: "f5747d", de: "Relaiskleber Signal MFBHZ nach Masse im GM III", ru: "Реле сигнала MFBHZ залипло: замыкание на массу, блок GM III" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x70", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 112, hex: "0x70", table: "f5747d", de: "PM Schalterblock", ru: "Блок выключателей PM" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x7C", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 124, hex: "0x7C", table: "f5747d", de: "SHD-Motor blockiert oder PM SHD defekt", ru: "Мотор люка заблокирован или блок PM SHD неисправен" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x7E", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 126, hex: "0x7E", table: "f5747d", de: "SHD-Schalter oder Zuleitungen NIO", ru: "Выключатель люка или его проводка не в порядке (NIO)" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x7F", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 127, hex: "0x7F", table: "f5747d", de: "PM SHD defekt (Relais)", ru: "Люк PM (SHD): реле неисправно" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x80", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 128, hex: "0x80", table: "f5747d", de: "Unterbrechung Servoventil oder Leitungen", ru: "Сервоклапан или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x81", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 129, hex: "0x81", table: "f5747d", de: "Kurzschluss Servoventil oder Leitungen", ru: "Сервоклапан или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x82", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 130, hex: "0x82", table: "f5747d", de: "Leitung ABS-Signal oder IKE fehlt", ru: "Провод сигнала ABS или IKE: отсутствует" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x83", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 131, hex: "0x83", table: "f5747d", de: "Leitung ABS-Signal oder IKE unplausibel", ru: "Провод сигнала ABS или IKE: недостоверный сигнал" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x92", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 146, hex: "0x92", table: "f5747d", de: "Neigungsgeber: Sicherung oder Leitung", ru: "Датчик наклона: предохранитель или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x93", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 147, hex: "0x93", table: "f5747d", de: "DWA-LED: Kurzschluss gegen U-Batt oder Leitung DWAL", ru: "Светодиод охранной сигнализации: короткое замыкание на плюс бортсети или провод DWAL" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x94", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 148, hex: "0x94", table: "f5747d", de: "DWA-LED: Unterbrechung oder Leitung DWAL, KL30", ru: "Светодиод охранной сигнализации: обрыв или провод DWAL, клемма 30" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x95", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 149, hex: "0x95", table: "f5747d", de: "Innenraumschutz: Sicherung oder Leitung", ru: "Датчик объёма салона: предохранитель или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA0", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 160, hex: "0xA0", table: "f5747d", de: "Unterbrechung Spiegelheizung FT oder Leitungen", ru: "Обогрев левого зеркала или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA1", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 161, hex: "0xA1", table: "f5747d", de: "Kurzschluss Spiegelheizung FT oder Leitungen", ru: "Обогрев левого зеркала или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA2", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 162, hex: "0xA2", table: "f5747d", de: "Unterbrechung Spiegelheizung BT oder Leitungen", ru: "Обогрев правого зеркала или проводка: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA3", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 163, hex: "0xA3", table: "f5747d", de: "Kurzschluss Spiegelheizung BT oder Leitungen", ru: "Обогрев правого зеркала или проводка: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA4", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 164, hex: "0xA4", table: "f5747d", de: "Spiegel FT, Potentiometer Vertikal oder Leitungen", ru: "Потенциометр вертикали левого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA5", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 165, hex: "0xA5", table: "f5747d", de: "Spiegel FT, Potentiometer Horizontal oder Leitungen", ru: "Потенциометр горизонтали левого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA6", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 166, hex: "0xA6", table: "f5747d", de: "Spiegel BT, Potentiometer Vertikal oder Leitungen", ru: "Потенциометр вертикали правого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA7", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 167, hex: "0xA7", table: "f5747d", de: "Spiegel BT, Potentiometer Horizontal oder Leitungen", ru: "Потенциометр горизонтали правого зеркала или проводка" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA8", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 168, hex: "0xA8", table: "f5747d", de: "Unterbrechung Spiegelmotor FT Vertikal", ru: "Мотор привода левого зеркала по вертикали: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xA9", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 169, hex: "0xA9", table: "f5747d", de: "Kurzschluss Spiegelmotor FT Vertikal", ru: "Мотор привода левого зеркала по вертикали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAA", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 170, hex: "0xAA", table: "f5747d", de: "Unterbrechung Spiegelmotor FT Horizontal", ru: "Мотор привода левого зеркала по горизонтали: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAB", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 171, hex: "0xAB", table: "f5747d", de: "Kurzschluss Spiegelmotor FT Horizontal", ru: "Мотор привода левого зеркала по горизонтали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAC", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 172, hex: "0xAC", table: "f5747d", de: "Unterbrechung Spiegelmotor BT Vertikal", ru: "Мотор привода правого зеркала по вертикали: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAD", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 173, hex: "0xAD", table: "f5747d", de: "Kurzschluss Spiegelmotor BT Vertikal", ru: "Мотор привода правого зеркала по вертикали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAE", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 174, hex: "0xAE", table: "f5747d", de: "Unterbrechung Spiegelmotor BT Horizontal", ru: "Мотор привода правого зеркала по горизонтали: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xAF", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 175, hex: "0xAF", table: "f5747d", de: "Kurzschluss Spiegelmotor BT Horizontal", ru: "Мотор привода правого зеркала по горизонтали: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xB0", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 176, hex: "0xB0", table: "f5747d", de: "Unterbrechung Spiegelmotor FT Einklappen", ru: "Мотор складывания левого зеркала: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xB1", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 177, hex: "0xB1", table: "f5747d", de: "Kurzschluss Spiegelmotor FT Einklappen", ru: "Мотор складывания левого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xB2", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 178, hex: "0xB2", table: "f5747d", de: "Unterbrechung Spiegelmotor BT Einklappen", ru: "Мотор складывания правого зеркала: обрыв" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0xB3", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 179, hex: "0xB3", table: "f5747d", de: "Kurzschluss Spiegelmotor BT Einklappen", ru: "Мотор складывания правого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE3-GM4-GM6/0x00", module: "GM", addr: 0x00, variant: "ZKE3-GM4-GM6", dec: 0, hex: "0x00", table: "f5747d", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // GM / ZKE5 — Fehlerort, вариант ZKE5, массив `f5748e`
    Dtc { code: "GM/ZKE5/0x00", module: "GM", addr: 0x00, variant: "ZKE5", dec: 0, hex: "0x00", table: "f5748e", de: "Interner Fehler im Grundmodul V: interne Spannung", ru: "Внутренняя неисправность базового модуля V: внутреннее напряжение" },
    Dtc { code: "GM/ZKE5/0x04", module: "GM", addr: 0x00, variant: "ZKE5", dec: 4, hex: "0x04", table: "f5748e", de: "Energiesparmode gesetzt", ru: "Режим энергосбережения установлен" },
    Dtc { code: "GM/ZKE5/0x20", module: "GM", addr: 0x00, variant: "ZKE5", dec: 32, hex: "0x20", table: "f5748e", de: "Interner Fehler im Grundmodul V: Prozessor Watchdog", ru: "Внутренняя неисправность базового модуля V: сторожевой таймер процессора" },
    Dtc { code: "GM/ZKE5/0x21", module: "GM", addr: 0x00, variant: "ZKE5", dec: 33, hex: "0x21", table: "f5748e", de: "Interner Fehler im Grundmodul V: Prozessor ROM", ru: "Внутренняя неисправность базового модуля V: ПЗУ процессора" },
    Dtc { code: "GM/ZKE5/0x22", module: "GM", addr: 0x00, variant: "ZKE5", dec: 34, hex: "0x22", table: "f5748e", de: "Interner Fehler im Grundmodul V: Taktgeber", ru: "Внутренняя неисправность базового модуля V: тактовый генератор" },
    Dtc { code: "GM/ZKE5/0x23", module: "GM", addr: 0x00, variant: "ZKE5", dec: 35, hex: "0x23", table: "f5748e", de: "Interner Fehler im Grundmodul V: EEPROM", ru: "Внутренняя неисправность базового модуля V: EEPROM" },
    Dtc { code: "GM/ZKE5/0x47", module: "GM", addr: 0x00, variant: "ZKE5", dec: 71, hex: "0x47", table: "f5748e", de: "Interner Fehler im Grundmodul V: Prozessor Interrupt", ru: "Внутренняя неисправность базового модуля V: прерывание процессора" },
    Dtc { code: "GM/ZKE5/0x24", module: "GM", addr: 0x00, variant: "ZKE5", dec: 36, hex: "0x24", table: "f5748e", de: "Zentralverriegelung Relais Verriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле запирания: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/ZKE5/0x25", module: "GM", addr: 0x00, variant: "ZKE5", dec: 37, hex: "0x25", table: "f5748e", de: "Zentralverriegelung Relais Entriegeln: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле отпирания: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/ZKE5/0x26", module: "GM", addr: 0x00, variant: "ZKE5", dec: 38, hex: "0x26", table: "f5748e", de: "Zentralverriegelung Relais Sichern: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле постановки на охрану: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/ZKE5/0x27", module: "GM", addr: 0x00, variant: "ZKE5", dec: 39, hex: "0x27", table: "f5748e", de: "Zentralverriegelung Relais Verriegeln Fahrertuer: Oeffnerkontakt unterbricht oder Schliesserkontakt klebt", ru: "Реле запирания двери водителя: размыкающий контакт разомкнут или замыкающий контакт залип" },
    Dtc { code: "GM/ZKE5/0x28", module: "GM", addr: 0x00, variant: "ZKE5", dec: 40, hex: "0x28", table: "f5748e", de: "Zentralverriegelung: Relais zieht nicht an bei Verriegeln", ru: "Центральный замок: реле не срабатывает при запирании" },
    Dtc { code: "GM/ZKE5/0x29", module: "GM", addr: 0x00, variant: "ZKE5", dec: 41, hex: "0x29", table: "f5748e", de: "Zentralverriegelung: Relais zieht nicht an bei Entriegeln", ru: "Центральный замок: реле не срабатывает при отпирании" },
    Dtc { code: "GM/ZKE5/0x2A", module: "GM", addr: 0x00, variant: "ZKE5", dec: 42, hex: "0x2A", table: "f5748e", de: "Zentralverriegelung: Relais zieht nicht an bei Sichern", ru: "Центральный замок: реле не срабатывает при постановке на охрану" },
    Dtc { code: "GM/ZKE5/0x2B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 43, hex: "0x2B", table: "f5748e", de: "Zentralverriegelung: Relais zieht nicht an bei Verriegeln Fahrertuer", ru: "Центральный замок: реле не срабатывает при запирании двери водителя" },
    Dtc { code: "GM/ZKE5/0x2C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 44, hex: "0x2C", table: "f5748e", de: "Fensterheber: Relais klebt bei Fahrertuer", ru: "Стеклоподъёмник двери водителя: реле залипло" },
    Dtc { code: "GM/ZKE5/0x2D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 45, hex: "0x2D", table: "f5748e", de: "Fensterheber: Relais klebt bei Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: реле залипло" },
    Dtc { code: "GM/ZKE5/0x2E", module: "GM", addr: 0x00, variant: "ZKE5", dec: 46, hex: "0x2E", table: "f5748e", de: "Fensterheber: Relais klebt bei Fahrerseite hinten", ru: "Задний левый стеклоподъёмник: реле залипло" },
    Dtc { code: "GM/ZKE5/0x2F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 47, hex: "0x2F", table: "f5748e", de: "Fensterheber: Relais klebt bei Beifahrerseite hinten", ru: "Задний правый стеклоподъёмник: реле залипло" },
    Dtc { code: "GM/ZKE5/0x30", module: "GM", addr: 0x00, variant: "ZKE5", dec: 48, hex: "0x30", table: "f5748e", de: "K-Bus oder Steuergeraet fuer Instrumenten-Kombination (Gateway)", ru: "K-Bus или блок управления комбинации приборов (шлюз)" },
    Dtc { code: "GM/ZKE5/0x44", module: "GM", addr: 0x00, variant: "ZKE5", dec: 68, hex: "0x44", table: "f5748e", de: "Grundmodul V: uncodiert oder Codierung verloren", ru: "Базовый модуль V: не закодирован или кодировка утеряна" },
    Dtc { code: "GM/ZKE5/0x4B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 75, hex: "0x4B", table: "f5748e", de: "Interner Fehler im Grundmodul V: Checksum ROM", ru: "Внутренняя неисправность базового модуля V: контрольная сумма ПЗУ" },
    Dtc { code: "GM/ZKE5/0x31", module: "GM", addr: 0x00, variant: "ZKE5", dec: 49, hex: "0x31", table: "f5748e", de: "Wischerschalter (Potentiometer): Leitungsunterbrechung oder Kurzschluss gegen U-Batt", ru: "Выключатель стеклоочистителя (потенциометр): обрыв цепи или короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE5/0x32", module: "GM", addr: 0x00, variant: "ZKE5", dec: 50, hex: "0x32", table: "f5748e", de: "Wischerschalter (Potentiometer): Kurzschluss gegen Masse", ru: "Выключатель стеклоочистителя (потенциометр): короткое замыкание на массу" },
    Dtc { code: "GM/ZKE5/0x33", module: "GM", addr: 0x00, variant: "ZKE5", dec: 51, hex: "0x33", table: "f5748e", de: "Wischer: blockiert oder Rueckstellkontakt", ru: "Стеклоочиститель: блокировка или контакт возврата" },
    Dtc { code: "GM/ZKE5/0x36", module: "GM", addr: 0x00, variant: "ZKE5", dec: 54, hex: "0x36", table: "f5748e", de: "Wischer: Relais oder Leitung fuer Wischer ein", ru: "Стеклоочиститель: реле или провод включения" },
    Dtc { code: "GM/ZKE5/0x37", module: "GM", addr: 0x00, variant: "ZKE5", dec: 55, hex: "0x37", table: "f5748e", de: "Wischer: Relais fehlt oder Relais / Leitung fuer Wischerstufe 2", ru: "Стеклоочиститель: нет реле либо реле или провод 2-й ступени" },
    Dtc { code: "GM/ZKE5/0x38", module: "GM", addr: 0x00, variant: "ZKE5", dec: 56, hex: "0x38", table: "f5748e", de: "Wischer: Pumpe fuer Scheibenwaschen oder Behaelter leer", ru: "Стеклоочиститель: насос омывателя неисправен или бачок пуст" },
    Dtc { code: "GM/ZKE5/0x01", module: "GM", addr: 0x00, variant: "ZKE5", dec: 1, hex: "0x01", table: "f5748e", de: "Wischer: Sicherung fuer Pumpe, Innenlicht, Verbraucherabschaltung", ru: "Стеклоочиститель: предохранитель насоса, освещения салона и отключения потребителей" },
    Dtc { code: "GM/ZKE5/0x3A", module: "GM", addr: 0x00, variant: "ZKE5", dec: 58, hex: "0x3A", table: "f5748e", de: "Wischer: Relais Pumpe oder Leitung fuer Scheinwerferreinigung", ru: "Стеклоочиститель: реле насоса или провод омывателя фар" },
    Dtc { code: "GM/ZKE5/0x3B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 59, hex: "0x3B", table: "f5748e", de: "Innenlicht: Kurzschluss", ru: "Внутреннее освещение: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x48", module: "GM", addr: 0x00, variant: "ZKE5", dec: 72, hex: "0x48", table: "f5748e", de: "Innenlicht: Leitungsunterbrechung", ru: "Внутреннее освещение: обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x49", module: "GM", addr: 0x00, variant: "ZKE5", dec: 73, hex: "0x49", table: "f5748e", de: "Verbraucherabschaltung 2: Kurzschluss gegen U-Batt", ru: "Отключение потребителей 2: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE5/0x3C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 60, hex: "0x3C", table: "f5748e", de: "Verbraucherabschaltung 2: Kurzschluss gegen Masse", ru: "Отключение потребителей 2: короткое замыкание на массу" },
    Dtc { code: "GM/ZKE5/0x4A", module: "GM", addr: 0x00, variant: "ZKE5", dec: 74, hex: "0x4A", table: "f5748e", de: "Verbraucherabschaltung 1: Kurzschluss gegen Masse", ru: "Отключение потребителей 1: короткое замыкание на массу" },
    Dtc { code: "GM/ZKE5/0x02", module: "GM", addr: 0x00, variant: "ZKE5", dec: 2, hex: "0x02", table: "f5748e", de: "Zentralverriegelung: Sicherung", ru: "Центральный замок: предохранитель" },
    Dtc { code: "GM/ZKE5/0x03", module: "GM", addr: 0x00, variant: "ZKE5", dec: 3, hex: "0x03", table: "f5748e", de: "Zentralverriegelung: Crash-Eingang dauernd aktiv", ru: "Центральный замок: вход сигнала удара постоянно активен" },
    Dtc { code: "GM/ZKE5/0x45", module: "GM", addr: 0x00, variant: "ZKE5", dec: 69, hex: "0x45", table: "f5748e", de: "Zentralverriegelung: Schlosskontakt Fahrertuer", ru: "Контакт замка двери водителя" },
    Dtc { code: "GM/ZKE5/0x46", module: "GM", addr: 0x00, variant: "ZKE5", dec: 70, hex: "0x46", table: "f5748e", de: "Zentralverriegelung: Schlosskontakt Beifahrertuer", ru: "Контакт замка двери пассажира" },
    Dtc { code: "GM/ZKE5/0x3D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 61, hex: "0x3D", table: "f5748e", de: "Zentralverriegelung: Kurzschluss oder Leitungsunterbrechung bei Antrieb Heckklappe", ru: "Привод крышки багажника: короткое замыкание или обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x3F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 63, hex: "0x3F", table: "f5748e", de: "Zentralverriegelung: Kurzschluss gegen Masse oder Leitungsunterbrechung bei Relais fuer Entriegeln Heckscheibe", ru: "Реле разблокировки крышки багажника: короткое замыкание на массу или обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x06", module: "GM", addr: 0x00, variant: "ZKE5", dec: 6, hex: "0x06", table: "f5748e", de: "Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen U-Batt", ru: "Сирена, радиодатчик объёма, датчик наклона или провод STDWA: короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE5/0x07", module: "GM", addr: 0x00, variant: "ZKE5", dec: 7, hex: "0x07", table: "f5748e", de: "Diebstahlwarnanlage: Sirene, Funkinnenraumschutz, Neigungsgeber oder Leitung STDWA Kurzschluss gegen Masse oder Leitungsunterbrechung", ru: "Сирена, радиодатчик объёма, датчик наклона или провод STDWA: короткое замыкание на массу или обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x41", module: "GM", addr: 0x00, variant: "ZKE5", dec: 65, hex: "0x41", table: "f5748e", de: "Diebstahlwarnanlage: Neigungsgeber", ru: "Датчик наклона" },
    Dtc { code: "GM/ZKE5/0x42", module: "GM", addr: 0x00, variant: "ZKE5", dec: 66, hex: "0x42", table: "f5748e", de: "Diebstahlwarnanlage: Innenraumschutz", ru: "Датчик объёма салона" },
    Dtc { code: "GM/ZKE5/0x43", module: "GM", addr: 0x00, variant: "ZKE5", dec: 67, hex: "0x43", table: "f5748e", de: "Diebstahlwarnanlage: Innenraumschutz hinten", ru: "Датчик объёма салона, задняя часть" },
    Dtc { code: "GM/ZKE5/0x08", module: "GM", addr: 0x00, variant: "ZKE5", dec: 8, hex: "0x08", table: "f5748e", de: "Fensterheber: Sicherung", ru: "Стеклоподъёмники: предохранитель" },
    Dtc { code: "GM/ZKE5/0x09", module: "GM", addr: 0x00, variant: "ZKE5", dec: 9, hex: "0x09", table: "f5748e", de: "Fensterheber: Unterbrechung Motor oder Relais Fahrertuer", ru: "Стеклоподъёмник двери водителя: обрыв мотора или реле" },
    Dtc { code: "GM/ZKE5/0x0A", module: "GM", addr: 0x00, variant: "ZKE5", dec: 10, hex: "0x0A", table: "f5748e", de: "Fensterheber: Unterbrechung Motor oder Relais Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: обрыв мотора или реле" },
    Dtc { code: "GM/ZKE5/0x0D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 13, hex: "0x0D", table: "f5748e", de: "Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrertuer", ru: "Стеклоподъёмник двери водителя: обрыв защитной планки антизажима или рассинхронизация электроники EKS" },
    Dtc { code: "GM/ZKE5/0x0E", module: "GM", addr: 0x00, variant: "ZKE5", dec: 14, hex: "0x0E", table: "f5748e", de: "Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrertuer", ru: "Стеклоподъёмник двери пассажира: обрыв защитной планки антизажима или рассинхронизация электроники EKS" },
    Dtc { code: "GM/ZKE5/0x0B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 11, hex: "0x0B", table: "f5748e", de: "Fensterheber: Unterbrechung Motor oder Relais Fahrerseite hinten", ru: "Задний левый стеклоподъёмник: обрыв мотора или реле" },
    Dtc { code: "GM/ZKE5/0x0C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 12, hex: "0x0C", table: "f5748e", de: "Fensterheber: Unterbrechung Motor oder Relais Beifahrerseite hinten", ru: "Задний правый стеклоподъёмник: обрыв мотора или реле" },
    Dtc { code: "GM/ZKE5/0x0F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 15, hex: "0x0F", table: "f5748e", de: "Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Fahrerseite hinten", ru: "Задний левый стеклоподъёмник: обрыв защитной планки антизажима или рассинхронизация электроники EKS" },
    Dtc { code: "GM/ZKE5/0x10", module: "GM", addr: 0x00, variant: "ZKE5", dec: 16, hex: "0x10", table: "f5748e", de: "Fensterheber: Unterbrechung Einklemmschutzleiste oder Denormierung/Fehler EKS-Elektronik Beifahrerseite hinten", ru: "Задний правый стеклоподъёмник: обрыв защитной планки антизажима или рассинхронизация электроники EKS" },
    Dtc { code: "GM/ZKE5/0x4C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 76, hex: "0x4C", table: "f5748e", de: "Beifahrerspiegel: Interner Fehler: Timer Watchdog", ru: "Правое зеркало: внутренняя неисправность — сторожевой таймер" },
    Dtc { code: "GM/ZKE5/0x4D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 77, hex: "0x4D", table: "f5748e", de: "Beifahrerspiegel: Unterbrechung Heizung", ru: "Обогрев правого зеркала: обрыв" },
    Dtc { code: "GM/ZKE5/0x4E", module: "GM", addr: 0x00, variant: "ZKE5", dec: 78, hex: "0x4E", table: "f5748e", de: "Beifahrerspiegel: Kurzschluss Heizung", ru: "Обогрев правого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x4F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 79, hex: "0x4F", table: "f5748e", de: "Beifahrerspiegel: Potentiometer Achse 1/3", ru: "Потенциометр правого зеркала, ось 1/3" },
    Dtc { code: "GM/ZKE5/0x50", module: "GM", addr: 0x00, variant: "ZKE5", dec: 80, hex: "0x50", table: "f5748e", de: "Beifahrerspiegel: Potentiometer Achse 2/4", ru: "Потенциометр правого зеркала, ось 2/4" },
    Dtc { code: "GM/ZKE5/0x51", module: "GM", addr: 0x00, variant: "ZKE5", dec: 81, hex: "0x51", table: "f5748e", de: "Beifahrerspiegel: Unterbrechung Motor Achse 1/3", ru: "Мотор правого зеркала, ось 1/3: обрыв" },
    Dtc { code: "GM/ZKE5/0x52", module: "GM", addr: 0x00, variant: "ZKE5", dec: 82, hex: "0x52", table: "f5748e", de: "Beifahrerspiegel: Kurzschluss Motor Achse 1/3", ru: "Мотор правого зеркала, ось 1/3: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x53", module: "GM", addr: 0x00, variant: "ZKE5", dec: 83, hex: "0x53", table: "f5748e", de: "Beifahrerspiegel: Unterbrechung Motor Achse 2/4", ru: "Мотор правого зеркала, ось 2/4: обрыв" },
    Dtc { code: "GM/ZKE5/0x54", module: "GM", addr: 0x00, variant: "ZKE5", dec: 84, hex: "0x54", table: "f5748e", de: "Beifahrerspiegel: Kurzschluss Motor Achse 2/4", ru: "Мотор правого зеркала, ось 2/4: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x55", module: "GM", addr: 0x00, variant: "ZKE5", dec: 85, hex: "0x55", table: "f5748e", de: "Beifahrerspiegel: Unterbrechung Motor Einklappen", ru: "Мотор складывания правого зеркала: обрыв" },
    Dtc { code: "GM/ZKE5/0x56", module: "GM", addr: 0x00, variant: "ZKE5", dec: 86, hex: "0x56", table: "f5748e", de: "Beifahrerspiegel: Kurzschluss Motor Einklappen", ru: "Мотор складывания правого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x5B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 91, hex: "0x5B", table: "f5748e", de: "Fahrerspiegel: Interner Fehler: Timer Watchdog", ru: "Левое зеркало: внутренняя неисправность — сторожевой таймер" },
    Dtc { code: "GM/ZKE5/0x5C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 92, hex: "0x5C", table: "f5748e", de: "Fahrerspiegel: Unterbrechung Heizung", ru: "Обогрев левого зеркала: обрыв" },
    Dtc { code: "GM/ZKE5/0x5D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 93, hex: "0x5D", table: "f5748e", de: "Fahrerspiegel: Kurzschluss Heizung", ru: "Обогрев левого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x5E", module: "GM", addr: 0x00, variant: "ZKE5", dec: 94, hex: "0x5E", table: "f5748e", de: "Fahrerspiegel: Potentiometer Achse 1/3", ru: "Потенциометр левого зеркала, ось 1/3" },
    Dtc { code: "GM/ZKE5/0x5F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 95, hex: "0x5F", table: "f5748e", de: "Fahrerspiegel: Potentiometer Achse 2/4", ru: "Потенциометр левого зеркала, ось 2/4" },
    Dtc { code: "GM/ZKE5/0x60", module: "GM", addr: 0x00, variant: "ZKE5", dec: 96, hex: "0x60", table: "f5748e", de: "Fahrerspiegel: Unterbrechung Motor Achse 1/3", ru: "Мотор левого зеркала, ось 1/3: обрыв" },
    Dtc { code: "GM/ZKE5/0x61", module: "GM", addr: 0x00, variant: "ZKE5", dec: 97, hex: "0x61", table: "f5748e", de: "Fahrerspiegel: Kurzschluss Motor Achse 1/3", ru: "Мотор левого зеркала, ось 1/3: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x62", module: "GM", addr: 0x00, variant: "ZKE5", dec: 98, hex: "0x62", table: "f5748e", de: "Fahrerspiegel: Unterbrechung Motor Achse 2/4", ru: "Мотор левого зеркала, ось 2/4: обрыв" },
    Dtc { code: "GM/ZKE5/0x63", module: "GM", addr: 0x00, variant: "ZKE5", dec: 99, hex: "0x63", table: "f5748e", de: "Fahrerspiegel: Kurzschluss Motor Achse 2/4", ru: "Мотор левого зеркала, ось 2/4: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x64", module: "GM", addr: 0x00, variant: "ZKE5", dec: 100, hex: "0x64", table: "f5748e", de: "Fahrerspiegel: Unterbrechung Motor Einklappen", ru: "Мотор складывания левого зеркала: обрыв" },
    Dtc { code: "GM/ZKE5/0x65", module: "GM", addr: 0x00, variant: "ZKE5", dec: 101, hex: "0x65", table: "f5748e", de: "Fahrerspiegel: Kurzschluss Motor Einklappen", ru: "Мотор складывания левого зеркала: короткое замыкание" },
    Dtc { code: "GM/ZKE5/0x6A", module: "GM", addr: 0x00, variant: "ZKE5", dec: 106, hex: "0x6A", table: "f5748e", de: "keine Antwort Schalterblock", ru: "Нет ответа от блока выключателей" },
    Dtc { code: "GM/ZKE5/0x6B", module: "GM", addr: 0x00, variant: "ZKE5", dec: 107, hex: "0x6B", table: "f5748e", de: "keine Antwort Beifahrerspiegel", ru: "Нет ответа от правого зеркала" },
    Dtc { code: "GM/ZKE5/0x6C", module: "GM", addr: 0x00, variant: "ZKE5", dec: 108, hex: "0x6C", table: "f5748e", de: "keine Antwort Fahrerspiegel", ru: "Нет ответа от левого зеркала" },
    Dtc { code: "GM/ZKE5/0x6D", module: "GM", addr: 0x00, variant: "ZKE5", dec: 109, hex: "0x6D", table: "f5748e", de: "Fensterheberschalter VL Signal ungültig", ru: "Выключатель стеклоподъёмника передний левый: сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x6E", module: "GM", addr: 0x00, variant: "ZKE5", dec: 110, hex: "0x6E", table: "f5748e", de: "Fensterheberschalter VR Signal ungültig", ru: "Выключатель стеклоподъёмника передний правый: сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x6F", module: "GM", addr: 0x00, variant: "ZKE5", dec: 111, hex: "0x6F", table: "f5748e", de: "Fensterheberschalter HL Signal ungültig", ru: "Выключатель стеклоподъёмника задний левый: сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x70", module: "GM", addr: 0x00, variant: "ZKE5", dec: 112, hex: "0x70", table: "f5748e", de: "Fensterheberschalter HR Signal ungültig", ru: "Выключатель стеклоподъёмника задний правый: сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x71", module: "GM", addr: 0x00, variant: "ZKE5", dec: 113, hex: "0x71", table: "f5748e", de: "Spiegelverstellschalter (Horizontal) Signal ungültig", ru: "Выключатель регулировки зеркал (горизонталь): сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x72", module: "GM", addr: 0x00, variant: "ZKE5", dec: 114, hex: "0x72", table: "f5748e", de: "Spiegelverstellschalter (Vertikal) Signal ungültig", ru: "Выключатель регулировки зеркал (вертикаль): сигнал недостоверен" },
    Dtc { code: "GM/ZKE5/0x73", module: "GM", addr: 0x00, variant: "ZKE5", dec: 115, hex: "0x73", table: "f5748e", de: "Linke Spritzdüsenheizung Kurzschluss gegen Masse", ru: "Обогрев форсунок омывателя слева: короткое замыкание на массу" },
    Dtc { code: "GM/ZKE5/0x74", module: "GM", addr: 0x00, variant: "ZKE5", dec: 116, hex: "0x74", table: "f5748e", de: "Linke Spritzdüsenheizung Leitungsunterbrechung", ru: "Обогрев форсунок омывателя слева: обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x75", module: "GM", addr: 0x00, variant: "ZKE5", dec: 117, hex: "0x75", table: "f5748e", de: "Rechte Spritzdüsenheizung Kurzschluss gegen Masse", ru: "Обогрев форсунок омывателя справа: короткое замыкание на массу" },
    Dtc { code: "GM/ZKE5/0x76", module: "GM", addr: 0x00, variant: "ZKE5", dec: 118, hex: "0x76", table: "f5748e", de: "Rechte Spritzdüsenheizung Leitungsunterbrechung", ru: "Обогрев форсунок омывателя справа: обрыв цепи" },
    Dtc { code: "GM/ZKE5/0x77", module: "GM", addr: 0x00, variant: "ZKE5", dec: 119, hex: "0x77", table: "f5748e", de: "Vorfeldleuchte Kurzschluss gegen Masse oder Unterbrechung oder Kurzschluss gegen U-Batt", ru: "Фонарь подсветки зоны входа: короткое замыкание на массу, обрыв или короткое замыкание на плюс бортсети" },
    Dtc { code: "GM/ZKE5/0x78", module: "GM", addr: 0x00, variant: "ZKE5", dec: 120, hex: "0x78", table: "f5748e", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // GM / STATUS — Статус: бит 0x20 второго байта, массив `f5745b`
    Dtc { code: "GM/STATUS/0x00", module: "GM", addr: 0x00, variant: "STATUS", dec: 0, hex: "0x00", table: "f5745b", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "GM/STATUS/0x20", module: "GM", addr: 0x00, variant: "STATUS", dec: 32, hex: "0x20", table: "f5745b", de: "statischer Fehler", ru: "Постоянная неисправность" },
    // GM / STATUS-UNUSED — Статус активно/неактивно — НЕ ИСПОЛЬЗУЕТСЯ, массив `f5746c`
    Dtc { code: "GM/STATUS-UNUSED/0x00", module: "GM", addr: 0x00, variant: "STATUS-UNUSED", dec: 0, hex: "0x00", table: "f5746c", de: "Fehler aktiv", ru: "Неисправность активна" },
    Dtc { code: "GM/STATUS-UNUSED/0x80", module: "GM", addr: 0x00, variant: "STATUS-UNUSED", dec: 128, hex: "0x80", table: "f5746c", de: "Fehler inaktiv", ru: "Неисправность неактивна" },
    // IHKA / IHKA38 — Fehlerort, вариант IHKA38, массив `f5753c`
    Dtc { code: "IHKA/IHKA38/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 0, hex: "0x00", table: "f5753c", de: "Belueftungsklappenmotor links", ru: "Мотор заслонки вентиляции левый" },
    Dtc { code: "IHKA/IHKA38/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 1, hex: "0x01", table: "f5753c", de: "Belueftungsklappenmotor rechts", ru: "Мотор заслонки вентиляции правый" },
    Dtc { code: "IHKA/IHKA38/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 2, hex: "0x02", table: "f5753c", de: "Umluftklappenmotor", ru: "Мотор заслонки рециркуляции" },
    Dtc { code: "IHKA/IHKA38/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 3, hex: "0x03", table: "f5753c", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA38/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 4, hex: "0x04", table: "f5753c", de: "Fussraumklappenmotor links", ru: "Мотор заслонки пространства для ног левый" },
    Dtc { code: "IHKA/IHKA38/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 5, hex: "0x05", table: "f5753c", de: "Fussraumklappenmotor rechts", ru: "Мотор заслонки пространства для ног правый" },
    Dtc { code: "IHKA/IHKA38/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 6, hex: "0x06", table: "f5753c", de: "Schichtungsklappenmotor links", ru: "Мотор заслонки разделения потоков левый" },
    Dtc { code: "IHKA/IHKA38/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 7, hex: "0x07", table: "f5753c", de: "Schichtungsklappenmotor rechts", ru: "Мотор заслонки разделения потоков правый" },
    Dtc { code: "IHKA/IHKA38/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 8, hex: "0x08", table: "f5753c", de: "Fondraumklappenmotor", ru: "Мотор заслонки заднего отсека" },
    Dtc { code: "IHKA/IHKA38/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 9, hex: "0x09", table: "f5753c", de: "frei 0x09", ru: "Не занято (0x09)" },
    Dtc { code: "IHKA/IHKA38/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 10, hex: "0x0A", table: "f5753c", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKA38/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 11, hex: "0x0B", table: "f5753c", de: "Frischluftklappenmotor IHKR", ru: "Мотор заслонки приточного воздуха IHKR" },
    Dtc { code: "IHKA/IHKA38/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 12, hex: "0x0C", table: "f5753c", de: "Zentralantrieb IHKR", ru: "Центральный привод IHKR" },
    Dtc { code: "IHKA/IHKA38/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 13, hex: "0x0D", table: "f5753c", de: "Geblaesepotentiometer links", ru: "Потенциометр вентилятора левый" },
    Dtc { code: "IHKA/IHKA38/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 14, hex: "0x0E", table: "f5753c", de: "Geblaesepotentiometer rechts", ru: "Потенциометр вентилятора правый" },
    Dtc { code: "IHKA/IHKA38/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 15, hex: "0x0F", table: "f5753c", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA38/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 16, hex: "0x10", table: "f5753c", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKA38/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 17, hex: "0x11", table: "f5753c", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKA38/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 18, hex: "0x12", table: "f5753c", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA38/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 19, hex: "0x13", table: "f5753c", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA38/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 20, hex: "0x14", table: "f5753c", de: "Geblaesepotentiometer IHKR", ru: "Потенциометр вентилятора IHKR" },
    Dtc { code: "IHKA/IHKA38/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 21, hex: "0x15", table: "f5753c", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKA38/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 22, hex: "0x16", table: "f5753c", de: "Potentiometer Luftverteilung IHKR", ru: "Потенциометр распределения воздуха IHKR" },
    Dtc { code: "IHKA/IHKA38/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 23, hex: "0x17", table: "f5753c", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKA38/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 24, hex: "0x18", table: "f5753c", de: "frei 0x18", ru: "Не занято (0x18)" },
    Dtc { code: "IHKA/IHKA38/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 25, hex: "0x19", table: "f5753c", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA38/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 26, hex: "0x1A", table: "f5753c", de: "DME-KO", ru: "DME-KO (сигнал отключения компрессора)" },
    Dtc { code: "IHKA/IHKA38/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 27, hex: "0x1B", table: "f5753c", de: "DME-AC", ru: "DME-AC (сигнал разрешения кондиционера)" },
    Dtc { code: "IHKA/IHKA38/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 28, hex: "0x1C", table: "f5753c", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKA38/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 29, hex: "0x1D", table: "f5753c", de: "Fondraumschalter", ru: "Выключатель заднего отсека" },
    Dtc { code: "IHKA/IHKA38/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 30, hex: "0x1E", table: "f5753c", de: "frei 0x1E", ru: "Не занято (0x1E)" },
    Dtc { code: "IHKA/IHKA38/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 31, hex: "0x1F", table: "f5753c", de: "frei 0x1F", ru: "Не занято (0x1F)" },
    Dtc { code: "IHKA/IHKA38/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 32, hex: "0x20", table: "f5753c", de: "Belueftungstemperaturfuehler links", ru: "Датчик температуры вентиляции левый" },
    Dtc { code: "IHKA/IHKA38/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 33, hex: "0x21", table: "f5753c", de: "Belueftungstemperaturfuehler rechts", ru: "Датчик температуры вентиляции правый" },
    Dtc { code: "IHKA/IHKA38/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 34, hex: "0x22", table: "f5753c", de: "Schichtungspotentiometer vorne", ru: "Потенциометр разделения потоков передний" },
    Dtc { code: "IHKA/IHKA38/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 35, hex: "0x23", table: "f5753c", de: "Schichtungspotentiometer hinten", ru: "Потенциометр разделения потоков задний" },
    Dtc { code: "IHKA/IHKA38/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 36, hex: "0x24", table: "f5753c", de: "LED Heckscheibenheizung IHKR", ru: "Светодиод обогрева заднего стекла IHKR" },
    Dtc { code: "IHKA/IHKA38/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 37, hex: "0x25", table: "f5753c", de: "LED Klima IHKR", ru: "Светодиод кондиционера IHKR" },
    Dtc { code: "IHKA/IHKA38/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 38, hex: "0x26", table: "f5753c", de: "LED Umluft IHKR", ru: "Светодиод рециркуляции IHKR" },
    Dtc { code: "IHKA/IHKA38/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 39, hex: "0x27", table: "f5753c", de: "frei 0x27", ru: "Не занято (0x27)" },
    Dtc { code: "IHKA/IHKA38/0x28", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 40, hex: "0x28", table: "f5753c", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA38/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 41, hex: "0x29", table: "f5753c", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKA38/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 42, hex: "0x2A", table: "f5753c", de: "Relais Frontscheibenheizung", ru: "Реле обогрева лобового стекла" },
    Dtc { code: "IHKA/IHKA38/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 43, hex: "0x2B", table: "f5753c", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA38/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 44, hex: "0x2C", table: "f5753c", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKA38/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 45, hex: "0x2D", table: "f5753c", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA38/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 46, hex: "0x2E", table: "f5753c", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKA38/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 47, hex: "0x2F", table: "f5753c", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKA38/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 48, hex: "0x30", table: "f5753c", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKA38/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 49, hex: "0x31", table: "f5753c", de: "Standheizung Weckleitung", ru: "Автономный отопитель: сигнал пробуждения" },
    Dtc { code: "IHKA/IHKA38/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 50, hex: "0x32", table: "f5753c", de: "Stellgroesse Y links", ru: "Величина регулирования Y, левая" },
    Dtc { code: "IHKA/IHKA38/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 51, hex: "0x33", table: "f5753c", de: "Stellgroesse Y rechts", ru: "Величина регулирования Y, правая" },
    Dtc { code: "IHKA/IHKA38/0x34", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 52, hex: "0x34", table: "f5753c", de: "Waermetauschersolltemperatur links", ru: "Заданная температура теплообменника, левая" },
    Dtc { code: "IHKA/IHKA38/0x35", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 53, hex: "0x35", table: "f5753c", de: "Waermetauschersolltemperatur rechts", ru: "Заданная температура теплообменника, правая" },
    Dtc { code: "IHKA/IHKA38/0x36", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 54, hex: "0x36", table: "f5753c", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/IHKA38/0x37", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 55, hex: "0x37", table: "f5753c", de: "Fahrzeuggeschwindigkeit", ru: "Скорость автомобиля" },
    Dtc { code: "IHKA/IHKA38/0x38", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 56, hex: "0x38", table: "f5753c", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKA38/0x39", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 57, hex: "0x39", table: "f5753c", de: "Motordrehzahl", ru: "Частота вращения двигателя" },
    Dtc { code: "IHKA/IHKA38/0x3A", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 58, hex: "0x3A", table: "f5753c", de: "Klemme 58 g", ru: "Клемма 58g" },
    Dtc { code: "IHKA/IHKA38/0x3B", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 59, hex: "0x3B", table: "f5753c", de: "Motorhaube offen", ru: "Капот открыт" },
    Dtc { code: "IHKA/IHKA38/0x3C", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 60, hex: "0x3C", table: "f5753c", de: "Rueckwaertsgang eingelegt", ru: "Включена передача заднего хода" },
    Dtc { code: "IHKA/IHKA38/0x3D", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 61, hex: "0x3D", table: "f5753c", de: "Motor laeuft", ru: "Двигатель работает" },
    Dtc { code: "IHKA/IHKA38/0x3E", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 62, hex: "0x3E", table: "f5753c", de: "Standlueftung ein/aus", ru: "Вентиляция на стоянке: включение и выключение" },
    Dtc { code: "IHKA/IHKA38/0x3F", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 63, hex: "0x3F", table: "f5753c", de: "Standheizung ein/aus", ru: "Автономный отопитель: включение и выключение" },
    Dtc { code: "IHKA/IHKA38/0x40", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 64, hex: "0x40", table: "f5753c", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA38/0x41", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 65, hex: "0x41", table: "f5753c", de: "Eichschalter IHKR", ru: "Калибровочный выключатель IHKR" },
    Dtc { code: "IHKA/IHKA38/0x42", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 66, hex: "0x42", table: "f5753c", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA38/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA38", dec: 255, hex: "0xFF", table: "f5753c", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA39 — Fehlerort, варианты IHKA39 / IHKA39 2..4, массив `f5756f`
    Dtc { code: "IHKA/IHKA39/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 0, hex: "0x00", table: "f5756f", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKA39/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 1, hex: "0x01", table: "f5756f", de: "Umluftklappenmotor", ru: "Мотор заслонки рециркуляции" },
    Dtc { code: "IHKA/IHKA39/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 2, hex: "0x02", table: "f5756f", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKA39/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 3, hex: "0x03", table: "f5756f", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA39/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 4, hex: "0x04", table: "f5756f", de: "Fondraumklappenmotor", ru: "Мотор заслонки заднего отсека" },
    Dtc { code: "IHKA/IHKA39/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 5, hex: "0x05", table: "f5756f", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKA39/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 6, hex: "0x06", table: "f5756f", de: "Latentwaermespeicher Temperaturfuehler", ru: "Датчик температуры теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 7, hex: "0x07", table: "f5756f", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKA39/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 8, hex: "0x08", table: "f5756f", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKA39/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 9, hex: "0x09", table: "f5756f", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA39/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 10, hex: "0x0A", table: "f5756f", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA39/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 11, hex: "0x0B", table: "f5756f", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKA39/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 12, hex: "0x0C", table: "f5756f", de: "frei 0x0C", ru: "Не занято (0x0C)" },
    Dtc { code: "IHKA/IHKA39/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 13, hex: "0x0D", table: "f5756f", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA39/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 14, hex: "0x0E", table: "f5756f", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA39/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 15, hex: "0x0F", table: "f5756f", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKA39/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 16, hex: "0x10", table: "f5756f", de: "Relais Spritzduesenheizung", ru: "Реле обогрева форсунок омывателя" },
    Dtc { code: "IHKA/IHKA39/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 17, hex: "0x11", table: "f5756f", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA39/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 18, hex: "0x12", table: "f5756f", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKA39/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 19, hex: "0x13", table: "f5756f", de: "DME-KO", ru: "DME-KO (сигнал отключения компрессора)" },
    Dtc { code: "IHKA/IHKA39/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 20, hex: "0x14", table: "f5756f", de: "DME-AC", ru: "DME-AC (сигнал разрешения кондиционера)" },
    Dtc { code: "IHKA/IHKA39/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 21, hex: "0x15", table: "f5756f", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA39/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 22, hex: "0x16", table: "f5756f", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKA39/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 23, hex: "0x17", table: "f5756f", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKA39/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 24, hex: "0x18", table: "f5756f", de: "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil", ru: "Автономный отопитель, запорный клапан или переключающий клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 25, hex: "0x19", table: "f5756f", de: "Standheizung Weckleitung", ru: "Автономный отопитель: сигнал пробуждения" },
    Dtc { code: "IHKA/IHKA39/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 26, hex: "0x1A", table: "f5756f", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA39/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 27, hex: "0x1B", table: "f5756f", de: "Stellgroesse Y links", ru: "Величина регулирования Y, левая" },
    Dtc { code: "IHKA/IHKA39/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 28, hex: "0x1C", table: "f5756f", de: "Stellgroesse Y rechts", ru: "Величина регулирования Y, правая" },
    Dtc { code: "IHKA/IHKA39/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 29, hex: "0x1D", table: "f5756f", de: "Waermetauschersolltemperatur links", ru: "Заданная температура теплообменника, левая" },
    Dtc { code: "IHKA/IHKA39/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 30, hex: "0x1E", table: "f5756f", de: "Waermetauschersolltemperatur rechts", ru: "Заданная температура теплообменника, правая" },
    Dtc { code: "IHKA/IHKA39/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 31, hex: "0x1F", table: "f5756f", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/IHKA39/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 32, hex: "0x20", table: "f5756f", de: "Fahrzeuggeschwindigkeit", ru: "Скорость автомобиля" },
    Dtc { code: "IHKA/IHKA39/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 33, hex: "0x21", table: "f5756f", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKA39/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 34, hex: "0x22", table: "f5756f", de: "Motordrehzahl", ru: "Частота вращения двигателя" },
    Dtc { code: "IHKA/IHKA39/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 35, hex: "0x23", table: "f5756f", de: "Klemme 58g", ru: "Клемма 58g" },
    Dtc { code: "IHKA/IHKA39/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 36, hex: "0x24", table: "f5756f", de: "LCD Hinterleuchtung", ru: "Подсветка ЖК-дисплея" },
    Dtc { code: "IHKA/IHKA39/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 37, hex: "0x25", table: "f5756f", de: "Latentwaermespeicher Absperrventil", ru: "Запорный клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 38, hex: "0x26", table: "f5756f", de: "Motor laeuft", ru: "Двигатель работает" },
    Dtc { code: "IHKA/IHKA39/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 39, hex: "0x27", table: "f5756f", de: "Standlueftung ein/aus", ru: "Вентиляция на стоянке: включение и выключение" },
    Dtc { code: "IHKA/IHKA39/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 39, hex: "0x27", table: "f5756f", de: "Standheizung ein/aus", ru: "Автономный отопитель: включение и выключение" },
    Dtc { code: "IHKA/IHKA39/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 41, hex: "0x29", table: "f5756f", de: "Zuheizer", ru: "Дополнительный отопитель" },
    Dtc { code: "IHKA/IHKA39/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 42, hex: "0x2A", table: "f5756f", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKA39/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 43, hex: "0x2B", table: "f5756f", de: "Versorgungsspannung Fondraumpotentiometer", ru: "Напряжение питания потенциометра заднего отсека" },
    Dtc { code: "IHKA/IHKA39/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 44, hex: "0x2C", table: "f5756f", de: "frei 0x2C", ru: "Не занято (0x2C)" },
    Dtc { code: "IHKA/IHKA39/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 45, hex: "0x2D", table: "f5756f", de: "Fondraumpotentiometer", ru: "Потенциометр заднего отсека" },
    Dtc { code: "IHKA/IHKA39/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 46, hex: "0x2E", table: "f5756f", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA39/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA39", dec: 47, hex: "0x2F", table: "f5756f", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA46 — Fehlerort, варианты IHKA46 / IHKA46 2, массив `j`
    Dtc { code: "IHKA/IHKA46/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 0, hex: "0x00", table: "j", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKA46/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 1, hex: "0x01", table: "j", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA46/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 2, hex: "0x02", table: "j", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKA46/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 3, hex: "0x03", table: "j", de: "Frischluft/Umluftklappenmotor links", ru: "Мотор заслонки приточного воздуха и рециркуляции левый" },
    Dtc { code: "IHKA/IHKA46/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 4, hex: "0x04", table: "j", de: "Frischluft/Umluftklappenmotor rechts", ru: "Мотор заслонки приточного воздуха и рециркуляции правый" },
    Dtc { code: "IHKA/IHKA46/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 5, hex: "0x05", table: "j", de: "frei 5", ru: "Не занято (5)" },
    Dtc { code: "IHKA/IHKA46/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 6, hex: "0x06", table: "j", de: "Drucksensor, AUC Versorgung", ru: "Датчик давления, питание AUC" },
    Dtc { code: "IHKA/IHKA46/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 7, hex: "0x07", table: "j", de: "frei 7", ru: "Не занято (7)" },
    Dtc { code: "IHKA/IHKA46/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 8, hex: "0x08", table: "j", de: "frei 8", ru: "Не занято (8)" },
    Dtc { code: "IHKA/IHKA46/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 9, hex: "0x09", table: "j", de: "frei 9", ru: "Не занято (9)" },
    Dtc { code: "IHKA/IHKA46/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 10, hex: "0x0A", table: "j", de: "frei 10", ru: "Не занято (10)" },
    Dtc { code: "IHKA/IHKA46/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 11, hex: "0x0B", table: "j", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA46/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 12, hex: "0x0C", table: "j", de: "frei 12", ru: "Не занято (12)" },
    Dtc { code: "IHKA/IHKA46/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 13, hex: "0x0D", table: "j", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/IHKA46/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 14, hex: "0x0E", table: "j", de: "frei 14", ru: "Не занято (14)" },
    Dtc { code: "IHKA/IHKA46/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 15, hex: "0x0F", table: "j", de: "frei 15", ru: "Не занято (15)" },
    Dtc { code: "IHKA/IHKA46/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 16, hex: "0x10", table: "j", de: "frei 16", ru: "Не занято (16)" },
    Dtc { code: "IHKA/IHKA46/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 17, hex: "0x11", table: "j", de: "frei 17", ru: "Не занято (17)" },
    Dtc { code: "IHKA/IHKA46/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 18, hex: "0x12", table: "j", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA46/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 19, hex: "0x13", table: "j", de: "frei 19", ru: "Не занято (19)" },
    Dtc { code: "IHKA/IHKA46/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 20, hex: "0x14", table: "j", de: "frei 20", ru: "Не занято (20)" },
    Dtc { code: "IHKA/IHKA46/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 21, hex: "0x15", table: "j", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA46/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 22, hex: "0x16", table: "j", de: "Zuheizer, Relais Frontscheibenheizung", ru: "Дополнительный отопитель, реле обогрева лобового стекла" },
    Dtc { code: "IHKA/IHKA46/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 23, hex: "0x17", table: "j", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA46/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 24, hex: "0x18", table: "j", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/IHKA46/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 25, hex: "0x19", table: "j", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA46/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 26, hex: "0x1A", table: "j", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKA46/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 27, hex: "0x1B", table: "j", de: "Kommunikation mit dem Zuheizer", ru: "Связь с дополнительным отопителем" },
    Dtc { code: "IHKA/IHKA46/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 28, hex: "0x1C", table: "j", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA46/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 29, hex: "0x1D", table: "j", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA46/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 30, hex: "0x1E", table: "j", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA46/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 31, hex: "0x1F", table: "j", de: "Latentwaermespeicher Umschaltventil", ru: "Переключающий клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA46/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 32, hex: "0x20", table: "j", de: "Latentwaermespeicher Absperrventil", ru: "Запорный клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA46/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 33, hex: "0x21", table: "j", de: "Solarsensor oder Latentwaermespeicher Temperaturfuehler", ru: "Датчик солнечного освещения или датчик температуры теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA46/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 34, hex: "0x22", table: "j", de: "frei 34", ru: "Не занято (34)" },
    Dtc { code: "IHKA/IHKA46/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 35, hex: "0x23", table: "j", de: "frei 35", ru: "Не занято (35)" },
    Dtc { code: "IHKA/IHKA46/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 36, hex: "0x24", table: "j", de: "frei 36", ru: "Не занято (36)" },
    Dtc { code: "IHKA/IHKA46/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 37, hex: "0x25", table: "j", de: "frei 37", ru: "Не занято (37)" },
    Dtc { code: "IHKA/IHKA46/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 38, hex: "0x26", table: "j", de: "frei 38", ru: "Не занято (38)" },
    Dtc { code: "IHKA/IHKA46/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 39, hex: "0x27", table: "j", de: "frei 39", ru: "Не занято (39)" },
    Dtc { code: "IHKA/IHKA46/0x28", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 40, hex: "0x28", table: "j", de: "frei 40", ru: "Не занято (40)" },
    Dtc { code: "IHKA/IHKA46/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 41, hex: "0x29", table: "j", de: "frei 41", ru: "Не занято (41)" },
    Dtc { code: "IHKA/IHKA46/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 42, hex: "0x2A", table: "j", de: "frei 42", ru: "Не занято (42)" },
    Dtc { code: "IHKA/IHKA46/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 43, hex: "0x2B", table: "j", de: "frei 43", ru: "Не занято (43)" },
    Dtc { code: "IHKA/IHKA46/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 44, hex: "0x2C", table: "j", de: "frei 44", ru: "Не занято (44)" },
    Dtc { code: "IHKA/IHKA46/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 45, hex: "0x2D", table: "j", de: "frei 45", ru: "Не занято (45)" },
    Dtc { code: "IHKA/IHKA46/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 46, hex: "0x2E", table: "j", de: "frei 46", ru: "Не занято (46)" },
    Dtc { code: "IHKA/IHKA46/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 47, hex: "0x2F", table: "j", de: "frei 47", ru: "Не занято (47)" },
    Dtc { code: "IHKA/IHKA46/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 48, hex: "0x30", table: "j", de: "frei 48", ru: "Не занято (48)" },
    Dtc { code: "IHKA/IHKA46/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 49, hex: "0x31", table: "j", de: "frei 49", ru: "Не занято (49)" },
    Dtc { code: "IHKA/IHKA46/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 50, hex: "0x32", table: "j", de: "Falscher Klimakasten verbaut", ru: "Установлен неподходящий корпус отопителя" },
    Dtc { code: "IHKA/IHKA46/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 255, hex: "0xFF", table: "j", de: "Energiesparmode aktiviert", ru: "Режим энергосбережения активирован" },
    Dtc { code: "IHKA/IHKA46/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA46", dec: 51, hex: "0x33", table: "j", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA85 — Fehlerort, варианты IHKA85 / IHKSA85, массив `o`
    Dtc { code: "IHKA/IHKA85/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 0, hex: "0x00", table: "o", de: "Info Relais 1 HHS Monitor", ru: "Сведения: монитор реле 1 обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA85/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 1, hex: "0x01", table: "o", de: "Info Wasserventil Monitor", ru: "Сведения: монитор водяного клапана" },
    Dtc { code: "IHKA/IHKA85/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 2, hex: "0x02", table: "o", de: "Kompressorkupplung", ru: "Муфта компрессора" },
    Dtc { code: "IHKA/IHKA85/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 3, hex: "0x03", table: "o", de: "Info Klemme 15", ru: "Сведения: клемма 15" },
    Dtc { code: "IHKA/IHKA85/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 4, hex: "0x04", table: "o", de: "Info Zusatzwasserpumpe Monitor", ru: "Сведения: монитор дополнительного водяного насоса" },
    Dtc { code: "IHKA/IHKA85/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 5, hex: "0x05", table: "o", de: "Info Klemme 30", ru: "Сведения: клемма 30" },
    Dtc { code: "IHKA/IHKA85/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 6, hex: "0x06", table: "o", de: "Versorgung Drucksensor AUC", ru: "Питание датчика давления AUC" },
    Dtc { code: "IHKA/IHKA85/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 7, hex: "0x07", table: "o", de: "Info Geblaesesteuerspannung Ueberlast", ru: "Сведения: перегрузка управляющего напряжения вентилятора" },
    Dtc { code: "IHKA/IHKA85/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 8, hex: "0x08", table: "o", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA85/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 9, hex: "0x09", table: "o", de: "Info Verdampferfühler", ru: "Сведения: датчик испарителя" },
    Dtc { code: "IHKA/IHKA85/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 10, hex: "0x0A", table: "o", de: "Info Mischluftsensor 1", ru: "Сведения: датчик смешанного воздуха 1" },
    Dtc { code: "IHKA/IHKA85/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 11, hex: "0x0B", table: "o", de: "Info Relais 2 HHS Monitor", ru: "Сведения: монитор реле 2 обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA85/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 12, hex: "0x0C", table: "o", de: "frei 0x0C", ru: "Не занято (0x0C)" },
    Dtc { code: "IHKA/IHKA85/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 13, hex: "0x0D", table: "o", de: "Info Innentemperatursensor", ru: "Сведения: датчик температуры салона" },
    Dtc { code: "IHKA/IHKA85/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 14, hex: "0x0E", table: "o", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA85/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 15, hex: "0x0F", table: "o", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA85/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 16, hex: "0x10", table: "o", de: "Info Potentiometer Luftverteilung", ru: "Сведения: потенциометр распределения воздуха" },
    Dtc { code: "IHKA/IHKA85/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 17, hex: "0x11", table: "o", de: "Potentiometer Geblaese", ru: "Потенциометр вентилятора" },
    Dtc { code: "IHKA/IHKA85/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 18, hex: "0x12", table: "o", de: "Potentiometer Temperatur", ru: "Потенциометр температуры" },
    Dtc { code: "IHKA/IHKA85/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 19, hex: "0x13", table: "o", de: "frei 0x13", ru: "Не занято (0x13)" },
    Dtc { code: "IHKA/IHKA85/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 20, hex: "0x14", table: "o", de: "frei 0x14", ru: "Не занято (0x14)" },
    Dtc { code: "IHKA/IHKA85/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 21, hex: "0x15", table: "o", de: "frei 0x15", ru: "Не занято (0x15)" },
    Dtc { code: "IHKA/IHKA85/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 22, hex: "0x16", table: "o", de: "Relais 1 Heckscheibenheizung", ru: "Реле 1 обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA85/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 23, hex: "0x17", table: "o", de: "Relais 2 Heckscheibenheizung", ru: "Реле 2 обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA85/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 24, hex: "0x18", table: "o", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA85/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 25, hex: "0x19", table: "o", de: "Info Kompressorkupplung", ru: "Сведения: муфта компрессора" },
    Dtc { code: "IHKA/IHKA85/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 26, hex: "0x1A", table: "o", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/IHKA85/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 27, hex: "0x1B", table: "o", de: "frei 0x1B", ru: "Не занято (0x1B)" },
    Dtc { code: "IHKA/IHKA85/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 28, hex: "0x1C", table: "o", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKA85/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 29, hex: "0x1D", table: "o", de: "frei 0x1D", ru: "Не занято (0x1D)" },
    Dtc { code: "IHKA/IHKA85/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 30, hex: "0x1E", table: "o", de: "frei 0x1E", ru: "Не занято (0x1E)" },
    Dtc { code: "IHKA/IHKA85/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 31, hex: "0x1F", table: "o", de: "Motor Defrostklappe", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA85/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 32, hex: "0x20", table: "o", de: "Motor Belueftungsklappe", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKA85/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 33, hex: "0x21", table: "o", de: "Motor Fussraumklappe", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKA85/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 34, hex: "0x22", table: "o", de: "Motor Frischluft/Umluftklappe", ru: "Мотор заслонки приточного воздуха и рециркуляции" },
    Dtc { code: "IHKA/IHKA85/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 35, hex: "0x23", table: "o", de: "Motor Temperaturmischklappe", ru: "Мотор заслонки смешивания температуры" },
    Dtc { code: "IHKA/IHKA85/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 36, hex: "0x24", table: "o", de: "Motor Luftverteilung Kulissenscheibe", ru: "Мотор распределения воздуха, диск кулисы" },
    Dtc { code: "IHKA/IHKA85/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 37, hex: "0x25", table: "o", de: "Innentemperatursensor", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA85/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 38, hex: "0x26", table: "o", de: "Verdampfertemperatursensor", ru: "Датчик температуры испарителя" },
    Dtc { code: "IHKA/IHKA85/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 39, hex: "0x27", table: "o", de: "Mischlufttemperatursensor", ru: "Датчик температуры смешанного воздуха" },
    Dtc { code: "IHKA/IHKA85/0x28", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 40, hex: "0x28", table: "o", de: "frei 0x28", ru: "Не занято (0x28)" },
    Dtc { code: "IHKA/IHKA85/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 41, hex: "0x29", table: "o", de: "frei 0x29", ru: "Не занято (0x29)" },
    Dtc { code: "IHKA/IHKA85/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 42, hex: "0x2A", table: "o", de: "frei 0x2A", ru: "Не занято (0x2A)" },
    Dtc { code: "IHKA/IHKA85/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 43, hex: "0x2B", table: "o", de: "frei 0x2B", ru: "Не занято (0x2B)" },
    Dtc { code: "IHKA/IHKA85/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 44, hex: "0x2C", table: "o", de: "frei 0x2C", ru: "Не занято (0x2C)" },
    Dtc { code: "IHKA/IHKA85/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 45, hex: "0x2D", table: "o", de: "Info Innentemperatur Sollwert", ru: "Сведения: заданная температура салона" },
    Dtc { code: "IHKA/IHKA85/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 46, hex: "0x2E", table: "o", de: "Info Reglergroesse Y 300", ru: "Сведения: величина регулирования Y 300" },
    Dtc { code: "IHKA/IHKA85/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 47, hex: "0x2F", table: "o", de: "Info Reglergroesse Y 100", ru: "Сведения: величина регулирования Y 100" },
    Dtc { code: "IHKA/IHKA85/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 48, hex: "0x30", table: "o", de: "Info Ausblas-Solltemperatur", ru: "Сведения: заданная температура на выходе" },
    Dtc { code: "IHKA/IHKA85/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 49, hex: "0x31", table: "o", de: "frei 0x31", ru: "Не занято (0x31)" },
    Dtc { code: "IHKA/IHKA85/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 50, hex: "0x32", table: "o", de: "frei 0x32", ru: "Не занято (0x32)" },
    Dtc { code: "IHKA/IHKA85/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 51, hex: "0x33", table: "o", de: "K-Bus Aussentemperatur", ru: "K-Bus: нет сигнала наружной температуры" },
    Dtc { code: "IHKA/IHKA85/0x34", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 52, hex: "0x34", table: "o", de: "K-Bus Geschwindigkeit", ru: "K-Bus: нет сигнала скорости" },
    Dtc { code: "IHKA/IHKA85/0x35", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 53, hex: "0x35", table: "o", de: "K-Bus Drehzahl", ru: "K-Bus: нет сигнала частоты вращения" },
    Dtc { code: "IHKA/IHKA85/0x36", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 54, hex: "0x36", table: "o", de: "K-Bus Kuehlmitteltemperatur", ru: "K-Bus: нет сигнала температуры охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKA85/0x37", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 55, hex: "0x37", table: "o", de: "Microschalter Kulissenscheibe", ru: "Микровыключатель диска кулисы" },
    Dtc { code: "IHKA/IHKA85/0x50", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 80, hex: "0x50", table: "o", de: "falscher Klimakasten verbaut", ru: "Установлен неподходящий корпус отопителя" },
    Dtc { code: "IHKA/IHKA85/0x51", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 81, hex: "0x51", table: "o", de: "LL / RL unplausible Kodierung", ru: "Кодировка LL/RL недостоверна" },
    Dtc { code: "IHKA/IHKA85/0x56", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 86, hex: "0x56", table: "o", de: "Info falsche Checksumme", ru: "Сведения: неверная контрольная сумма" },
    Dtc { code: "IHKA/IHKA85/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 255, hex: "0xFF", table: "o", de: "Energiesparmode aktiv", ru: "Режим энергосбережения активен" },
    Dtc { code: "IHKA/IHKA85/0x57", module: "IHKA", addr: 0x5B, variant: "IHKA85", dec: 87, hex: "0x57", table: "o", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKR38 — Fehlerort, вариант IHKR38, массив `f5752b`
    Dtc { code: "IHKA/IHKR38/0x00", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 0, hex: "0x00", table: "f5752b", de: "Belueftungsklappenmotor links IHKA", ru: "Мотор заслонки вентиляции левый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x01", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 1, hex: "0x01", table: "f5752b", de: "Belueftungsklappenmotor rechts IHKA", ru: "Мотор заслонки вентиляции правый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x02", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 2, hex: "0x02", table: "f5752b", de: "Umluftklappenmotor IHKA", ru: "Мотор заслонки рециркуляции IHKA" },
    Dtc { code: "IHKA/IHKR38/0x03", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 3, hex: "0x03", table: "f5752b", de: "Entfrostungsklappenmotor IHKA", ru: "Мотор заслонки обдува лобового стекла IHKA" },
    Dtc { code: "IHKA/IHKR38/0x04", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 4, hex: "0x04", table: "f5752b", de: "Fussraumklappenmotor links IHKA", ru: "Мотор заслонки пространства для ног левый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x05", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 5, hex: "0x05", table: "f5752b", de: "Fussraumklappenmotor rechts IHKA", ru: "Мотор заслонки пространства для ног правый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x06", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 6, hex: "0x06", table: "f5752b", de: "Schichtungsklappenmotor links IHKA", ru: "Мотор заслонки разделения потоков левый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x07", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 7, hex: "0x07", table: "f5752b", de: "Schichtungsklappenmotor rechts IHKA", ru: "Мотор заслонки разделения потоков правый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x08", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 8, hex: "0x08", table: "f5752b", de: "Fondraumklappenmotor IHKA", ru: "Мотор заслонки заднего отсека IHKA" },
    Dtc { code: "IHKA/IHKR38/0x09", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 9, hex: "0x09", table: "f5752b", de: "frei 0x09", ru: "Не занято (0x09)" },
    Dtc { code: "IHKA/IHKR38/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 10, hex: "0x0A", table: "f5752b", de: "Frischluftklappenmotor IHKA", ru: "Мотор заслонки приточного воздуха IHKA" },
    Dtc { code: "IHKA/IHKR38/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 11, hex: "0x0B", table: "f5752b", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKR38/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 12, hex: "0x0C", table: "f5752b", de: "Zentralantrieb", ru: "Центральный привод" },
    Dtc { code: "IHKA/IHKR38/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 13, hex: "0x0D", table: "f5752b", de: "Geblaesepotentiometer links IHKA", ru: "Потенциометр вентилятора левый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 14, hex: "0x0E", table: "f5752b", de: "Geblaesepotentiometer rechts IHKA", ru: "Потенциометр вентилятора правый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 15, hex: "0x0F", table: "f5752b", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKR38/0x10", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 16, hex: "0x10", table: "f5752b", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKR38/0x11", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 17, hex: "0x11", table: "f5752b", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKR38/0x12", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 18, hex: "0x12", table: "f5752b", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKR38/0x13", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 19, hex: "0x13", table: "f5752b", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKR38/0x14", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 20, hex: "0x14", table: "f5752b", de: "Geblaesepotentiometer", ru: "Потенциометр вентилятора" },
    Dtc { code: "IHKA/IHKR38/0x15", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 21, hex: "0x15", table: "f5752b", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKR38/0x16", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 22, hex: "0x16", table: "f5752b", de: "Potentiometer Luftverteilung", ru: "Потенциометр распределения воздуха" },
    Dtc { code: "IHKA/IHKR38/0x17", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 23, hex: "0x17", table: "f5752b", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKR38/0x18", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 24, hex: "0x18", table: "f5752b", de: "frei 0x018", ru: "Не занято (0x018)" },
    Dtc { code: "IHKA/IHKR38/0x19", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 25, hex: "0x19", table: "f5752b", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKR38/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 26, hex: "0x1A", table: "f5752b", de: "DME-KO", ru: "DME-KO (сигнал отключения компрессора)" },
    Dtc { code: "IHKA/IHKR38/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 27, hex: "0x1B", table: "f5752b", de: "DME-AC", ru: "DME-AC (сигнал разрешения кондиционера)" },
    Dtc { code: "IHKA/IHKR38/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 28, hex: "0x1C", table: "f5752b", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKR38/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 29, hex: "0x1D", table: "f5752b", de: "Fondraumschalter", ru: "Выключатель заднего отсека" },
    Dtc { code: "IHKA/IHKR38/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 30, hex: "0x1E", table: "f5752b", de: "frei 0x1E", ru: "Не занято (0x1E)" },
    Dtc { code: "IHKA/IHKR38/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 31, hex: "0x1F", table: "f5752b", de: "frei 0x1F", ru: "Не занято (0x1F)" },
    Dtc { code: "IHKA/IHKR38/0x20", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 32, hex: "0x20", table: "f5752b", de: "Belueftungstemperaturfuehler links IHKA", ru: "Датчик температуры вентиляции левый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x21", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 33, hex: "0x21", table: "f5752b", de: "Belueftungstemperaturfuehler rechts IHKA", ru: "Датчик температуры вентиляции правый IHKA" },
    Dtc { code: "IHKA/IHKR38/0x22", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 34, hex: "0x22", table: "f5752b", de: "Schichtungspotentiometer vorne IHKA", ru: "Потенциометр разделения потоков передний IHKA" },
    Dtc { code: "IHKA/IHKR38/0x23", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 35, hex: "0x23", table: "f5752b", de: "Schichtungspotentiometer hinten IHKA", ru: "Потенциометр разделения потоков задний IHKA" },
    Dtc { code: "IHKA/IHKR38/0x24", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 36, hex: "0x24", table: "f5752b", de: "LED Heckscheibenheizung", ru: "Светодиод обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKR38/0x25", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 37, hex: "0x25", table: "f5752b", de: "LED Klima", ru: "Светодиод кондиционера" },
    Dtc { code: "IHKA/IHKR38/0x26", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 38, hex: "0x26", table: "f5752b", de: "LED Umluft", ru: "Светодиод рециркуляции" },
    Dtc { code: "IHKA/IHKR38/0x27", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 39, hex: "0x27", table: "f5752b", de: "frei 0x27", ru: "Не занято (0x27)" },
    Dtc { code: "IHKA/IHKR38/0x28", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 40, hex: "0x28", table: "f5752b", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKR38/0x29", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 41, hex: "0x29", table: "f5752b", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKR38/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 42, hex: "0x2A", table: "f5752b", de: "Relais Frontscheibenheizung", ru: "Реле обогрева лобового стекла" },
    Dtc { code: "IHKA/IHKR38/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 43, hex: "0x2B", table: "f5752b", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKR38/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 44, hex: "0x2C", table: "f5752b", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKR38/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 45, hex: "0x2D", table: "f5752b", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKR38/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 46, hex: "0x2E", table: "f5752b", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKR38/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 47, hex: "0x2F", table: "f5752b", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKR38/0x30", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 48, hex: "0x30", table: "f5752b", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKR38/0x31", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 49, hex: "0x31", table: "f5752b", de: "Standheizung Weckleitung", ru: "Автономный отопитель: сигнал пробуждения" },
    Dtc { code: "IHKA/IHKR38/0x32", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 50, hex: "0x32", table: "f5752b", de: "Stellgroesse Y links", ru: "Величина регулирования Y, левая" },
    Dtc { code: "IHKA/IHKR38/0x33", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 51, hex: "0x33", table: "f5752b", de: "Stellgroesse Y rechts", ru: "Величина регулирования Y, правая" },
    Dtc { code: "IHKA/IHKR38/0x34", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 52, hex: "0x34", table: "f5752b", de: "Waermetauschersolltemperatur links", ru: "Заданная температура теплообменника, левая" },
    Dtc { code: "IHKA/IHKR38/0x35", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 53, hex: "0x35", table: "f5752b", de: "Waermetauschersolltemperatur rechts", ru: "Заданная температура теплообменника, правая" },
    Dtc { code: "IHKA/IHKR38/0x36", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 54, hex: "0x36", table: "f5752b", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/IHKR38/0x37", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 55, hex: "0x37", table: "f5752b", de: "Fahrzeuggeschwindigkeit", ru: "Скорость автомобиля" },
    Dtc { code: "IHKA/IHKR38/0x38", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 56, hex: "0x38", table: "f5752b", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKR38/0x39", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 57, hex: "0x39", table: "f5752b", de: "Motordrehzahl", ru: "Частота вращения двигателя" },
    Dtc { code: "IHKA/IHKR38/0x3A", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 58, hex: "0x3A", table: "f5752b", de: "Klemme 58 g", ru: "Клемма 58g" },
    Dtc { code: "IHKA/IHKR38/0x3B", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 59, hex: "0x3B", table: "f5752b", de: "Motorhaube offen", ru: "Капот открыт" },
    Dtc { code: "IHKA/IHKR38/0x3C", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 60, hex: "0x3C", table: "f5752b", de: "Rueckwaertsgang eingelegt", ru: "Включена передача заднего хода" },
    Dtc { code: "IHKA/IHKR38/0x3D", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 61, hex: "0x3D", table: "f5752b", de: "Motor laeuft", ru: "Двигатель работает" },
    Dtc { code: "IHKA/IHKR38/0x3E", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 62, hex: "0x3E", table: "f5752b", de: "Standlueftung ein/aus", ru: "Вентиляция на стоянке: включение и выключение" },
    Dtc { code: "IHKA/IHKR38/0x3F", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 63, hex: "0x3F", table: "f5752b", de: "Standheizung ein/aus", ru: "Автономный отопитель: включение и выключение" },
    Dtc { code: "IHKA/IHKR38/0x40", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 64, hex: "0x40", table: "f5752b", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKR38/0x41", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 65, hex: "0x41", table: "f5752b", de: "Eichschalter", ru: "Калибровочный выключатель" },
    Dtc { code: "IHKA/IHKR38/0x42", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 66, hex: "0x42", table: "f5752b", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKR38/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKR38", dec: 255, hex: "0xFF", table: "f5752b", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKR39 — Fehlerort, вариант IHKR39, массив `f5759i`
    Dtc { code: "IHKA/IHKR39/0x00", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 0, hex: "0x00", table: "f5759i", de: "frei 0x00", ru: "Не занято (0x00)" },
    Dtc { code: "IHKA/IHKR39/0x01", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 1, hex: "0x01", table: "f5759i", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKR39/0x02", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 2, hex: "0x02", table: "f5759i", de: "Innenraumtemperaturfuehler ( Fussraum )", ru: "Датчик температуры салона (пространство для ног)" },
    Dtc { code: "IHKA/IHKR39/0x03", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 3, hex: "0x03", table: "f5759i", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/IHKR39/0x04", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 4, hex: "0x04", table: "f5759i", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKR39/0x05", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 5, hex: "0x05", table: "f5759i", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKR39/0x06", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 6, hex: "0x06", table: "f5759i", de: "Latentwaermespeicher Temperaturfuehler", ru: "Датчик температуры теплоаккумулятора" },
    Dtc { code: "IHKA/IHKR39/0x07", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 7, hex: "0x07", table: "f5759i", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKR39/0x08", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 8, hex: "0x08", table: "f5759i", de: "Geblaesepotentiometer", ru: "Потенциометр вентилятора" },
    Dtc { code: "IHKA/IHKR39/0x09", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 9, hex: "0x09", table: "f5759i", de: "Sollwertsteller", ru: "Задатчик" },
    Dtc { code: "IHKA/IHKR39/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 10, hex: "0x0A", table: "f5759i", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKR39/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 11, hex: "0x0B", table: "f5759i", de: "Relais Spritzduesenheizung", ru: "Реле обогрева форсунок омывателя" },
    Dtc { code: "IHKA/IHKR39/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 12, hex: "0x0C", table: "f5759i", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKR39/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 13, hex: "0x0D", table: "f5759i", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKR39/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 14, hex: "0x0E", table: "f5759i", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKR39/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 15, hex: "0x0F", table: "f5759i", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/IHKR39/0x10", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 16, hex: "0x10", table: "f5759i", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKR39/0x11", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 17, hex: "0x11", table: "f5759i", de: "Standheizung Weckleitung", ru: "Автономный отопитель: сигнал пробуждения" },
    Dtc { code: "IHKA/IHKR39/0x12", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 18, hex: "0x12", table: "f5759i", de: "Latentwaermespeicher Absperrventil", ru: "Запорный клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKR39/0x13", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 19, hex: "0x13", table: "f5759i", de: "Zuheizer", ru: "Дополнительный отопитель" },
    Dtc { code: "IHKA/IHKR39/0x14", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 20, hex: "0x14", table: "f5759i", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKR39/0x15", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 21, hex: "0x15", table: "f5759i", de: "Versorgungsspannung Sensor", ru: "Напряжение питания датчика" },
    Dtc { code: "IHKA/IHKR39/0x16", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 22, hex: "0x16", table: "f5759i", de: "Stellgroesse Y", ru: "Величина регулирования Y" },
    Dtc { code: "IHKA/IHKR39/0x17", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 23, hex: "0x17", table: "f5759i", de: "Waermetauschersolltemperatur", ru: "Заданная температура теплообменника" },
    Dtc { code: "IHKA/IHKR39/0x18", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 24, hex: "0x18", table: "f5759i", de: "DME-KO", ru: "DME-KO (сигнал отключения компрессора)" },
    Dtc { code: "IHKA/IHKR39/0x19", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 25, hex: "0x19", table: "f5759i", de: "DME-AC", ru: "DME-AC (сигнал разрешения кондиционера)" },
    Dtc { code: "IHKA/IHKR39/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 26, hex: "0x1A", table: "f5759i", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/IHKR39/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 27, hex: "0x1B", table: "f5759i", de: "Fahrzeuggeschwindigkeit", ru: "Скорость автомобиля" },
    Dtc { code: "IHKA/IHKR39/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 28, hex: "0x1C", table: "f5759i", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKR39/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 29, hex: "0x1D", table: "f5759i", de: "Motordrehzahl", ru: "Частота вращения двигателя" },
    Dtc { code: "IHKA/IHKR39/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 30, hex: "0x1E", table: "f5759i", de: "Klemme 58g", ru: "Клемма 58g" },
    Dtc { code: "IHKA/IHKR39/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 31, hex: "0x1F", table: "f5759i", de: "frei 0x1F", ru: "Не занято (0x1F)" },
    Dtc { code: "IHKA/IHKR39/0x20", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 32, hex: "0x20", table: "f5759i", de: "Motor laeuft", ru: "Двигатель работает" },
    Dtc { code: "IHKA/IHKR39/0x21", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 33, hex: "0x21", table: "f5759i", de: "Standlueftung ein/aus", ru: "Вентиляция на стоянке: включение и выключение" },
    Dtc { code: "IHKA/IHKR39/0x22", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 34, hex: "0x22", table: "f5759i", de: "Standheizung ein/aus", ru: "Автономный отопитель: включение и выключение" },
    Dtc { code: "IHKA/IHKR39/0x23", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 35, hex: "0x23", table: "f5759i", de: "Energiesparmode aktiviert", ru: "Режим энергосбережения активирован" },
    Dtc { code: "IHKA/IHKR39/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKR39", dec: 255, hex: "0xFF", table: "f5759i", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKR46 — Fehlerort, вариант IHKR46, массив `l`
    Dtc { code: "IHKA/IHKR46/0x00", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 0, hex: "0x00", table: "l", de: "Frischluft/Umluftklappenmotor links", ru: "Мотор заслонки приточного воздуха и рециркуляции левый" },
    Dtc { code: "IHKA/IHKR46/0x01", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 1, hex: "0x01", table: "l", de: "Frischluft/Umluftklappenmotor rechts", ru: "Мотор заслонки приточного воздуха и рециркуляции правый" },
    Dtc { code: "IHKA/IHKR46/0x02", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 2, hex: "0x02", table: "l", de: "Luftverteilung Motor", ru: "Мотор распределения воздуха" },
    Dtc { code: "IHKA/IHKR46/0x03", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 3, hex: "0x03", table: "l", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/IHKR46/0x04", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 4, hex: "0x04", table: "l", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKR46/0x05", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 5, hex: "0x05", table: "l", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKR46/0x06", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 6, hex: "0x06", table: "l", de: "Luftverteilung Potentiometer", ru: "Потенциометр распределения воздуха" },
    Dtc { code: "IHKA/IHKR46/0x07", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 7, hex: "0x07", table: "l", de: "frei 0x07", ru: "Не занято (0x07)" },
    Dtc { code: "IHKA/IHKR46/0x08", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 8, hex: "0x08", table: "l", de: "frei 0x08", ru: "Не занято (0x08)" },
    Dtc { code: "IHKA/IHKR46/0x09", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 9, hex: "0x09", table: "l", de: "frei 0x09", ru: "Не занято (0x09)" },
    Dtc { code: "IHKA/IHKR46/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 10, hex: "0x0A", table: "l", de: "Gebläseendstufe oder Gebläsemotor", ru: "Выходной каскад вентилятора или мотор вентилятора" },
    Dtc { code: "IHKA/IHKR46/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 11, hex: "0x0B", table: "l", de: "Sollwertsteller", ru: "Задатчик" },
    Dtc { code: "IHKA/IHKR46/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 12, hex: "0x0C", table: "l", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKR46/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 13, hex: "0x0D", table: "l", de: "frei 0x0D", ru: "Не занято (0x0D)" },
    Dtc { code: "IHKA/IHKR46/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 14, hex: "0x0E", table: "l", de: "frei 0x0E", ru: "Не занято (0x0E)" },
    Dtc { code: "IHKA/IHKR46/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 15, hex: "0x0F", table: "l", de: "frei 0x0F", ru: "Не занято (0x0F)" },
    Dtc { code: "IHKA/IHKR46/0x10", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 16, hex: "0x10", table: "l", de: "frei 0x10", ru: "Не занято (0x10)" },
    Dtc { code: "IHKA/IHKR46/0x11", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 17, hex: "0x11", table: "l", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKR46/0x12", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 18, hex: "0x12", table: "l", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/IHKR46/0x13", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 19, hex: "0x13", table: "l", de: "frei 0x13", ru: "Не занято (0x13)" },
    Dtc { code: "IHKA/IHKR46/0x14", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 20, hex: "0x14", table: "l", de: "frei 0x14", ru: "Не занято (0x14)" },
    Dtc { code: "IHKA/IHKR46/0x15", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 21, hex: "0x15", table: "l", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKR46/0x16", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 22, hex: "0x16", table: "l", de: "frei 0x16", ru: "Не занято (0x16)" },
    Dtc { code: "IHKA/IHKR46/0x17", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 23, hex: "0x17", table: "l", de: "frei 0x17", ru: "Не занято (0x17)" },
    Dtc { code: "IHKA/IHKR46/0x18", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 24, hex: "0x18", table: "l", de: "frei 0x18", ru: "Не занято (0x18)" },
    Dtc { code: "IHKA/IHKR46/0x19", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 25, hex: "0x19", table: "l", de: "frei 0x19", ru: "Не занято (0x19)" },
    Dtc { code: "IHKA/IHKR46/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 26, hex: "0x1A", table: "l", de: "frei 0x1A", ru: "Не занято (0x1A)" },
    Dtc { code: "IHKA/IHKR46/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 27, hex: "0x1B", table: "l", de: "frei 0x1B", ru: "Не занято (0x1B)" },
    Dtc { code: "IHKA/IHKR46/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 28, hex: "0x1C", table: "l", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKR46/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 29, hex: "0x1D", table: "l", de: "frei 0x1D", ru: "Не занято (0x1D)" },
    Dtc { code: "IHKA/IHKR46/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 30, hex: "0x1E", table: "l", de: "Luftverteilung Schalter", ru: "Выключатель распределения воздуха" },
    Dtc { code: "IHKA/IHKR46/0x32", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 50, hex: "0x32", table: "l", de: "Falscher Klimakasten verbaut", ru: "Установлен неподходящий корпус отопителя" },
    Dtc { code: "IHKA/IHKR46/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 255, hex: "0xFF", table: "l", de: "Energiesparmode aktiviert", ru: "Режим энергосбережения активирован" },
    Dtc { code: "IHKA/IHKR46/0x33", module: "IHKA", addr: 0x5B, variant: "IHKR46", dec: 51, hex: "0x33", table: "l", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKS52 — Fehlerort, вариант IHKS52, массив `m`
    Dtc { code: "IHKA/IHKS52/0x00", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 0, hex: "0x00", table: "m", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKS52/0x01", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 1, hex: "0x01", table: "m", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKS52/0x02", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 2, hex: "0x02", table: "m", de: "Umluftklappenmotor", ru: "Мотор заслонки рециркуляции" },
    Dtc { code: "IHKA/IHKS52/0x03", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 3, hex: "0x03", table: "m", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKS52/0x04", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 4, hex: "0x04", table: "m", de: "Temperatur-Mischklappenmotor", ru: "Мотор заслонки смешивания температуры" },
    Dtc { code: "IHKA/IHKS52/0x05", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 5, hex: "0x05", table: "m", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKS52/0x06", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 6, hex: "0x06", table: "m", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKS52/0x07", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 7, hex: "0x07", table: "m", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKS52/0x08", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 8, hex: "0x08", table: "m", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKS52/0x09", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 9, hex: "0x09", table: "m", de: "Versorgungsspannung Sensor", ru: "Напряжение питания датчика" },
    Dtc { code: "IHKA/IHKS52/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 10, hex: "0x0A", table: "m", de: "Programmwahl Schalter Potentiometer", ru: "Потенциометр выключателя выбора программы" },
    Dtc { code: "IHKA/IHKS52/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 11, hex: "0x0B", table: "m", de: "Potentiometer Luftverteilung", ru: "Потенциометр распределения воздуха" },
    Dtc { code: "IHKA/IHKS52/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 12, hex: "0x0C", table: "m", de: "Sollwertsteller", ru: "Задатчик" },
    Dtc { code: "IHKA/IHKS52/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 13, hex: "0x0D", table: "m", de: "frei 0x0D", ru: "Не занято (0x0D)" },
    Dtc { code: "IHKA/IHKS52/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 14, hex: "0x0E", table: "m", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKS52/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 15, hex: "0x0F", table: "m", de: "Relais Geblaese max", ru: "Реле максимальной скорости вентилятора" },
    Dtc { code: "IHKA/IHKS52/0x10", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 16, hex: "0x10", table: "m", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKS52/0x11", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 17, hex: "0x11", table: "m", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKS52/0x12", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 18, hex: "0x12", table: "m", de: "frei 0x12", ru: "Не занято (0x12)" },
    Dtc { code: "IHKA/IHKS52/0x13", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 19, hex: "0x13", table: "m", de: "frei 0x13", ru: "Не занято (0x13)" },
    Dtc { code: "IHKA/IHKS52/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKS52", dec: 255, hex: "0xFF", table: "m", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKAR50 — Fehlerort, вариант IHKAR50, массив `p`
    Dtc { code: "IHKA/IHKAR50/0x01", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 1, hex: "0x01", table: "p", de: "Solarsensor Fehler", ru: "Датчик солнечного освещения: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x02", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 2, hex: "0x02", table: "p", de: "Innenraumtemperaturfuehler Fehler", ru: "Датчик температуры салона: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x03", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 3, hex: "0x03", table: "p", de: "Heizluft aus Fehler", ru: "Отключение отопительного воздуха: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x04", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 4, hex: "0x04", table: "p", de: "Verteilung Fehler", ru: "Распределение воздуха: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x05", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 5, hex: "0x05", table: "p", de: "Mischklappe Fehler", ru: "Заслонка смешивания: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x06", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 6, hex: "0x06", table: "p", de: "Geblaese (-) Fehler", ru: "Вентилятор, минусовой вывод: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x07", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 7, hex: "0x07", table: "p", de: "Geblaese (+) Fehler", ru: "Вентилятор, плюсовой вывод: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x08", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 8, hex: "0x08", table: "p", de: "Absauggeraet Fehler", ru: "Устройство откачки воздуха: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x09", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 9, hex: "0x09", table: "p", de: "Luftverteilungsmotor Fehler", ru: "Мотор распределения воздуха: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 10, hex: "0x0A", table: "p", de: "Mischklappenmotor Fehler", ru: "Мотор заслонки смешивания: неисправность" },
    Dtc { code: "IHKA/IHKAR50/0xFE", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 254, hex: "0xFE", table: "p", de: "Energiesparmode aktiviert", ru: "Режим энергосбережения активирован" },
    Dtc { code: "IHKA/IHKAR50/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKAR50", dec: 255, hex: "0xFF", table: "p", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA38-2 — Fehlerort, вариант IHKA38 2, массив `f5754d`
    Dtc { code: "IHKA/IHKA38-2/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 0, hex: "0x00", table: "f5754d", de: "Belueftungsklappenmotor links", ru: "Мотор заслонки вентиляции левый" },
    Dtc { code: "IHKA/IHKA38-2/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 1, hex: "0x01", table: "f5754d", de: "Belueftungsklappenmotor rechts", ru: "Мотор заслонки вентиляции правый" },
    Dtc { code: "IHKA/IHKA38-2/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 2, hex: "0x02", table: "f5754d", de: "Umluftklappenmotor", ru: "Мотор заслонки рециркуляции" },
    Dtc { code: "IHKA/IHKA38-2/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 3, hex: "0x03", table: "f5754d", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA38-2/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 4, hex: "0x04", table: "f5754d", de: "Fussraumklappenmotor links", ru: "Мотор заслонки пространства для ног левый" },
    Dtc { code: "IHKA/IHKA38-2/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 5, hex: "0x05", table: "f5754d", de: "Fussraumklappenmotor rechts", ru: "Мотор заслонки пространства для ног правый" },
    Dtc { code: "IHKA/IHKA38-2/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 6, hex: "0x06", table: "f5754d", de: "Schichtungsklappenmotor links", ru: "Мотор заслонки разделения потоков левый" },
    Dtc { code: "IHKA/IHKA38-2/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 7, hex: "0x07", table: "f5754d", de: "Schichtungsklappenmotor rechts", ru: "Мотор заслонки разделения потоков правый" },
    Dtc { code: "IHKA/IHKA38-2/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 8, hex: "0x08", table: "f5754d", de: "Fondraumklappenmotor", ru: "Мотор заслонки заднего отсека" },
    Dtc { code: "IHKA/IHKA38-2/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 9, hex: "0x09", table: "f5754d", de: "frei 0x09", ru: "Не занято (0x09)" },
    Dtc { code: "IHKA/IHKA38-2/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 10, hex: "0x0A", table: "f5754d", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKA38-2/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 11, hex: "0x0B", table: "f5754d", de: "frei 0x0B", ru: "Не занято (0x0B)" },
    Dtc { code: "IHKA/IHKA38-2/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 12, hex: "0x0C", table: "f5754d", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA38-2/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 13, hex: "0x0D", table: "f5754d", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA38-2/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 14, hex: "0x0E", table: "f5754d", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKA38-2/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 15, hex: "0x0F", table: "f5754d", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKA38-2/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 16, hex: "0x10", table: "f5754d", de: "frei 0x10", ru: "Не занято (0x10)" },
    Dtc { code: "IHKA/IHKA38-2/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 17, hex: "0x11", table: "f5754d", de: "frei 0x11", ru: "Не занято (0x11)" },
    Dtc { code: "IHKA/IHKA38-2/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 18, hex: "0x12", table: "f5754d", de: "frei 0x12", ru: "Не занято (0x12)" },
    Dtc { code: "IHKA/IHKA38-2/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 19, hex: "0x13", table: "f5754d", de: "frei 0x13", ru: "Не занято (0x13)" },
    Dtc { code: "IHKA/IHKA38-2/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 20, hex: "0x14", table: "f5754d", de: "Schichtungspotentiometer hinten", ru: "Потенциометр разделения потоков задний" },
    Dtc { code: "IHKA/IHKA38-2/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 21, hex: "0x15", table: "f5754d", de: "Schichtungspotentiometer vorne", ru: "Потенциометр разделения потоков передний" },
    Dtc { code: "IHKA/IHKA38-2/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 22, hex: "0x16", table: "f5754d", de: "Belueftungstemperaturfuehler rechts", ru: "Датчик температуры вентиляции правый" },
    Dtc { code: "IHKA/IHKA38-2/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 23, hex: "0x17", table: "f5754d", de: "Belueftungstemperaturfuehler links", ru: "Датчик температуры вентиляции левый" },
    Dtc { code: "IHKA/IHKA38-2/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 24, hex: "0x18", table: "f5754d", de: "frei 0x18", ru: "Не занято (0x18)" },
    Dtc { code: "IHKA/IHKA38-2/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 25, hex: "0x19", table: "f5754d", de: "frei 0x19", ru: "Не занято (0x19)" },
    Dtc { code: "IHKA/IHKA38-2/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 26, hex: "0x1A", table: "f5754d", de: "frei 0x1A", ru: "Не занято (0x1A)" },
    Dtc { code: "IHKA/IHKA38-2/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 27, hex: "0x1B", table: "f5754d", de: "frei 0x1B", ru: "Не занято (0x1B)" },
    Dtc { code: "IHKA/IHKA38-2/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 28, hex: "0x1C", table: "f5754d", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKA38-2/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 29, hex: "0x1D", table: "f5754d", de: "frei 0x1D", ru: "Не занято (0x1D)" },
    Dtc { code: "IHKA/IHKA38-2/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 30, hex: "0x1E", table: "f5754d", de: "frei 0x1E", ru: "Не занято (0x1E)" },
    Dtc { code: "IHKA/IHKA38-2/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 31, hex: "0x1F", table: "f5754d", de: "frei 0x1F", ru: "Не занято (0x1F)" },
    Dtc { code: "IHKA/IHKA38-2/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 32, hex: "0x20", table: "f5754d", de: "frei 0x20", ru: "Не занято (0x20)" },
    Dtc { code: "IHKA/IHKA38-2/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 33, hex: "0x21", table: "f5754d", de: "frei 0x21", ru: "Не занято (0x21)" },
    Dtc { code: "IHKA/IHKA38-2/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 34, hex: "0x22", table: "f5754d", de: "frei 0x22", ru: "Не занято (0x22)" },
    Dtc { code: "IHKA/IHKA38-2/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 35, hex: "0x23", table: "f5754d", de: "frei 0x23", ru: "Не занято (0x23)" },
    Dtc { code: "IHKA/IHKA38-2/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 36, hex: "0x24", table: "f5754d", de: "frei 0x24", ru: "Не занято (0x24)" },
    Dtc { code: "IHKA/IHKA38-2/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 37, hex: "0x25", table: "f5754d", de: "frei 0x25", ru: "Не занято (0x25)" },
    Dtc { code: "IHKA/IHKA38-2/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 38, hex: "0x26", table: "f5754d", de: "frei 0x26", ru: "Не занято (0x26)" },
    Dtc { code: "IHKA/IHKA38-2/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 39, hex: "0x27", table: "f5754d", de: "frei 0x27", ru: "Не занято (0x27)" },
    Dtc { code: "IHKA/IHKA38-2/0x28", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 40, hex: "0x28", table: "f5754d", de: "frei 0x28", ru: "Не занято (0x28)" },
    Dtc { code: "IHKA/IHKA38-2/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 41, hex: "0x29", table: "f5754d", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKA38-2/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 42, hex: "0x2A", table: "f5754d", de: "Relais Frontscheibenheizung", ru: "Реле обогрева лобового стекла" },
    Dtc { code: "IHKA/IHKA38-2/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 43, hex: "0x2B", table: "f5754d", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA38-2/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 44, hex: "0x2C", table: "f5754d", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKA38-2/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 45, hex: "0x2D", table: "f5754d", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA38-2/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 46, hex: "0x2E", table: "f5754d", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKA38-2/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 47, hex: "0x2F", table: "f5754d", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKA38-2/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 48, hex: "0x30", table: "f5754d", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKA38-2/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 49, hex: "0x31", table: "f5754d", de: "frei 0x31", ru: "Не занято (0x31)" },
    Dtc { code: "IHKA/IHKA38-2/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 50, hex: "0x32", table: "f5754d", de: "frei 0x32", ru: "Не занято (0x32)" },
    Dtc { code: "IHKA/IHKA38-2/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 51, hex: "0x33", table: "f5754d", de: "frei 0x33", ru: "Не занято (0x33)" },
    Dtc { code: "IHKA/IHKA38-2/0x34", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 52, hex: "0x34", table: "f5754d", de: "frei 0x34", ru: "Не занято (0x34)" },
    Dtc { code: "IHKA/IHKA38-2/0x35", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 53, hex: "0x35", table: "f5754d", de: "frei 0x35", ru: "Не занято (0x35)" },
    Dtc { code: "IHKA/IHKA38-2/0x36", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 54, hex: "0x36", table: "f5754d", de: "frei 0x36", ru: "Не занято (0x36)" },
    Dtc { code: "IHKA/IHKA38-2/0x37", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 55, hex: "0x37", table: "f5754d", de: "frei 0x37", ru: "Не занято (0x37)" },
    Dtc { code: "IHKA/IHKA38-2/0x38", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 56, hex: "0x38", table: "f5754d", de: "frei 0x38", ru: "Не занято (0x38)" },
    Dtc { code: "IHKA/IHKA38-2/0x39", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 57, hex: "0x39", table: "f5754d", de: "frei 0x39", ru: "Не занято (0x39)" },
    Dtc { code: "IHKA/IHKA38-2/0x3A", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 58, hex: "0x3A", table: "f5754d", de: "frei 0x3A", ru: "Не занято (0x3A)" },
    Dtc { code: "IHKA/IHKA38-2/0x3B", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 59, hex: "0x3B", table: "f5754d", de: "frei 0x3B", ru: "Не занято (0x3B)" },
    Dtc { code: "IHKA/IHKA38-2/0x3C", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 60, hex: "0x3C", table: "f5754d", de: "frei 0x3C", ru: "Не занято (0x3C)" },
    Dtc { code: "IHKA/IHKA38-2/0x3D", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 61, hex: "0x3D", table: "f5754d", de: "frei 0x3D", ru: "Не занято (0x3D)" },
    Dtc { code: "IHKA/IHKA38-2/0x3E", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 62, hex: "0x3E", table: "f5754d", de: "frei 0x3E", ru: "Не занято (0x3E)" },
    Dtc { code: "IHKA/IHKA38-2/0x3F", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 63, hex: "0x3F", table: "f5754d", de: "frei 0x3F", ru: "Не занято (0x3F)" },
    Dtc { code: "IHKA/IHKA38-2/0x40", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 64, hex: "0x40", table: "f5754d", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA38-2/0x41", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 65, hex: "0x41", table: "f5754d", de: "frei 0x41", ru: "Не занято (0x41)" },
    Dtc { code: "IHKA/IHKA38-2/0x42", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 66, hex: "0x42", table: "f5754d", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA38-2/0x43", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 67, hex: "0x43", table: "f5754d", de: "frei 0x43", ru: "Не занято (0x43)" },
    Dtc { code: "IHKA/IHKA38-2/0x44", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 68, hex: "0x44", table: "f5754d", de: "frei 0x44", ru: "Не занято (0x44)" },
    Dtc { code: "IHKA/IHKA38-2/0x45", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 69, hex: "0x45", table: "f5754d", de: "frei 0x45", ru: "Не занято (0x45)" },
    Dtc { code: "IHKA/IHKA38-2/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA38-2", dec: 255, hex: "0xFF", table: "f5754d", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA38-3 — Fehlerort, вариант IHKA38 3, массив `f5755e`
    Dtc { code: "IHKA/IHKA38-3/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 0, hex: "0x00", table: "f5755e", de: "Belueftungsklappenmotor links", ru: "Мотор заслонки вентиляции левый" },
    Dtc { code: "IHKA/IHKA38-3/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 1, hex: "0x01", table: "f5755e", de: "Belueftungsklappenmotor rechts", ru: "Мотор заслонки вентиляции правый" },
    Dtc { code: "IHKA/IHKA38-3/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 2, hex: "0x02", table: "f5755e", de: "Umluftklappenmotor", ru: "Мотор заслонки рециркуляции" },
    Dtc { code: "IHKA/IHKA38-3/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 3, hex: "0x03", table: "f5755e", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA38-3/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 4, hex: "0x04", table: "f5755e", de: "Fussraumklappenmotor links", ru: "Мотор заслонки пространства для ног левый" },
    Dtc { code: "IHKA/IHKA38-3/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 5, hex: "0x05", table: "f5755e", de: "Fussraumklappenmotor rechts", ru: "Мотор заслонки пространства для ног правый" },
    Dtc { code: "IHKA/IHKA38-3/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 6, hex: "0x06", table: "f5755e", de: "Schichtungsklappenmotor links", ru: "Мотор заслонки разделения потоков левый" },
    Dtc { code: "IHKA/IHKA38-3/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 7, hex: "0x07", table: "f5755e", de: "Schichtungsklappenmotor rechts", ru: "Мотор заслонки разделения потоков правый" },
    Dtc { code: "IHKA/IHKA38-3/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 8, hex: "0x08", table: "f5755e", de: "Fondraumklappenmotor", ru: "Мотор заслонки заднего отсека" },
    Dtc { code: "IHKA/IHKA38-3/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 9, hex: "0x09", table: "f5755e", de: "frei 0x09", ru: "Не занято (0x09)" },
    Dtc { code: "IHKA/IHKA38-3/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 10, hex: "0x0A", table: "f5755e", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHKA38-3/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 11, hex: "0x0B", table: "f5755e", de: "frei 0x0B", ru: "Не занято (0x0B)" },
    Dtc { code: "IHKA/IHKA38-3/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 12, hex: "0x0C", table: "f5755e", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA38-3/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 13, hex: "0x0D", table: "f5755e", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA38-3/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 14, hex: "0x0E", table: "f5755e", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKA38-3/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 15, hex: "0x0F", table: "f5755e", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKA38-3/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 16, hex: "0x10", table: "f5755e", de: "frei 0x10", ru: "Не занято (0x10)" },
    Dtc { code: "IHKA/IHKA38-3/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 17, hex: "0x11", table: "f5755e", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA38-3/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 18, hex: "0x12", table: "f5755e", de: "frei 0x12", ru: "Не занято (0x12)" },
    Dtc { code: "IHKA/IHKA38-3/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 19, hex: "0x13", table: "f5755e", de: "Solarsensor rechts", ru: "Датчик солнечного освещения правый" },
    Dtc { code: "IHKA/IHKA38-3/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 20, hex: "0x14", table: "f5755e", de: "Schichtungspotentiometer hinten", ru: "Потенциометр разделения потоков задний" },
    Dtc { code: "IHKA/IHKA38-3/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 21, hex: "0x15", table: "f5755e", de: "Schichtungspotentiometer vorne", ru: "Потенциометр разделения потоков передний" },
    Dtc { code: "IHKA/IHKA38-3/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 22, hex: "0x16", table: "f5755e", de: "Belueftungstemperaturfuehler rechts", ru: "Датчик температуры вентиляции правый" },
    Dtc { code: "IHKA/IHKA38-3/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 23, hex: "0x17", table: "f5755e", de: "Belueftungstemperaturfuehler links", ru: "Датчик температуры вентиляции левый" },
    Dtc { code: "IHKA/IHKA38-3/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 24, hex: "0x18", table: "f5755e", de: "frei 0x18", ru: "Не занято (0x18)" },
    Dtc { code: "IHKA/IHKA38-3/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 25, hex: "0x19", table: "f5755e", de: "frei 0x19", ru: "Не занято (0x19)" },
    Dtc { code: "IHKA/IHKA38-3/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 26, hex: "0x1A", table: "f5755e", de: "frei 0x1A", ru: "Не занято (0x1A)" },
    Dtc { code: "IHKA/IHKA38-3/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 27, hex: "0x1B", table: "f5755e", de: "Solarsensor links", ru: "Датчик солнечного освещения левый" },
    Dtc { code: "IHKA/IHKA38-3/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 28, hex: "0x1C", table: "f5755e", de: "frei 0x1C", ru: "Не занято (0x1C)" },
    Dtc { code: "IHKA/IHKA38-3/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 29, hex: "0x1D", table: "f5755e", de: "frei 0x1D", ru: "Не занято (0x1D)" },
    Dtc { code: "IHKA/IHKA38-3/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 30, hex: "0x1E", table: "f5755e", de: "frei 0x1E", ru: "Не занято (0x1E)" },
    Dtc { code: "IHKA/IHKA38-3/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 31, hex: "0x1F", table: "f5755e", de: "frei 0x1F", ru: "Не занято (0x1F)" },
    Dtc { code: "IHKA/IHKA38-3/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 32, hex: "0x20", table: "f5755e", de: "Zuheizer", ru: "Дополнительный отопитель" },
    Dtc { code: "IHKA/IHKA38-3/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 33, hex: "0x21", table: "f5755e", de: "Standheizung Unterspannung", ru: "Автономный отопитель: пониженное напряжение" },
    Dtc { code: "IHKA/IHKA38-3/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 34, hex: "0x22", table: "f5755e", de: "Standheizung Stoerung", ru: "Автономный отопитель: сбой" },
    Dtc { code: "IHKA/IHKA38-3/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 35, hex: "0x23", table: "f5755e", de: "frei 0x23", ru: "Не занято (0x23)" },
    Dtc { code: "IHKA/IHKA38-3/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 36, hex: "0x24", table: "f5755e", de: "frei 0x24", ru: "Не занято (0x24)" },
    Dtc { code: "IHKA/IHKA38-3/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 37, hex: "0x25", table: "f5755e", de: "frei 0x25", ru: "Не занято (0x25)" },
    Dtc { code: "IHKA/IHKA38-3/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 38, hex: "0x26", table: "f5755e", de: "frei 0x26", ru: "Не занято (0x26)" },
    Dtc { code: "IHKA/IHKA38-3/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 39, hex: "0x27", table: "f5755e", de: "frei 0x27", ru: "Не занято (0x27)" },
    Dtc { code: "IHKA/IHKA38-3/0x28", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 40, hex: "0x28", table: "f5755e", de: "frei 0x28", ru: "Не занято (0x28)" },
    Dtc { code: "IHKA/IHKA38-3/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 41, hex: "0x29", table: "f5755e", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKA38-3/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 42, hex: "0x2A", table: "f5755e", de: "Relais Frontscheibenheizung", ru: "Реле обогрева лобового стекла" },
    Dtc { code: "IHKA/IHKA38-3/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 43, hex: "0x2B", table: "f5755e", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA38-3/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 44, hex: "0x2C", table: "f5755e", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKA38-3/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 45, hex: "0x2D", table: "f5755e", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA38-3/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 46, hex: "0x2E", table: "f5755e", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKA38-3/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 47, hex: "0x2F", table: "f5755e", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKA38-3/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 48, hex: "0x30", table: "f5755e", de: "Standheizung Sperrventil", ru: "Автономный отопитель: запорный клапан" },
    Dtc { code: "IHKA/IHKA38-3/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 49, hex: "0x31", table: "f5755e", de: "frei 0x31", ru: "Не занято (0x31)" },
    Dtc { code: "IHKA/IHKA38-3/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 50, hex: "0x32", table: "f5755e", de: "frei 0x32", ru: "Не занято (0x32)" },
    Dtc { code: "IHKA/IHKA38-3/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 51, hex: "0x33", table: "f5755e", de: "frei 0x33", ru: "Не занято (0x33)" },
    Dtc { code: "IHKA/IHKA38-3/0x34", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 52, hex: "0x34", table: "f5755e", de: "frei 0x34", ru: "Не занято (0x34)" },
    Dtc { code: "IHKA/IHKA38-3/0x35", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 53, hex: "0x35", table: "f5755e", de: "frei 0x35", ru: "Не занято (0x35)" },
    Dtc { code: "IHKA/IHKA38-3/0x36", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 54, hex: "0x36", table: "f5755e", de: "frei 0x36", ru: "Не занято (0x36)" },
    Dtc { code: "IHKA/IHKA38-3/0x37", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 55, hex: "0x37", table: "f5755e", de: "frei 0x37", ru: "Не занято (0x37)" },
    Dtc { code: "IHKA/IHKA38-3/0x38", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 56, hex: "0x38", table: "f5755e", de: "frei 0x38", ru: "Не занято (0x38)" },
    Dtc { code: "IHKA/IHKA38-3/0x39", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 57, hex: "0x39", table: "f5755e", de: "frei 0x39", ru: "Не занято (0x39)" },
    Dtc { code: "IHKA/IHKA38-3/0x3A", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 58, hex: "0x3A", table: "f5755e", de: "frei 0x3A", ru: "Не занято (0x3A)" },
    Dtc { code: "IHKA/IHKA38-3/0x3B", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 59, hex: "0x3B", table: "f5755e", de: "frei 0x3B", ru: "Не занято (0x3B)" },
    Dtc { code: "IHKA/IHKA38-3/0x3C", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 60, hex: "0x3C", table: "f5755e", de: "frei 0x3C", ru: "Не занято (0x3C)" },
    Dtc { code: "IHKA/IHKA38-3/0x3D", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 61, hex: "0x3D", table: "f5755e", de: "frei 0x3D", ru: "Не занято (0x3D)" },
    Dtc { code: "IHKA/IHKA38-3/0x3E", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 62, hex: "0x3E", table: "f5755e", de: "frei 0x3E", ru: "Не занято (0x3E)" },
    Dtc { code: "IHKA/IHKA38-3/0x3F", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 63, hex: "0x3F", table: "f5755e", de: "frei 0x3F", ru: "Не занято (0x3F)" },
    Dtc { code: "IHKA/IHKA38-3/0x40", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 64, hex: "0x40", table: "f5755e", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA38-3/0x41", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 65, hex: "0x41", table: "f5755e", de: "frei 0x41", ru: "Не занято (0x41)" },
    Dtc { code: "IHKA/IHKA38-3/0x42", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 66, hex: "0x42", table: "f5755e", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA38-3/0x43", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 67, hex: "0x43", table: "f5755e", de: "frei 0x43", ru: "Не занято (0x43)" },
    Dtc { code: "IHKA/IHKA38-3/0x44", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 68, hex: "0x44", table: "f5755e", de: "frei 0x44", ru: "Не занято (0x44)" },
    Dtc { code: "IHKA/IHKA38-3/0x45", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 69, hex: "0x45", table: "f5755e", de: "frei 0x45", ru: "Не занято (0x45)" },
    Dtc { code: "IHKA/IHKA38-3/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA38-3", dec: 255, hex: "0xFF", table: "f5755e", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA39-5 — Fehlerort, вариант IHKA39 5, массив `f5757g`
    Dtc { code: "IHKA/IHKA39-5/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 0, hex: "0x00", table: "f5757g", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKA39-5/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 1, hex: "0x01", table: "f5757g", de: "Staudruckklappenmotor", ru: "Мотор заслонки динамического наддува" },
    Dtc { code: "IHKA/IHKA39-5/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 2, hex: "0x02", table: "f5757g", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKA39-5/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 3, hex: "0x03", table: "f5757g", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA39-5/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 4, hex: "0x04", table: "f5757g", de: "Fondraumklappenmotor", ru: "Мотор заслонки заднего отсека" },
    Dtc { code: "IHKA/IHKA39-5/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 5, hex: "0x05", table: "f5757g", de: "Frischluft/Umluftklappenmotor", ru: "Мотор заслонки приточного воздуха и рециркуляции" },
    Dtc { code: "IHKA/IHKA39-5/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 6, hex: "0x06", table: "f5757g", de: "Reserve-Motor", ru: "Резервный мотор" },
    Dtc { code: "IHKA/IHKA39-5/0x07", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 7, hex: "0x07", table: "f5757g", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA39-5/0x08", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 8, hex: "0x08", table: "f5757g", de: "Innenraumtemperaturfuehler im Bedienteil", ru: "Датчик температуры салона в панели управления" },
    Dtc { code: "IHKA/IHKA39-5/0x09", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 9, hex: "0x09", table: "f5757g", de: "Phototransistor im Bedienteil", ru: "Фототранзистор в панели управления" },
    Dtc { code: "IHKA/IHKA39-5/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 10, hex: "0x0A", table: "f5757g", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA39-5/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 11, hex: "0x0B", table: "f5757g", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHKA39-5/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 12, hex: "0x0C", table: "f5757g", de: "Latentwaermespeicher Temperaturfuehler", ru: "Датчик температуры теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39-5/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 13, hex: "0x0D", table: "f5757g", de: "Beschlagsensor", ru: "Датчик запотевания" },
    Dtc { code: "IHKA/IHKA39-5/0x0E", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 14, hex: "0x0E", table: "f5757g", de: "Fondraumpotentiometer", ru: "Потенциометр заднего отсека" },
    Dtc { code: "IHKA/IHKA39-5/0x0F", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 15, hex: "0x0F", table: "f5757g", de: "Fondgeblaese", ru: "Вентилятор заднего отсека" },
    Dtc { code: "IHKA/IHKA39-5/0x10", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 16, hex: "0x10", table: "f5757g", de: "Klemme 30", ru: "Клемма 30" },
    Dtc { code: "IHKA/IHKA39-5/0x11", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 17, hex: "0x11", table: "f5757g", de: "Solarsensor rechts", ru: "Датчик солнечного освещения правый" },
    Dtc { code: "IHKA/IHKA39-5/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 18, hex: "0x12", table: "f5757g", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA39-5/0x13", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 19, hex: "0x13", table: "f5757g", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHKA39-5/0x14", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 20, hex: "0x14", table: "f5757g", de: "Solarsensor links", ru: "Датчик солнечного освещения левый" },
    Dtc { code: "IHKA/IHKA39-5/0x15", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 21, hex: "0x15", table: "f5757g", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA39-5/0x16", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 22, hex: "0x16", table: "f5757g", de: "Versorgungsspannung Fondraumpotentiometer", ru: "Напряжение питания потенциометра заднего отсека" },
    Dtc { code: "IHKA/IHKA39-5/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 23, hex: "0x17", table: "f5757g", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA39-5/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 24, hex: "0x18", table: "f5757g", de: "Relais Zusatzluefter", ru: "Реле дополнительного вентилятора" },
    Dtc { code: "IHKA/IHKA39-5/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 25, hex: "0x19", table: "f5757g", de: "Relais Spritzduesenheizung", ru: "Реле обогрева форсунок омывателя" },
    Dtc { code: "IHKA/IHKA39-5/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 26, hex: "0x1A", table: "f5757g", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA39-5/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 27, hex: "0x1B", table: "f5757g", de: "Magnetkupplung Klimakompressor", ru: "Электромагнитная муфта компрессора кондиционера" },
    Dtc { code: "IHKA/IHKA39-5/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 28, hex: "0x1C", table: "f5757g", de: "frei 28", ru: "Не занято (28)" },
    Dtc { code: "IHKA/IHKA39-5/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 29, hex: "0x1D", table: "f5757g", de: "frei 29", ru: "Не занято (29)" },
    Dtc { code: "IHKA/IHKA39-5/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 30, hex: "0x1E", table: "f5757g", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA39-5/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 31, hex: "0x1F", table: "f5757g", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHKA39-5/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 32, hex: "0x20", table: "f5757g", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHKA39-5/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 33, hex: "0x21", table: "f5757g", de: "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil", ru: "Автономный отопитель, запорный клапан или переключающий клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39-5/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 34, hex: "0x22", table: "f5757g", de: "frei 34", ru: "Не занято (34)" },
    Dtc { code: "IHKA/IHKA39-5/0x23", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 35, hex: "0x23", table: "f5757g", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA39-5/0x24", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 36, hex: "0x24", table: "f5757g", de: "Stellgroesse Y links", ru: "Величина регулирования Y, левая" },
    Dtc { code: "IHKA/IHKA39-5/0x25", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 37, hex: "0x25", table: "f5757g", de: "Stellgroesse Y rechts", ru: "Величина регулирования Y, правая" },
    Dtc { code: "IHKA/IHKA39-5/0x26", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 38, hex: "0x26", table: "f5757g", de: "Waermetauschersolltemperatur links", ru: "Заданная температура теплообменника, левая" },
    Dtc { code: "IHKA/IHKA39-5/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 39, hex: "0x27", table: "f5757g", de: "Waermetauschersolltemperatur rechts", ru: "Заданная температура теплообменника, правая" },
    Dtc { code: "IHKA/IHKA39-5/0x27", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 39, hex: "0x27", table: "f5757g", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/IHKA39-5/0x29", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 41, hex: "0x29", table: "f5757g", de: "Fahrzeuggeschwindigkeit", ru: "Скорость автомобиля" },
    Dtc { code: "IHKA/IHKA39-5/0x2A", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 42, hex: "0x2A", table: "f5757g", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "IHKA/IHKA39-5/0x2B", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 43, hex: "0x2B", table: "f5757g", de: "Motordrehzahl", ru: "Частота вращения двигателя" },
    Dtc { code: "IHKA/IHKA39-5/0x2C", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 44, hex: "0x2C", table: "f5757g", de: "Klemme 58g", ru: "Клемма 58g" },
    Dtc { code: "IHKA/IHKA39-5/0x2D", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 45, hex: "0x2D", table: "f5757g", de: "LCD Hinterleuchtung", ru: "Подсветка ЖК-дисплея" },
    Dtc { code: "IHKA/IHKA39-5/0x2E", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 46, hex: "0x2E", table: "f5757g", de: "Latentwaermespeicher Absperrventil", ru: "Запорный клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHKA39-5/0x2F", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 47, hex: "0x2F", table: "f5757g", de: "Motor laeuft", ru: "Двигатель работает" },
    Dtc { code: "IHKA/IHKA39-5/0x30", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 48, hex: "0x30", table: "f5757g", de: "Standlueftung ein/aus", ru: "Вентиляция на стоянке: включение и выключение" },
    Dtc { code: "IHKA/IHKA39-5/0x31", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 49, hex: "0x31", table: "f5757g", de: "Standheizung ein/aus", ru: "Автономный отопитель: включение и выключение" },
    Dtc { code: "IHKA/IHKA39-5/0x32", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 50, hex: "0x32", table: "f5757g", de: "Zuheizer", ru: "Дополнительный отопитель" },
    Dtc { code: "IHKA/IHKA39-5/0x33", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 51, hex: "0x33", table: "f5757g", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKA39-5/0x34", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 52, hex: "0x34", table: "f5757g", de: "Energiesparmode aktiviert", ru: "Режим энергосбережения активирован" },
    Dtc { code: "IHKA/IHKA39-5/0x35", module: "IHKA", addr: 0x5B, variant: "IHKA39-5", dec: 53, hex: "0x35", table: "f5757g", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKA46-3 — Fehlerort, вариант IHKA46 3, массив `k`
    Dtc { code: "IHKA/IHKA46-3/0x00", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 0, hex: "0x00", table: "k", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/IHKA46-3/0x01", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 1, hex: "0x01", table: "k", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/IHKA46-3/0x02", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 2, hex: "0x02", table: "k", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/IHKA46-3/0x03", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 3, hex: "0x03", table: "k", de: "Frischluft/Umluftklappenmotor links", ru: "Мотор заслонки приточного воздуха и рециркуляции левый" },
    Dtc { code: "IHKA/IHKA46-3/0x04", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 4, hex: "0x04", table: "k", de: "Frischluft/Umluftklappenmotor rechts", ru: "Мотор заслонки приточного воздуха и рециркуляции правый" },
    Dtc { code: "IHKA/IHKA46-3/0x05", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 5, hex: "0x05", table: "k", de: "Falsches Klimageraet IHKR", ru: "Установлен неподходящий блок IHKR" },
    Dtc { code: "IHKA/IHKA46-3/0x06", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 6, hex: "0x06", table: "k", de: "Drucksensor, AUC Versorgung", ru: "Датчик давления, питание AUC" },
    Dtc { code: "IHKA/IHKA46-3/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 11, hex: "0x0B", table: "k", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/IHKA46-3/0x0D", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 13, hex: "0x0D", table: "k", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/IHKA46-3/0x12", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 18, hex: "0x12", table: "k", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKA46-3/0x17", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 23, hex: "0x17", table: "k", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHKA46-3/0x18", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 24, hex: "0x18", table: "k", de: "Zuheizer Relais", ru: "Реле дополнительного отопителя" },
    Dtc { code: "IHKA/IHKA46-3/0x19", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 25, hex: "0x19", table: "k", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHKA46-3/0x1A", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 26, hex: "0x1A", table: "k", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/IHKA46-3/0x1B", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 27, hex: "0x1B", table: "k", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKA46-3/0x1C", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 28, hex: "0x1C", table: "k", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKA46-3/0x1D", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 29, hex: "0x1D", table: "k", de: "Kommunikation mit dem Zuheizer", ru: "Связь с дополнительным отопителем" },
    Dtc { code: "IHKA/IHKA46-3/0x1E", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 30, hex: "0x1E", table: "k", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/IHKA46-3/0x1F", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 31, hex: "0x1F", table: "k", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/IHKA46-3/0x20", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 32, hex: "0x20", table: "k", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/IHKA46-3/0x21", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 33, hex: "0x21", table: "k", de: "Solarsensor", ru: "Датчик солнечного освещения" },
    Dtc { code: "IHKA/IHKA46-3/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 255, hex: "0xFF", table: "k", de: "Energiesparmode aktiv", ru: "Режим энергосбережения активен" },
    Dtc { code: "IHKA/IHKA46-3/0x22", module: "IHKA", addr: 0x5B, variant: "IHKA46-3", dec: 34, hex: "0x22", table: "k", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHKAR50R — Fehlerort, вариант IHKAR50R, массив `q`
    Dtc { code: "IHKA/IHKAR50R/0x00", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 0, hex: "0x00", table: "q", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/IHKAR50R/0x01", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 1, hex: "0x01", table: "q", de: "RMP Motor Temperaturmischklappe", ru: "RMP мотор заслонки смешивания температуры" },
    Dtc { code: "IHKA/IHKAR50R/0x04", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 4, hex: "0x04", table: "q", de: "Solarsensor", ru: "Датчик солнечного освещения" },
    Dtc { code: "IHKA/IHKAR50R/0x06", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 6, hex: "0x06", table: "q", de: "RMP Motor Luftverteilungsklappe", ru: "RMP мотор заслонки распределения воздуха" },
    Dtc { code: "IHKA/IHKAR50R/0x07", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 7, hex: "0x07", table: "q", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/IHKAR50R/0x08", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 8, hex: "0x08", table: "q", de: "Versorgungsspannung RMP", ru: "Напряжение питания RMP" },
    Dtc { code: "IHKA/IHKAR50R/0x09", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 9, hex: "0x09", table: "q", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/IHKAR50R/0x0A", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 10, hex: "0x0A", table: "q", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/IHKAR50R/0x0B", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 11, hex: "0x0B", table: "q", de: "Motor Luftverteilungsklappe", ru: "Мотор заслонки распределения воздуха" },
    Dtc { code: "IHKA/IHKAR50R/0x0C", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 12, hex: "0x0C", table: "q", de: "Motor Temperaturmischklappe", ru: "Мотор заслонки смешивания температуры" },
    Dtc { code: "IHKA/IHKAR50R/0x63", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 99, hex: "0x63", table: "q", de: "Energiesparmode aktiv", ru: "Режим энергосбережения активен" },
    Dtc { code: "IHKA/IHKAR50R/0xFF", module: "IHKA", addr: 0x5B, variant: "IHKAR50R", dec: 255, hex: "0xFF", table: "q", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / ATC40 — Fehlerort, вариант ATC40, массив `f5751a`
    Dtc { code: "IHKA/ATC40/0x11", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 17, hex: "0x11", table: "f5751a", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/ATC40/0x12", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 18, hex: "0x12", table: "f5751a", de: "Aussentemperatur", ru: "Наружная температура" },
    Dtc { code: "IHKA/ATC40/0x13", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 19, hex: "0x13", table: "f5751a", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/ATC40/0x14", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 20, hex: "0x14", table: "f5751a", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/ATC40/0x21", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 33, hex: "0x21", table: "f5751a", de: "Solarsensor links", ru: "Датчик солнечного освещения левый" },
    Dtc { code: "IHKA/ATC40/0x22", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 34, hex: "0x22", table: "f5751a", de: "Solarsensor rechts", ru: "Датчик солнечного освещения правый" },
    Dtc { code: "IHKA/ATC40/0x31", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 49, hex: "0x31", table: "f5751a", de: "Temperatur-Mischklappenmotor oder Potentiometer links", ru: "Мотор заслонки смешивания температуры или её потенциометр слева" },
    Dtc { code: "IHKA/ATC40/0x32", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 50, hex: "0x32", table: "f5751a", de: "Temperatur-Mischklappenmotor oder Potentiometer rechts", ru: "Мотор заслонки смешивания температуры или её потенциометр справа" },
    Dtc { code: "IHKA/ATC40/0x33", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 51, hex: "0x33", table: "f5751a", de: "Luftverteilungsklappenmotor oder Potentiometer", ru: "Мотор заслонки распределения воздуха или потенциометр" },
    Dtc { code: "IHKA/ATC40/0xFF", module: "IHKA", addr: 0x5B, variant: "ATC40", dec: 255, hex: "0xFF", table: "f5751a", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / IHR39 — Fehlerort, вариант IHR39, массив `f5758h`
    Dtc { code: "IHKA/IHR39/0x0B", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 11, hex: "0x0B", table: "f5758h", de: "Frischluftklappenmotor", ru: "Мотор заслонки приточного воздуха" },
    Dtc { code: "IHKA/IHR39/0x0D", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 13, hex: "0x0D", table: "f5758h", de: "Sollwertsteller links", ru: "Задатчик левый" },
    Dtc { code: "IHKA/IHR39/0x0E", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 14, hex: "0x0E", table: "f5758h", de: "Sollwertsteller rechts", ru: "Задатчик правый" },
    Dtc { code: "IHKA/IHR39/0x10", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 16, hex: "0x10", table: "f5758h", de: "Waermetauscherfuehler links", ru: "Датчик теплообменника левый" },
    Dtc { code: "IHKA/IHR39/0x11", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 17, hex: "0x11", table: "f5758h", de: "Waermetauscherfuehler rechts", ru: "Датчик теплообменника правый" },
    Dtc { code: "IHKA/IHR39/0x20", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 32, hex: "0x20", table: "f5758h", de: "Fussraumtemperaturfuehler links", ru: "Датчик температуры пространства для ног левый" },
    Dtc { code: "IHKA/IHR39/0x21", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 33, hex: "0x21", table: "f5758h", de: "Fussraumtemperaturfuehler rechts", ru: "Датчик температуры пространства для ног правый" },
    Dtc { code: "IHKA/IHR39/0x24", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 36, hex: "0x24", table: "f5758h", de: "Heckscheibenheizung Taste mit LED", ru: "Кнопка обогрева заднего стекла со светодиодом" },
    Dtc { code: "IHKA/IHR39/0x26", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 38, hex: "0x26", table: "f5758h", de: "Umluft Taste mit LED", ru: "Кнопка рециркуляции со светодиодом" },
    Dtc { code: "IHKA/IHR39/0x2A", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 42, hex: "0x2A", table: "f5758h", de: "Relais Spritzduesenheizung", ru: "Реле обогрева форсунок омывателя" },
    Dtc { code: "IHKA/IHR39/0x2B", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 43, hex: "0x2B", table: "f5758h", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/IHR39/0x2D", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 45, hex: "0x2D", table: "f5758h", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/IHR39/0x2E", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 46, hex: "0x2E", table: "f5758h", de: "Wasserventil links", ru: "Водяной клапан левый" },
    Dtc { code: "IHKA/IHR39/0x2F", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 47, hex: "0x2F", table: "f5758h", de: "Wasserventil rechts", ru: "Водяной клапан правый" },
    Dtc { code: "IHKA/IHR39/0x30", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 48, hex: "0x30", table: "f5758h", de: "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil", ru: "Автономный отопитель, запорный клапан или переключающий клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHR39/0x31", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 49, hex: "0x31", table: "f5758h", de: "Standheizung Weckleitung, Latentwaermespeicher Geblaeserelais", ru: "Автономный отопитель, сигнал пробуждения или реле вентилятора теплоаккумулятора" },
    Dtc { code: "IHKA/IHR39/0x32", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 50, hex: "0x32", table: "f5758h", de: "Latentwaermespeicher Temperaturfuehler", ru: "Датчик температуры теплоаккумулятора" },
    Dtc { code: "IHKA/IHR39/0x33", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 51, hex: "0x33", table: "f5758h", de: "Latentwaermespeicher Absperrventil", ru: "Запорный клапан теплоаккумулятора" },
    Dtc { code: "IHKA/IHR39/0xFF", module: "IHKA", addr: 0x5B, variant: "IHR39", dec: 255, hex: "0xFF", table: "f5758h", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / UNUSED — Fehlerort — НЕ ИСПОЛЬЗУЕТСЯ (переключатель не ссылается), массив `n`
    Dtc { code: "IHKA/UNUSED/0x00", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 0, hex: "0x00", table: "n", de: "Belueftungsklappenmotor", ru: "Мотор заслонки вентиляции" },
    Dtc { code: "IHKA/UNUSED/0x01", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 1, hex: "0x01", table: "n", de: "Entfrostungsklappenmotor", ru: "Мотор заслонки обдува лобового стекла" },
    Dtc { code: "IHKA/UNUSED/0x02", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 2, hex: "0x02", table: "n", de: "Fussraumklappenmotor", ru: "Мотор заслонки пространства для ног" },
    Dtc { code: "IHKA/UNUSED/0x03", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 3, hex: "0x03", table: "n", de: "Frischluft/Umluftklappenmotor links", ru: "Мотор заслонки приточного воздуха и рециркуляции левый" },
    Dtc { code: "IHKA/UNUSED/0x04", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 4, hex: "0x04", table: "n", de: "Frischluft/Umluftklappenmotor rechts", ru: "Мотор заслонки приточного воздуха и рециркуляции правый" },
    Dtc { code: "IHKA/UNUSED/0x05", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 5, hex: "0x05", table: "n", de: "Falsches Klimageraet IHKR", ru: "Установлен неподходящий блок IHKR" },
    Dtc { code: "IHKA/UNUSED/0x06", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 6, hex: "0x06", table: "n", de: "Drucksensor, AUC Versorgung", ru: "Датчик давления, питание AUC" },
    Dtc { code: "IHKA/UNUSED/0x0B", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 11, hex: "0x0B", table: "n", de: "Verdampferfuehler", ru: "Датчик испарителя" },
    Dtc { code: "IHKA/UNUSED/0x0D", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 13, hex: "0x0D", table: "n", de: "Waermetauscherfuehler", ru: "Датчик теплообменника" },
    Dtc { code: "IHKA/UNUSED/0x12", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 18, hex: "0x12", table: "n", de: "Innenraumtemperaturfuehler", ru: "Датчик температуры салона" },
    Dtc { code: "IHKA/UNUSED/0x17", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 23, hex: "0x17", table: "n", de: "Relais Heckscheibenheizung", ru: "Реле обогрева заднего стекла" },
    Dtc { code: "IHKA/UNUSED/0x18", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 24, hex: "0x18", table: "n", de: "Zuheizer Relais", ru: "Реле дополнительного отопителя" },
    Dtc { code: "IHKA/UNUSED/0x19", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 25, hex: "0x19", table: "n", de: "Zusatzwasserpumpe", ru: "Дополнительный водяной насос" },
    Dtc { code: "IHKA/UNUSED/0x1A", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 26, hex: "0x1A", table: "n", de: "Wasserventil", ru: "Водяной клапан" },
    Dtc { code: "IHKA/UNUSED/0x1B", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 27, hex: "0x1B", table: "n", de: "Geblaesesteuerspannung", ru: "Управляющее напряжение вентилятора" },
    Dtc { code: "IHKA/UNUSED/0x1C", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 28, hex: "0x1C", table: "n", de: "Innenfuehlergeblaese", ru: "Вентилятор датчика температуры салона" },
    Dtc { code: "IHKA/UNUSED/0x1D", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 29, hex: "0x1D", table: "n", de: "Kommunikation mit dem Zuheizer", ru: "Связь с дополнительным отопителем" },
    Dtc { code: "IHKA/UNUSED/0x1E", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 30, hex: "0x1E", table: "n", de: "AUC Sensor", ru: "Датчик AUC" },
    Dtc { code: "IHKA/UNUSED/0x1F", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 31, hex: "0x1F", table: "n", de: "Drucksensor", ru: "Датчик давления" },
    Dtc { code: "IHKA/UNUSED/0x20", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 32, hex: "0x20", table: "n", de: "AUC Heizung", ru: "Обогрев датчика AUC" },
    Dtc { code: "IHKA/UNUSED/0x21", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 33, hex: "0x21", table: "n", de: "Solarsensor", ru: "Датчик солнечного освещения" },
    Dtc { code: "IHKA/UNUSED/0xFF", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 255, hex: "0xFF", table: "n", de: "Energiesparmode aktiv", ru: "Режим энергосбережения активен" },
    Dtc { code: "IHKA/UNUSED/0x22", module: "IHKA", addr: 0x5B, variant: "UNUSED", dec: 34, hex: "0x22", table: "n", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // IHKA / ART — Fehlerart (битовая маска), массив `r`
    Dtc { code: "IHKA/ART/0x00", module: "IHKA", addr: 0x5B, variant: "ART", dec: 0, hex: "0x00", table: "r", de: "--", ru: "Нет данных" },
    Dtc { code: "IHKA/ART/0x01", module: "IHKA", addr: 0x5B, variant: "ART", dec: 1, hex: "0x01", table: "r", de: "Kurzschluss gegen U-Batt", ru: "Короткое замыкание на плюс бортсети" },
    Dtc { code: "IHKA/ART/0x02", module: "IHKA", addr: 0x5B, variant: "ART", dec: 2, hex: "0x02", table: "r", de: "Kurzschluss gegen Masse", ru: "Короткое замыкание на массу" },
    Dtc { code: "IHKA/ART/0x04", module: "IHKA", addr: 0x5B, variant: "ART", dec: 4, hex: "0x04", table: "r", de: "Leitungsunterbrechung", ru: "Обрыв цепи" },
    Dtc { code: "IHKA/ART/0x08", module: "IHKA", addr: 0x5B, variant: "ART", dec: 8, hex: "0x08", table: "r", de: "unplausibler Wert, ungueltiger Arbeitsbereich", ru: "Недостоверное значение, недопустимый рабочий диапазон" },
    Dtc { code: "IHKA/ART/0x40", module: "IHKA", addr: 0x5B, variant: "ART", dec: 64, hex: "0x40", table: "r", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "IHKA/ART/0x80", module: "IHKA", addr: 0x5B, variant: "ART", dec: 128, hex: "0x80", table: "r", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "IHKA/ART/0xFF", module: "IHKA", addr: 0x5B, variant: "ART", dec: 255, hex: "0xFF", table: "r", de: "unbekannte Fehlerart", ru: "Неизвестный тип неисправности" },
    // LCM / LCM — Fehlerort LCM (варианты LCM, LCM A..IV, LME38), массив `f5760a`
    Dtc { code: "LCM/LCM/0x0A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 10, hex: "0x0A", table: "f5760a", de: "RAM-Fehler des Mikro-Prozessors", ru: "Неисправность ОЗУ микропроцессора" },
    Dtc { code: "LCM/LCM/0x0B", module: "LCM", addr: 0xD0, variant: "LCM", dec: 11, hex: "0x0B", table: "f5760a", de: "ROM-Fehler des Mikro-Prozessors", ru: "Неисправность ПЗУ микропроцессора" },
    Dtc { code: "LCM/LCM/0x0C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 12, hex: "0x0C", table: "f5760a", de: "EEPROM-Fehler des Mikro-Prozessors", ru: "Неисправность EEPROM микропроцессора" },
    Dtc { code: "LCM/LCM/0x0D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 13, hex: "0x0D", table: "f5760a", de: "redundante Eingaenge melden Widerspruch", ru: "Дублирующие входы противоречат друг другу" },
    Dtc { code: "LCM/LCM/0x0E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 14, hex: "0x0E", table: "f5760a", de: "PowerMOS-Statusleitung 1 staendig aktiv", ru: "Статусная линия PowerMOS 1: постоянно активна" },
    Dtc { code: "LCM/LCM/0x0F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 15, hex: "0x0F", table: "f5760a", de: "PowerMOS-Statusleitung 2 staendig aktiv", ru: "Статусная линия PowerMOS 2: постоянно активна" },
    Dtc { code: "LCM/LCM/0x10", module: "LCM", addr: 0xD0, variant: "LCM", dec: 16, hex: "0x10", table: "f5760a", de: "PowerMOS-Statusleitung 3 staendig aktiv", ru: "Статусная линия PowerMOS 3: постоянно активна" },
    Dtc { code: "LCM/LCM/0x11", module: "LCM", addr: 0xD0, variant: "LCM", dec: 17, hex: "0x11", table: "f5760a", de: "Reserve Block 1", ru: "Резервный блок 1" },
    Dtc { code: "LCM/LCM/0x14", module: "LCM", addr: 0xD0, variant: "LCM", dec: 20, hex: "0x14", table: "f5760a", de: "Bremslichtschalter, Leitung offen", ru: "Выключатель стоп-сигналов: обрыв провода" },
    Dtc { code: "LCM/LCM/0x15", module: "LCM", addr: 0xD0, variant: "LCM", dec: 21, hex: "0x15", table: "f5760a", de: "Bremslichtschalter, Kurzschluss gegen Masse", ru: "Выключатель стоп-сигналов: короткое замыкание на массу" },
    Dtc { code: "LCM/LCM/0x16", module: "LCM", addr: 0xD0, variant: "LCM", dec: 22, hex: "0x16", table: "f5760a", de: "LWR-Potentiometer offen", ru: "LWR: обрыв потенциометра" },
    Dtc { code: "LCM/LCM/0x17", module: "LCM", addr: 0xD0, variant: "LCM", dec: 23, hex: "0x17", table: "f5760a", de: "Dimmer-Potentiometer offen", ru: "Потенциометр регулировки яркости: обрыв" },
    Dtc { code: "LCM/LCM/0x18", module: "LCM", addr: 0xD0, variant: "LCM", dec: 24, hex: "0x18", table: "f5760a", de: "Verbindung zum AHM ist gestoert", ru: "Связь с модулем прицепа (AHM): сбой" },
    Dtc { code: "LCM/LCM/0x19", module: "LCM", addr: 0xD0, variant: "LCM", dec: 25, hex: "0x19", table: "f5760a", de: "BLK-Schalter / Leitung, Kurzschluss gegen Masse", ru: "Выключатель или провод BLK: короткое замыкание на массу" },
    Dtc { code: "LCM/LCM/0x1A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 26, hex: "0x1A", table: "f5760a", de: "FL-/LH-Schalter, Kurzschluss gegen Masse", ru: "Выключатель FL/LH: короткое замыкание на массу" },
    Dtc { code: "LCM/LCM/0x1B", module: "LCM", addr: 0xD0, variant: "LCM", dec: 27, hex: "0x1B", table: "f5760a", de: "Reserve Block 2", ru: "Резервный блок 2" },
    Dtc { code: "LCM/LCM/0x1C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 28, hex: "0x1C", table: "f5760a", de: "Reserve Block 2", ru: "Резервный блок 2" },
    Dtc { code: "LCM/LCM/0x1D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 29, hex: "0x1D", table: "f5760a", de: "Reserve Block 2", ru: "Резервный блок 2" },
    Dtc { code: "LCM/LCM/0x1E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 30, hex: "0x1E", table: "f5760a", de: "Fehler am Treiberbaustein LWR", ru: "Неисправность драйвера LWR" },
    Dtc { code: "LCM/LCM/0x1F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 31, hex: "0x1F", table: "f5760a", de: "Ansteuerung Q21/Q22 LWR", ru: "Управление Q21/Q22 регулировки угла наклона фар" },
    Dtc { code: "LCM/LCM/0x20", module: "LCM", addr: 0xD0, variant: "LCM", dec: 32, hex: "0x20", table: "f5760a", de: "Ansteuerung Q11/Q12 LWR", ru: "Управление Q11/Q12 регулировки угла наклона фар" },
    Dtc { code: "LCM/LCM/0x21", module: "LCM", addr: 0xD0, variant: "LCM", dec: 33, hex: "0x21", table: "f5760a", de: "Reserve Block 3", ru: "Резервный блок 3" },
    Dtc { code: "LCM/LCM/0x28", module: "LCM", addr: 0xD0, variant: "LCM", dec: 40, hex: "0x28", table: "f5760a", de: "thermischer Oelsensor defekt", ru: "Термический датчик масла неисправен" },
    Dtc { code: "LCM/LCM/0x29", module: "LCM", addr: 0xD0, variant: "LCM", dec: 41, hex: "0x29", table: "f5760a", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LCM/0x2A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 42, hex: "0x2A", table: "f5760a", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LCM/0x32", module: "LCM", addr: 0xD0, variant: "LCM", dec: 50, hex: "0x32", table: "f5760a", de: "eine Klemme 30 fehlt", ru: "Отсутствует одна из клемм 30" },
    Dtc { code: "LCM/LCM/0x33", module: "LCM", addr: 0xD0, variant: "LCM", dec: 51, hex: "0x33", table: "f5760a", de: "Klemme R fehlt", ru: "Клемма R: отсутствует" },
    Dtc { code: "LCM/LCM/0x34", module: "LCM", addr: 0xD0, variant: "LCM", dec: 52, hex: "0x34", table: "f5760a", de: "Klemme 15 fehlt", ru: "Клемма 15: отсутствует" },
    Dtc { code: "LCM/LCM/0x35", module: "LCM", addr: 0xD0, variant: "LCM", dec: 53, hex: "0x35", table: "f5760a", de: "Reserve Block 5", ru: "Резервный блок 5" },
    Dtc { code: "LCM/LCM/0x36", module: "LCM", addr: 0xD0, variant: "LCM", dec: 54, hex: "0x36", table: "f5760a", de: "Reserve Block 5", ru: "Резервный блок 5" },
    Dtc { code: "LCM/LCM/0x3C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 60, hex: "0x3C", table: "f5760a", de: "Fehler Kommunikation mit Regen/Licht - Sensor", ru: "Сбой связи с датчиком дождя и света" },
    Dtc { code: "LCM/LCM/0x3D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 61, hex: "0x3D", table: "f5760a", de: "Energiesparmode aktiv", ru: "Режим энергосбережения активен" },
    Dtc { code: "LCM/LCM/0x3E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 62, hex: "0x3E", table: "f5760a", de: "Fehler ALC Steuergerät", ru: "Неисправность блока управления ALC" },
    Dtc { code: "LCM/LCM/0x3F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 63, hex: "0x3F", table: "f5760a", de: "Reserve Block 6", ru: "Резервный блок 6" },
    Dtc { code: "LCM/LCM/0x40", module: "LCM", addr: 0xD0, variant: "LCM", dec: 64, hex: "0x40", table: "f5760a", de: "Reserve Block 6", ru: "Резервный блок 6" },
    Dtc { code: "LCM/LCM/0x46", module: "LCM", addr: 0xD0, variant: "LCM", dec: 70, hex: "0x46", table: "f5760a", de: "sporadischer Fehler beim Ansteuern des LWR-Treibers", ru: "Плавающая неисправность при управлении драйвером LWR" },
    Dtc { code: "LCM/LCM/0x47", module: "LCM", addr: 0xD0, variant: "LCM", dec: 71, hex: "0x47", table: "f5760a", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LCM/0x48", module: "LCM", addr: 0xD0, variant: "LCM", dec: 72, hex: "0x48", table: "f5760a", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LCM/0x49", module: "LCM", addr: 0xD0, variant: "LCM", dec: 73, hex: "0x49", table: "f5760a", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LCM/0x50", module: "LCM", addr: 0xD0, variant: "LCM", dec: 80, hex: "0x50", table: "f5760a", de: "EEPROM CCM", ru: "EEPROM CCM" },
    Dtc { code: "LCM/LCM/0x51", module: "LCM", addr: 0xD0, variant: "LCM", dec: 81, hex: "0x51", table: "f5760a", de: "Panzertuer offen", ru: "Бронированная дверь открыта" },
    Dtc { code: "LCM/LCM/0x52", module: "LCM", addr: 0xD0, variant: "LCM", dec: 82, hex: "0x52", table: "f5760a", de: "Bremsfluessigkeit pruefen", ru: "Тормозная жидкость: проверить" },
    Dtc { code: "LCM/LCM/0x53", module: "LCM", addr: 0xD0, variant: "LCM", dec: 83, hex: "0x53", table: "f5760a", de: "Oeldruck Motor", ru: "Давление масла двигателя" },
    Dtc { code: "LCM/LCM/0x54", module: "LCM", addr: 0xD0, variant: "LCM", dec: 84, hex: "0x54", table: "f5760a", de: "Kuehlwassertemperatur", ru: "Температура охлаждающей жидкости" },
    Dtc { code: "LCM/LCM/0x55", module: "LCM", addr: 0xD0, variant: "LCM", dec: 85, hex: "0x55", table: "f5760a", de: "Katalysator zu heiss", ru: "Катализатор перегрет" },
    Dtc { code: "LCM/LCM/0x56", module: "LCM", addr: 0xD0, variant: "LCM", dec: 86, hex: "0x56", table: "f5760a", de: "Einspritzanlage", ru: "Система впрыска" },
    Dtc { code: "LCM/LCM/0x57", module: "LCM", addr: 0xD0, variant: "LCM", dec: 87, hex: "0x57", table: "f5760a", de: "Niveauregulierung", ru: "Регулировка уровня кузова" },
    Dtc { code: "LCM/LCM/0x58", module: "LCM", addr: 0xD0, variant: "LCM", dec: 88, hex: "0x58", table: "f5760a", de: "Motornotprogramm", ru: "Двигатель: аварийный режим" },
    Dtc { code: "LCM/LCM/0x59", module: "LCM", addr: 0xD0, variant: "LCM", dec: 89, hex: "0x59", table: "f5760a", de: "Getriebenotprogramm", ru: "Коробка передач: аварийный режим" },
    Dtc { code: "LCM/LCM/0x5A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 90, hex: "0x5A", table: "f5760a", de: "Bremsbelaege", ru: "Тормозные колодки" },
    Dtc { code: "LCM/LCM/0x5B", module: "LCM", addr: 0xD0, variant: "LCM", dec: 91, hex: "0x5B", table: "f5760a", de: "Waschwasserstand", ru: "Уровень омывающей жидкости" },
    Dtc { code: "LCM/LCM/0x5C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 92, hex: "0x5C", table: "f5760a", de: "Luftanlage pruefen", ru: "Система подачи воздуха: проверить" },
    Dtc { code: "LCM/LCM/0x5D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 93, hex: "0x5D", table: "f5760a", de: "Feuerloeschanlage pruefen", ru: "Система пожаротушения: проверить" },
    Dtc { code: "LCM/LCM/0x5E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 94, hex: "0x5E", table: "f5760a", de: "Funkschluessel-Batterie", ru: "Батарея радиоключа" },
    Dtc { code: "LCM/LCM/0x5F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 95, hex: "0x5F", table: "f5760a", de: "Kuehlwasser pruefen", ru: "Охлаждающая жидкость: проверить" },
    Dtc { code: "LCM/LCM/0x60", module: "LCM", addr: 0xD0, variant: "LCM", dec: 96, hex: "0x60", table: "f5760a", de: "Oelstand Motor, TOG", ru: "Уровень масла двигателя (TOG)" },
    Dtc { code: "LCM/LCM/0x61", module: "LCM", addr: 0xD0, variant: "LCM", dec: 97, hex: "0x61", table: "f5760a", de: "Reifen defekt", ru: "Шина неисправна" },
    Dtc { code: "LCM/LCM/0x62", module: "LCM", addr: 0xD0, variant: "LCM", dec: 98, hex: "0x62", table: "f5760a", de: "SBE-MRS-Fehler", ru: "SBE/MRS: неисправность" },
    Dtc { code: "LCM/LCM/0x63", module: "LCM", addr: 0xD0, variant: "LCM", dec: 99, hex: "0x63", table: "f5760a", de: "Getriebe ueberhitzt", ru: "Коробка передач перегрета" },
    Dtc { code: "LCM/LCM/0x64", module: "LCM", addr: 0xD0, variant: "LCM", dec: 100, hex: "0x64", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x65", module: "LCM", addr: 0xD0, variant: "LCM", dec: 101, hex: "0x65", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x66", module: "LCM", addr: 0xD0, variant: "LCM", dec: 102, hex: "0x66", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x67", module: "LCM", addr: 0xD0, variant: "LCM", dec: 103, hex: "0x67", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x68", module: "LCM", addr: 0xD0, variant: "LCM", dec: 104, hex: "0x68", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x69", module: "LCM", addr: 0xD0, variant: "LCM", dec: 105, hex: "0x69", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x6A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 106, hex: "0x6A", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x6B", module: "LCM", addr: 0xD0, variant: "LCM", dec: 107, hex: "0x6B", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x6C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 108, hex: "0x6C", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x6D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 109, hex: "0x6D", table: "f5760a", de: "Reserve Block 9", ru: "Резервный блок 9" },
    Dtc { code: "LCM/LCM/0x6E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 110, hex: "0x6E", table: "f5760a", de: "Reserve Block A", ru: "Резервный блок A" },
    Dtc { code: "LCM/LCM/0x78", module: "LCM", addr: 0xD0, variant: "LCM", dec: 120, hex: "0x78", table: "f5760a", de: "Abblendlicht links defekt", ru: "Левый ближний свет: неисправен" },
    Dtc { code: "LCM/LCM/0x79", module: "LCM", addr: 0xD0, variant: "LCM", dec: 121, hex: "0x79", table: "f5760a", de: "Abblendlicht rechts defekt", ru: "Правый ближний свет: неисправен" },
    Dtc { code: "LCM/LCM/0x7A", module: "LCM", addr: 0xD0, variant: "LCM", dec: 122, hex: "0x7A", table: "f5760a", de: "Standlicht vorne links defekt", ru: "Передний левый габаритный огонь: неисправен" },
    Dtc { code: "LCM/LCM/0x7B", module: "LCM", addr: 0xD0, variant: "LCM", dec: 123, hex: "0x7B", table: "f5760a", de: "Standlicht vorne rechts defekt", ru: "Передний правый габаритный огонь: неисправен" },
    Dtc { code: "LCM/LCM/0x7C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 124, hex: "0x7C", table: "f5760a", de: "Blinker vorne links defekt", ru: "Передний левый указатель поворота: неисправен" },
    Dtc { code: "LCM/LCM/0x7D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 125, hex: "0x7D", table: "f5760a", de: "Blinker vorne rechts defekt", ru: "Передний правый указатель поворота: неисправен" },
    Dtc { code: "LCM/LCM/0x7E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 126, hex: "0x7E", table: "f5760a", de: "Nebelscheinwerfer rechts defekt", ru: "Правая противотуманная фара: неисправна" },
    Dtc { code: "LCM/LCM/0x7F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 127, hex: "0x7F", table: "f5760a", de: "Nebelscheinwerfer links defekt", ru: "Левая противотуманная фара: неисправна" },
    Dtc { code: "LCM/LCM/0x80", module: "LCM", addr: 0xD0, variant: "LCM", dec: 128, hex: "0x80", table: "f5760a", de: "Fernlicht links defekt", ru: "Левый дальний свет: неисправен" },
    Dtc { code: "LCM/LCM/0x81", module: "LCM", addr: 0xD0, variant: "LCM", dec: 129, hex: "0x81", table: "f5760a", de: "Fernlicht rechts defekt", ru: "Правый дальний свет: неисправен" },
    Dtc { code: "LCM/LCM/0x8C", module: "LCM", addr: 0xD0, variant: "LCM", dec: 140, hex: "0x8C", table: "f5760a", de: "Ruecklicht links defekt", ru: "Левый задний фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x8D", module: "LCM", addr: 0xD0, variant: "LCM", dec: 141, hex: "0x8D", table: "f5760a", de: "Ruecklicht rechts defekt", ru: "Правый задний фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x8E", module: "LCM", addr: 0xD0, variant: "LCM", dec: 142, hex: "0x8E", table: "f5760a", de: "Ruecklicht innen links defekt", ru: "Левый внутренний задний фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x8F", module: "LCM", addr: 0xD0, variant: "LCM", dec: 143, hex: "0x8F", table: "f5760a", de: "Ruecklicht innen rechts defekt", ru: "Правый внутренний задний фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x90", module: "LCM", addr: 0xD0, variant: "LCM", dec: 144, hex: "0x90", table: "f5760a", de: "Blinker hinten links defekt", ru: "Задний левый указатель поворота: неисправен" },
    Dtc { code: "LCM/LCM/0x91", module: "LCM", addr: 0xD0, variant: "LCM", dec: 145, hex: "0x91", table: "f5760a", de: "Blinker hinten rechts defekt", ru: "Задний правый указатель поворота: неисправен" },
    Dtc { code: "LCM/LCM/0x92", module: "LCM", addr: 0xD0, variant: "LCM", dec: 146, hex: "0x92", table: "f5760a", de: "Bremslicht links defekt", ru: "Левый стоп-сигнал: неисправен" },
    Dtc { code: "LCM/LCM/0x93", module: "LCM", addr: 0xD0, variant: "LCM", dec: 147, hex: "0x93", table: "f5760a", de: "Bremslicht rechts defekt", ru: "Правый стоп-сигнал: неисправен" },
    Dtc { code: "LCM/LCM/0x94", module: "LCM", addr: 0xD0, variant: "LCM", dec: 148, hex: "0x94", table: "f5760a", de: "Nebelschlusslicht links defekt", ru: "Левый задний противотуманный фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x95", module: "LCM", addr: 0xD0, variant: "LCM", dec: 149, hex: "0x95", table: "f5760a", de: "Nebelschlusslicht rechts defekt", ru: "Правый задний противотуманный фонарь: неисправен" },
    Dtc { code: "LCM/LCM/0x96", module: "LCM", addr: 0xD0, variant: "LCM", dec: 150, hex: "0x96", table: "f5760a", de: "Rueckfahrscheinwerfer links defekt", ru: "Левый фонарь заднего хода: неисправен" },
    Dtc { code: "LCM/LCM/0x97", module: "LCM", addr: 0xD0, variant: "LCM", dec: 151, hex: "0x97", table: "f5760a", de: "Rueckfahrscheinwerfer rechts defekt", ru: "Правый фонарь заднего хода: неисправен" },
    Dtc { code: "LCM/LCM/0x98", module: "LCM", addr: 0xD0, variant: "LCM", dec: 152, hex: "0x98", table: "f5760a", de: "Bremslicht mitte defekt", ru: "Центральный стоп-сигнал: неисправен" },
    Dtc { code: "LCM/LCM/0x99", module: "LCM", addr: 0xD0, variant: "LCM", dec: 153, hex: "0x99", table: "f5760a", de: "Kennzeichenlicht defekt", ru: "Подсветка номерного знака: неисправна" },
    Dtc { code: "LCM/LCM/0xFF", module: "LCM", addr: 0xD0, variant: "LCM", dec: 255, hex: "0xFF", table: "f5760a", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // LCM / LSZ — Fehlerort LSZ (варианты LSZ / LSZ 2), массив `f5761b`
    Dtc { code: "LCM/LSZ/0x0A", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 10, hex: "0x0A", table: "f5761b", de: "RAM-Fehler des Mikro-Prozessors", ru: "Неисправность ОЗУ микропроцессора" },
    Dtc { code: "LCM/LSZ/0x0B", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 11, hex: "0x0B", table: "f5761b", de: "ROM-Fehler des Mikro-Prozessors", ru: "Неисправность ПЗУ микропроцессора" },
    Dtc { code: "LCM/LSZ/0x0C", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 12, hex: "0x0C", table: "f5761b", de: "EEPROM-Fehler des Mikro-Prozessors", ru: "Неисправность EEPROM микропроцессора" },
    Dtc { code: "LCM/LSZ/0x0D", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 13, hex: "0x0D", table: "f5761b", de: "Diagnose-Leitung U12/2 defekt", ru: "Диагностическая линия U12/2: неисправна" },
    Dtc { code: "LCM/LSZ/0x0E", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 14, hex: "0x0E", table: "f5761b", de: "Diagnose-Leitung U12/1 defekt", ru: "Диагностическая линия U12/1: неисправна" },
    Dtc { code: "LCM/LSZ/0x0F", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 15, hex: "0x0F", table: "f5761b", de: "Diagnose-Leitung U11/2 defekt", ru: "Диагностическая линия U11/2: неисправна" },
    Dtc { code: "LCM/LSZ/0x10", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 16, hex: "0x10", table: "f5761b", de: "Kl. 30 A fehlerhaft", ru: "Клемма 30 A: неисправна" },
    Dtc { code: "LCM/LSZ/0x11", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 17, hex: "0x11", table: "f5761b", de: "Kl. 30 B fehlerhaft", ru: "Клемма 30 B: неисправна" },
    Dtc { code: "LCM/LSZ/0x12", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 18, hex: "0x12", table: "f5761b", de: "Diagnose-Leitung U11/1 defekt", ru: "Диагностическая линия U11/1: неисправна" },
    Dtc { code: "LCM/LSZ/0x13", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 19, hex: "0x13", table: "f5761b", de: "Diagnose-Leitung U10 defekt", ru: "Диагностическая линия U10: неисправна" },
    Dtc { code: "LCM/LSZ/0x14", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 20, hex: "0x14", table: "f5761b", de: "Leitung Bremslichtschalter, Unterbrechung", ru: "Провод выключателя стоп-сигналов: обрыв" },
    Dtc { code: "LCM/LSZ/0x15", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 21, hex: "0x15", table: "f5761b", de: "Leitung Bremslichtschalter, Kurzschluss gegen Masse", ru: "Провод выключателя стоп-сигналов: короткое замыкание на массу" },
    Dtc { code: "LCM/LSZ/0x16", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 22, hex: "0x16", table: "f5761b", de: "Leitung / Schalter Blinker, Kurzschluss gegen Masse", ru: "Провод или выключатель указателей поворота: короткое замыкание на массу" },
    Dtc { code: "LCM/LSZ/0x17", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 23, hex: "0x17", table: "f5761b", de: "Leitung / Schalter Fernlicht/Lichthupe, Kurzschluss gegen Masse", ru: "Провод или выключатель дальнего света и светового сигнала: короткое замыкание на массу" },
    Dtc { code: "LCM/LSZ/0x18", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 24, hex: "0x18", table: "f5761b", de: "Verbindung zum AHM ist gestoert", ru: "Связь с модулем прицепа (AHM): сбой" },
    Dtc { code: "LCM/LSZ/0x19", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 25, hex: "0x19", table: "f5761b", de: "Abblendlichtschalter- Eingaenge widerspruechlich", ru: "Входы выключателя ближнего света противоречивы" },
    Dtc { code: "LCM/LSZ/0x1A", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 26, hex: "0x1A", table: "f5761b", de: "Reserve Block 2", ru: "Резервный блок 2" },
    Dtc { code: "LCM/LSZ/0x1B", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 27, hex: "0x1B", table: "f5761b", de: "Reserve Block 2", ru: "Резервный блок 2" },
    Dtc { code: "LCM/LSZ/0x1E", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 30, hex: "0x1E", table: "f5761b", de: "Steuergeraetefehler im LWR-Teil", ru: "Неисправность блока управления в части LWR" },
    Dtc { code: "LCM/LSZ/0x1F", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 31, hex: "0x1F", table: "f5761b", de: "Spulen Schrittmotoren defekt", ru: "Обмотки шаговых двигателей неисправны" },
    Dtc { code: "LCM/LSZ/0x20", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 32, hex: "0x20", table: "f5761b", de: "Reserve Block 3", ru: "Резервный блок 3" },
    Dtc { code: "LCM/LSZ/0x21", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 33, hex: "0x21", table: "f5761b", de: "LWR, vorderer Beladungssensor Unterbrechung", ru: "LWR: передний датчик загрузки — обрыв" },
    Dtc { code: "LCM/LSZ/0x22", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 34, hex: "0x22", table: "f5761b", de: "LWR, vorderer Beladungssensor Kurzschluss nach Masse", ru: "LWR: передний датчик загрузки — короткое замыкание на массу" },
    Dtc { code: "LCM/LSZ/0x23", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 35, hex: "0x23", table: "f5761b", de: "LWR, hinterer Beladungssensor Unterbrechung", ru: "LWR: задний датчик загрузки — обрыв" },
    Dtc { code: "LCM/LSZ/0x24", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 36, hex: "0x24", table: "f5761b", de: "LWR, hinterer Beladungssensor Kurzschluss nach Masse", ru: "LWR: задний датчик загрузки — короткое замыкание на массу" },
    Dtc { code: "LCM/LSZ/0x25", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 37, hex: "0x25", table: "f5761b", de: "Reserve Block 3", ru: "Резервный блок 3" },
    Dtc { code: "LCM/LSZ/0x28", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 40, hex: "0x28", table: "f5761b", de: "Klemme R fehlt", ru: "Клемма R: отсутствует" },
    Dtc { code: "LCM/LSZ/0x29", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 41, hex: "0x29", table: "f5761b", de: "Klemme 15 fehlt", ru: "Клемма 15: отсутствует" },
    Dtc { code: "LCM/LSZ/0x2A", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 42, hex: "0x2A", table: "f5761b", de: "LWR-Poti defekt", ru: "LWR: потенциометр неисправен" },
    Dtc { code: "LCM/LSZ/0x2B", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 43, hex: "0x2B", table: "f5761b", de: "Dimmer-Poti defekt", ru: "Потенциометр регулировки яркости: неисправен" },
    Dtc { code: "LCM/LSZ/0x2C", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 44, hex: "0x2C", table: "f5761b", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LSZ/0x2D", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 45, hex: "0x2D", table: "f5761b", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LSZ/0x2E", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 46, hex: "0x2E", table: "f5761b", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LSZ/0x2F", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 47, hex: "0x2F", table: "f5761b", de: "Reserve Block 4", ru: "Резервный блок 4" },
    Dtc { code: "LCM/LSZ/0x32", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 50, hex: "0x32", table: "f5761b", de: "Bremslicht Mitte defekt", ru: "Центральный стоп-сигнал: неисправен" },
    Dtc { code: "LCM/LSZ/0x33", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 51, hex: "0x33", table: "f5761b", de: "Positionslicht rechts vorn defekt", ru: "Передний правый стояночный огонь: неисправен" },
    Dtc { code: "LCM/LSZ/0x34", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 52, hex: "0x34", table: "f5761b", de: "Bremslicht (E46/5 > 09/01: Schlusslicht) links defekt", ru: "Левый стоп-сигнал (E46/5 с 09/2001: задний габаритный огонь): неисправен" },
    Dtc { code: "LCM/LSZ/0x35", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 53, hex: "0x35", table: "f5761b", de: "Bremslicht (E46/5 > 09/01: Schlusslicht) rechts defekt", ru: "Правый стоп-сигнал (E46/5 с 09/2001: задний габаритный огонь): неисправен" },
    Dtc { code: "LCM/LSZ/0x36", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 54, hex: "0x36", table: "f5761b", de: "Blinker links vorn defekt", ru: "Передний левый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x37", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 55, hex: "0x37", table: "f5761b", de: "Blinker rechts vorn defekt", ru: "Передний правый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x38", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 56, hex: "0x38", table: "f5761b", de: "Positionslicht links vorn defekt", ru: "Передний левый стояночный огонь: неисправен" },
    Dtc { code: "LCM/LSZ/0x39", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 57, hex: "0x39", table: "f5761b", de: "Fernlicht  (E85 > 01/06: Positionslicht vorn) links defekt", ru: "Левый дальний свет (E85 с 01/2006: передний стояночный огонь): неисправен" },
    Dtc { code: "LCM/LSZ/0x3A", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 58, hex: "0x3A", table: "f5761b", de: "Fernlicht  (E85 > 01/06: Positionslicht vorn) rechts defekt", ru: "Правый дальний свет (E85 с 01/2006: передний стояночный огонь): неисправен" },
    Dtc { code: "LCM/LSZ/0x3B", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 59, hex: "0x3B", table: "f5761b", de: "Schlusslicht (E46/5 > 09/01: Bremslicht) links defekt", ru: "Левый задний габаритный огонь (E46/5 с 09/2001: стоп-сигнал): неисправен" },
    Dtc { code: "LCM/LSZ/0x3C", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 60, hex: "0x3C", table: "f5761b", de: "Kennzeichenlicht defekt", ru: "Подсветка номерного знака: неисправна" },
    Dtc { code: "LCM/LSZ/0x3D", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 61, hex: "0x3D", table: "f5761b", de: "Schlusslicht (E46/5 > 09/01: Bremslicht) rechts defekt", ru: "Правый задний габаритный огонь (E46/5 с 09/2001: стоп-сигнал): неисправен" },
    Dtc { code: "LCM/LSZ/0x3E", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 62, hex: "0x3E", table: "f5761b", de: "Nebelschlusslicht (E46/4 > 09/01: Schlusslicht 2 links,  E85US > 01/06: zweistufiges Bremslicht links) defekt", ru: "Левый задний противотуманный фонарь (E46/4 с 09/2001: задний габаритный огонь 2; E85 US с 01/2006: двухступенчатый стоп-сигнал): неисправен" },
    Dtc { code: "LCM/LSZ/0x3F", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 63, hex: "0x3F", table: "f5761b", de: "Blinker links hinten defekt", ru: "Задний левый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x40", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 64, hex: "0x40", table: "f5761b", de: "Blinker rechts hinten defekt", ru: "Задний правый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x41", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 65, hex: "0x41", table: "f5761b", de: "Abblendlicht rechts defekt", ru: "Правый ближний свет: неисправен" },
    Dtc { code: "LCM/LSZ/0x42", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 66, hex: "0x42", table: "f5761b", de: "Abblendlicht links defekt", ru: "Левый ближний свет: неисправен" },
    Dtc { code: "LCM/LSZ/0x43", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 67, hex: "0x43", table: "f5761b", de: "Zusatzblinker links defekt", ru: "Левый дополнительный указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x44", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 68, hex: "0x44", table: "f5761b", de: "Zusatzblinker rechts defekt", ru: "Правый дополнительный указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x45", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 69, hex: "0x45", table: "f5761b", de: "Schlusslicht 2 (E85: Blinker vorn) rechts defekt", ru: "Правый задний габаритный огонь 2 (E85: передний указатель поворота): неисправен" },
    Dtc { code: "LCM/LSZ/0x46", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 70, hex: "0x46", table: "f5761b", de: "Schlusslicht 3 (E85: Blinker vorn) links defekt", ru: "Левый задний габаритный огонь 3 (E85: передний указатель поворота): неисправен" },
    Dtc { code: "LCM/LSZ/0x47", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 71, hex: "0x47", table: "f5761b", de: "Schlusslicht 3 (E85 > 01/06: zweistufiges Bremslicht) rechts defekt", ru: "Правый задний габаритный огонь 3 (E85 с 01/2006: двухступенчатый стоп-сигнал): неисправен" },
    Dtc { code: "LCM/LSZ/0x48", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 72, hex: "0x48", table: "f5761b", de: "ein Scheinwerfer nicht aktiviert wegen Blendgefahr durch Kurvenlicht", ru: "Одна из фар не включена из-за риска ослепления адаптивным светом" },
    Dtc { code: "LCM/LSZ/0x49", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 73, hex: "0x49", table: "f5761b", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LSZ/0x4A", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 74, hex: "0x4A", table: "f5761b", de: "Anhaenger, Blinker links defekt", ru: "Прицеп, левый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x4B", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 75, hex: "0x4B", table: "f5761b", de: "Anhaenger, Blinker rechts defekt", ru: "Прицеп, правый указатель поворота: неисправен" },
    Dtc { code: "LCM/LSZ/0x4C", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 76, hex: "0x4C", table: "f5761b", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LSZ/0x4D", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 77, hex: "0x4D", table: "f5761b", de: "Reserve Block 7", ru: "Резервный блок 7" },
    Dtc { code: "LCM/LSZ/0x50", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 80, hex: "0x50", table: "f5761b", de: "sporadischer Fehler bei Ansteuerung LWR-Treiber", ru: "Плавающая неисправность при управлении драйвером LWR" },
    Dtc { code: "LCM/LSZ/0x51", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 81, hex: "0x51", table: "f5761b", de: "FWT-Mode", ru: "Режим FWT" },
    Dtc { code: "LCM/LSZ/0xFF", module: "LCM", addr: 0xD0, variant: "LSZ", dec: 255, hex: "0xFF", table: "f5761b", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // LCM / LME38 — Fehlerort/сообщения варианта LME38, массив `f5762c`
    Dtc { code: "LCM/LME38/0x00", module: "LCM", addr: 0xD0, variant: "LME38", dec: 0, hex: "0x00", table: "f5762c", de: "Bremslichtschalter defekt", ru: "Выключатель стоп-сигналов: неисправен" },
    Dtc { code: "LCM/LME38/0x01", module: "LCM", addr: 0xD0, variant: "LME38", dec: 1, hex: "0x01", table: "f5762c", de: "Leitung Dimmerpoti, Unterbrechung", ru: "Провод потенциометра яркости: обрыв" },
    Dtc { code: "LCM/LME38/0x02", module: "LCM", addr: 0xD0, variant: "LME38", dec: 2, hex: "0x02", table: "f5762c", de: "Klemme 15", ru: "Клемма 15" },
    Dtc { code: "LCM/LME38/0x03", module: "LCM", addr: 0xD0, variant: "LME38", dec: 3, hex: "0x03", table: "f5762c", de: "Klemme 30, A oder B fehlt", ru: "Клемма 30, A или B: отсутствует" },
    Dtc { code: "LCM/LME38/0x04", module: "LCM", addr: 0xD0, variant: "LME38", dec: 4, hex: "0x04", table: "f5762c", de: "Kommunikation Anhaengermodul unterbrochen", ru: "Связь с модулем прицепа: обрыв" },
    Dtc { code: "LCM/LME38/0x05", module: "LCM", addr: 0xD0, variant: "LME38", dec: 5, hex: "0x05", table: "f5762c", de: "LM-interner Datenbus defekt", ru: "Внутренняя шина данных модуля света: неисправна" },
    Dtc { code: "LCM/LME38/0x06", module: "LCM", addr: 0xD0, variant: "LME38", dec: 6, hex: "0x06", table: "f5762c", de: "LM-interne Schalterabfrageschaltung defekt", ru: "Внутренняя схема опроса выключателей модуля света: неисправна" },
    Dtc { code: "LCM/LME38/0x07", module: "LCM", addr: 0xD0, variant: "LME38", dec: 7, hex: "0x07", table: "f5762c", de: "LM-interne Versorgungsspannung fehlerhaft", ru: "Внутреннее напряжение питания модуля света: неисправно" },
    Dtc { code: "LCM/LME38/0xFF", module: "LCM", addr: 0xD0, variant: "LME38", dec: 255, hex: "0xFF", table: "f5762c", de: "unbekannte Fehlerart", ru: "Неизвестный тип неисправности" },
    // LCM / STATUS — Статус: бит 0x20 второго байта, массив `f5763d`
    Dtc { code: "LCM/STATUS/0x00", module: "LCM", addr: 0xD0, variant: "STATUS", dec: 0, hex: "0x00", table: "f5763d", de: "Fehler momentan nicht vorhanden", ru: "Неисправность в данный момент отсутствует" },
    Dtc { code: "LCM/STATUS/0x20", module: "LCM", addr: 0xD0, variant: "STATUS", dec: 32, hex: "0x20", table: "f5763d", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    // PDC / PDCE38 — Fehlerort, вариант PDCE38 (DiagIndex 0), массив `f5764a`
    Dtc { code: "PDC/PDCE38/0x01", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 1, hex: "0x01", table: "f5764a", de: "Wandler vorne Mitte rechts", ru: "Датчик парковки передний центральный правый" },
    Dtc { code: "PDC/PDCE38/0x02", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 2, hex: "0x02", table: "f5764a", de: "Wandler vorne Mitte links", ru: "Датчик парковки передний центральный левый" },
    Dtc { code: "PDC/PDCE38/0x04", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 4, hex: "0x04", table: "f5764a", de: "Wandler vorne rechts", ru: "Датчик парковки передний правый" },
    Dtc { code: "PDC/PDCE38/0x05", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 5, hex: "0x05", table: "f5764a", de: "Weggeber", ru: "Датчик перемещения" },
    Dtc { code: "PDC/PDCE38/0x06", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 6, hex: "0x06", table: "f5764a", de: "Wandler vorne links", ru: "Датчик парковки передний левый" },
    Dtc { code: "PDC/PDCE38/0x08", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 8, hex: "0x08", table: "f5764a", de: "Wandler hinten Mitte rechts", ru: "Датчик парковки задний центральный правый" },
    Dtc { code: "PDC/PDCE38/0x09", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 9, hex: "0x09", table: "f5764a", de: "Tongeber vorne", ru: "Зуммер передний" },
    Dtc { code: "PDC/PDCE38/0x0A", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 10, hex: "0x0A", table: "f5764a", de: "Wandler hinten Mitte links", ru: "Датчик парковки задний центральный левый" },
    Dtc { code: "PDC/PDCE38/0x0C", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 12, hex: "0x0C", table: "f5764a", de: "Wandler hinten rechts", ru: "Датчик парковки задний правый" },
    Dtc { code: "PDC/PDCE38/0x0D", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 13, hex: "0x0D", table: "f5764a", de: "Wandler hinten links", ru: "Датчик парковки задний левый" },
    Dtc { code: "PDC/PDCE38/0x13", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 19, hex: "0x13", table: "f5764a", de: "Taste", ru: "Кнопка" },
    Dtc { code: "PDC/PDCE38/0x15", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 21, hex: "0x15", table: "f5764a", de: "Tongeber hinten", ru: "Зуммер задний" },
    Dtc { code: "PDC/PDCE38/0x16", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 22, hex: "0x16", table: "f5764a", de: "Kontrollsignal", ru: "Контрольный сигнал" },
    Dtc { code: "PDC/PDCE38/0xFF", module: "PDC", addr: 0x60, variant: "PDCE38", dec: 255, hex: "0xFF", table: "f5764a", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // PDC / PDCACT — Fehlerort-индекс, вариант PDCACT (DiagIndex != 0), массив `f5765b`
    Dtc { code: "PDC/PDCACT/0x10", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 16, hex: "0x10", table: "f5765b", de: "Wandler hinten links", ru: "Датчик парковки задний левый" },
    Dtc { code: "PDC/PDCACT/0x11", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 17, hex: "0x11", table: "f5765b", de: "Wandler hinten rechts", ru: "Датчик парковки задний правый" },
    Dtc { code: "PDC/PDCACT/0x12", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 18, hex: "0x12", table: "f5765b", de: "Wandler hinten Mitte links", ru: "Датчик парковки задний центральный левый" },
    Dtc { code: "PDC/PDCACT/0x13", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 19, hex: "0x13", table: "f5765b", de: "Wandler hinten Mitte rechts", ru: "Датчик парковки задний центральный правый" },
    Dtc { code: "PDC/PDCACT/0x14", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 20, hex: "0x14", table: "f5765b", de: "Wandler vorne links", ru: "Датчик парковки передний левый" },
    Dtc { code: "PDC/PDCACT/0x15", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 21, hex: "0x15", table: "f5765b", de: "Wandler vorne rechts", ru: "Датчик парковки передний правый" },
    Dtc { code: "PDC/PDCACT/0x16", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 22, hex: "0x16", table: "f5765b", de: "Wandler vorne Mitte links", ru: "Датчик парковки передний центральный левый" },
    Dtc { code: "PDC/PDCACT/0x17", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 23, hex: "0x17", table: "f5765b", de: "Wandler vorne Mitte rechts", ru: "Датчик парковки передний центральный правый" },
    Dtc { code: "PDC/PDCACT/0x18", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 24, hex: "0x18", table: "f5765b", de: "Spannung Wandler allgemein", ru: "Напряжение питания датчиков парковки: общее" },
    Dtc { code: "PDC/PDCACT/0x20", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 32, hex: "0x20", table: "f5765b", de: "Tongeber hinten aus", ru: "Зуммер задний: выключен" },
    Dtc { code: "PDC/PDCACT/0x21", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 33, hex: "0x21", table: "f5765b", de: "Tongeber hinten ein", ru: "Зуммер задний: включён" },
    Dtc { code: "PDC/PDCACT/0x22", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 34, hex: "0x22", table: "f5765b", de: "Tongeber vorne aus", ru: "Зуммер передний: выключен" },
    Dtc { code: "PDC/PDCACT/0x23", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 35, hex: "0x23", table: "f5765b", de: "Tongeber vorne ein", ru: "Зуммер передний: включён" },
    Dtc { code: "PDC/PDCACT/0x24", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 36, hex: "0x24", table: "f5765b", de: "Funktionsanzeige aus", ru: "Индикатор работы: выключен" },
    Dtc { code: "PDC/PDCACT/0x25", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 37, hex: "0x25", table: "f5765b", de: "Funktionsanzeige ein", ru: "Индикатор работы: включён" },
    Dtc { code: "PDC/PDCACT/0x26", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 38, hex: "0x26", table: "f5765b", de: "Weggeber", ru: "Датчик перемещения" },
    Dtc { code: "PDC/PDCACT/0x27", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 39, hex: "0x27", table: "f5765b", de: "Taste", ru: "Кнопка" },
    Dtc { code: "PDC/PDCACT/0x28", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 40, hex: "0x28", table: "f5765b", de: "Mikrocomputer", ru: "Микроконтроллер" },
    Dtc { code: "PDC/PDCACT/0xFF", module: "PDC", addr: 0x60, variant: "PDCACT", dec: 255, hex: "0xFF", table: "f5765b", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // PDC / ART-PDCE38 — Fehlerart (вариант PDCE38), массив `f5766c`
    Dtc { code: "PDC/ART-PDCE38/0x00", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 0, hex: "0x00", table: "f5766c", de: "--", ru: "Нет данных" },
    Dtc { code: "PDC/ART-PDCE38/0x02", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 2, hex: "0x02", table: "f5766c", de: "Wandlerleitung: Kurzschluss gegen Masse", ru: "Линия датчика парковки: короткое замыкание на массу" },
    Dtc { code: "PDC/ART-PDCE38/0x03", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 3, hex: "0x03", table: "f5766c", de: "Leitungsunterbrechung", ru: "Обрыв цепи" },
    Dtc { code: "PDC/ART-PDCE38/0x04", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 4, hex: "0x04", table: "f5766c", de: "Ausschwingfehler (Wandler schwingt zu lange nach)", ru: "Ошибка затухания: датчик долго колеблется после возбуждения" },
    Dtc { code: "PDC/ART-PDCE38/0x05", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 5, hex: "0x05", table: "f5766c", de: "Schirm: Kurzschluss gegen Masse", ru: "Экран: короткое замыкание на массу" },
    Dtc { code: "PDC/ART-PDCE38/0x06", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 6, hex: "0x06", table: "f5766c", de: "Kurzschluss Schirm Wandlerleitung", ru: "Экран линии датчика парковки: короткое замыкание" },
    Dtc { code: "PDC/ART-PDCE38/0x07", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 7, hex: "0x07", table: "f5766c", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "PDC/ART-PDCE38/0x08", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 8, hex: "0x08", table: "f5766c", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "PDC/ART-PDCE38/0x10", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 16, hex: "0x10", table: "f5766c", de: "Kurzschluss gegen U-Batt", ru: "Короткое замыкание на плюс бортсети" },
    Dtc { code: "PDC/ART-PDCE38/0x20", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 32, hex: "0x20", table: "f5766c", de: "Kurzschluss gegen Masse", ru: "Короткое замыкание на массу" },
    Dtc { code: "PDC/ART-PDCE38/0x30", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 48, hex: "0x30", table: "f5766c", de: "Leitungsunterbrechung", ru: "Обрыв цепи" },
    Dtc { code: "PDC/ART-PDCE38/0x70", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 112, hex: "0x70", table: "f5766c", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "PDC/ART-PDCE38/0x80", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 128, hex: "0x80", table: "f5766c", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "PDC/ART-PDCE38/0xFF", module: "PDC", addr: 0x60, variant: "ART-PDCE38", dec: 255, hex: "0xFF", table: "f5766c", de: "--", ru: "Нет данных" },
    // PDC / ART-PDCACT — Fehlerart (вариант PDCACT), массив `f5767d`
    Dtc { code: "PDC/ART-PDCACT/0x00", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 0, hex: "0x00", table: "f5767d", de: "--", ru: "Нет данных" },
    Dtc { code: "PDC/ART-PDCACT/0x01", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 1, hex: "0x01", table: "f5767d", de: "Kurzschluss Datenleitung gegen U-Batt", ru: "Информационная линия: короткое замыкание на плюс бортсети" },
    Dtc { code: "PDC/ART-PDCACT/0x02", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 2, hex: "0x02", table: "f5767d", de: "Kurzschluss Versorgungs-/Datenleitung gegen Masse", ru: "Линия питания и данных: короткое замыкание на массу" },
    Dtc { code: "PDC/ART-PDCACT/0x03", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 3, hex: "0x03", table: "f5767d", de: "Leitungsunterbrechung", ru: "Обрыв цепи" },
    Dtc { code: "PDC/ART-PDCACT/0x04", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 4, hex: "0x04", table: "f5767d", de: "Ausschwingfehler", ru: "Ошибка затухания" },
    Dtc { code: "PDC/ART-PDCACT/0x05", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 5, hex: "0x05", table: "f5767d", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "PDC/ART-PDCACT/0x06", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 6, hex: "0x06", table: "f5767d", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "PDC/ART-PDCACT/0x07", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 7, hex: "0x07", table: "f5767d", de: "Kurzschluss gegen U-Batt", ru: "Короткое замыкание на плюс бортсети" },
    Dtc { code: "PDC/ART-PDCACT/0x08", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 8, hex: "0x08", table: "f5767d", de: "Kurzschluss gegen Masse", ru: "Короткое замыкание на массу" },
    Dtc { code: "PDC/ART-PDCACT/0x09", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 9, hex: "0x09", table: "f5767d", de: "Leitungsunterbrechung", ru: "Обрыв цепи" },
    Dtc { code: "PDC/ART-PDCACT/0x0A", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 10, hex: "0x0A", table: "f5767d", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "PDC/ART-PDCACT/0x0B", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 11, hex: "0x0B", table: "f5767d", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "PDC/ART-PDCACT/0x0C", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 12, hex: "0x0C", table: "f5767d", de: "Fehler im RAM", ru: "Неисправность ОЗУ" },
    Dtc { code: "PDC/ART-PDCACT/0x0D", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 13, hex: "0x0D", table: "f5767d", de: "Fehler Checksumme ROM", ru: "Неисправность контрольной суммы ПЗУ" },
    Dtc { code: "PDC/ART-PDCACT/0x0E", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 14, hex: "0x0E", table: "f5767d", de: "Fehler Checksumme EEPROM", ru: "Неисправность контрольной суммы EEPROM" },
    Dtc { code: "PDC/ART-PDCACT/0x0F", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 15, hex: "0x0F", table: "f5767d", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
    Dtc { code: "PDC/ART-PDCACT/0x10", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 16, hex: "0x10", table: "f5767d", de: "sporadischer Fehler", ru: "Плавающая неисправность" },
    Dtc { code: "PDC/ART-PDCACT/0xFF", module: "PDC", addr: 0x60, variant: "ART-PDCACT", dec: 255, hex: "0xFF", table: "f5767d", de: "--", ru: "Нет данных" },
    // DSP / BUS — Ошибки шины/связи DSP (DiagIndex 1), массив `f5739a`
    Dtc { code: "DSP/BUS/0x01", module: "DSP", addr: 0x6A, variant: "BUS", dec: 1, hex: "0x01", table: "f5739a", de: "I-BUS-Kollision", ru: "Коллизия на шине I-Bus" },
    Dtc { code: "DSP/BUS/0x02", module: "DSP", addr: 0x6A, variant: "BUS", dec: 2, hex: "0x02", table: "f5739a", de: "kein polling des DSP", ru: "Нет опроса DSP" },
    Dtc { code: "DSP/BUS/0x04", module: "DSP", addr: 0x6A, variant: "BUS", dec: 4, hex: "0x04", table: "f5739a", de: "kein I-BUS Echo am DSP", ru: "Нет эха I-Bus на DSP" },
    Dtc { code: "DSP/BUS/0x05", module: "DSP", addr: 0x6A, variant: "BUS", dec: 5, hex: "0x05", table: "f5739a", de: "unbekannten Diagnosebefehl erhalten", ru: "Получена неизвестная диагностическая команда" },
    Dtc { code: "DSP/BUS/0xFF", module: "DSP", addr: 0x6A, variant: "BUS", dec: 255, hex: "0xFF", table: "f5739a", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // DSP / TOP-DSP — Fehlerort, вариант TOP DSP (DiagIndex 3), массив `f5740b`
    Dtc { code: "DSP/TOP-DSP/0x01", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 1, hex: "0x01", table: "f5740b", de: "Fehler DSP_1", ru: "Неисправность DSP_1" },
    Dtc { code: "DSP/TOP-DSP/0x02", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 2, hex: "0x02", table: "f5740b", de: "Fehler DSP_2", ru: "Неисправность DSP_2" },
    Dtc { code: "DSP/TOP-DSP/0x03", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 3, hex: "0x03", table: "f5740b", de: "Fehler externes RAM", ru: "Неисправность внешнего ОЗУ" },
    Dtc { code: "DSP/TOP-DSP/0x04", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 4, hex: "0x04", table: "f5740b", de: "Checksummenfehler Controller-Flash", ru: "Ошибка контрольной суммы прошивки контроллера" },
    Dtc { code: "DSP/TOP-DSP/0x05", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 5, hex: "0x05", table: "f5740b", de: "Checksummenfehler im internen EEPROM", ru: "Ошибка контрольной суммы внутреннего EEPROM" },
    Dtc { code: "DSP/TOP-DSP/0x06", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 6, hex: "0x06", table: "f5740b", de: "Checksummenfehler im externen EEPROM (Lear)", ru: "Ошибка контрольной суммы внешнего EEPROM (Lear)" },
    Dtc { code: "DSP/TOP-DSP/0x07", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 7, hex: "0x07", table: "f5740b", de: "Checksummenfehler im externen EEPROM (BMW)", ru: "Ошибка контрольной суммы внешнего EEPROM (BMW)" },
    Dtc { code: "DSP/TOP-DSP/0x08", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 8, hex: "0x08", table: "f5740b", de: "Initialisierungsfehler AK-Receiver", ru: "Ошибка инициализации приёмника AK" },
    Dtc { code: "DSP/TOP-DSP/0x09", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 9, hex: "0x09", table: "f5740b", de: "Uebertemperatur InRoom1 - Subwooferabschaltung", ru: "Перегрев InRoom1: сабвуфер отключён" },
    Dtc { code: "DSP/TOP-DSP/0x10", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 16, hex: "0x10", table: "f5740b", de: "Uebertemperatur InRoom2 - Endstufenabschaltung", ru: "Перегрев InRoom2: выходной каскад отключён" },
    Dtc { code: "DSP/TOP-DSP/0x11", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 17, hex: "0x11", table: "f5740b", de: "Uebertemperatur Schaltnetzteil - Subwooferabschaltung", ru: "Перегрев импульсного блока питания: сабвуфер отключён" },
    Dtc { code: "DSP/TOP-DSP/0x12", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 18, hex: "0x12", table: "f5740b", de: "Unterspannung Klemme 30 bei Selbsttest erkannt", ru: "Понижение напряжения на клемме 30 при самодиагностике" },
    Dtc { code: "DSP/TOP-DSP/0x13", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 19, hex: "0x13", table: "f5740b", de: "Unterspannung Radio ein bei Selbsttest erkannt", ru: "Понижение напряжения при включении магнитолы во время самодиагностики" },
    Dtc { code: "DSP/TOP-DSP/0xFF", module: "DSP", addr: 0x6A, variant: "TOP-DSP", dec: 255, hex: "0xFF", table: "f5740b", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // DSP / DSP2-TOP-DSP2 — Fehlerort, варианты DSP2 R / TOP DSP2 (DiagIndex 4 и 6), массив `f5741c`
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x01", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 1, hex: "0x01", table: "f5741c", de: "Fehler DSP_1", ru: "Неисправность DSP_1" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x02", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 2, hex: "0x02", table: "f5741c", de: "Fehler DSP_2", ru: "Неисправность DSP_2" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x03", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 3, hex: "0x03", table: "f5741c", de: "Fehler externes RAM", ru: "Неисправность внешнего ОЗУ" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x04", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 4, hex: "0x04", table: "f5741c", de: "Checksummenfehler Controller-Flash", ru: "Ошибка контрольной суммы прошивки контроллера" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x05", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 5, hex: "0x05", table: "f5741c", de: "Checksummenfehler im internen EEPROM", ru: "Ошибка контрольной суммы внутреннего EEPROM" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x06", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 6, hex: "0x06", table: "f5741c", de: "Checksummenfehler im externen EEPROM (Lear)", ru: "Ошибка контрольной суммы внешнего EEPROM (Lear)" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x07", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 7, hex: "0x07", table: "f5741c", de: "Checksummenfehler im externen EEPROM (BMW)", ru: "Ошибка контрольной суммы внешнего EEPROM (BMW)" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x08", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 8, hex: "0x08", table: "f5741c", de: "Initialisierungsfehler AK-Receiver", ru: "Ошибка инициализации приёмника AK" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x09", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 9, hex: "0x09", table: "f5741c", de: "Uebertemperatur 1 - Subwooferabschaltung", ru: "Перегрев 1: сабвуфер отключён" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x10", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 16, hex: "0x10", table: "f5741c", de: "Uebertemperatur 2 - Notabschaltung", ru: "Перегрев 2: аварийное отключение" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x12", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 18, hex: "0x12", table: "f5741c", de: "Unterspannung Klemme 30 bei Selbsttest erkannt", ru: "Понижение напряжения на клемме 30 при самодиагностике" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0x13", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 19, hex: "0x13", table: "f5741c", de: "Unterspannung Radio ein bei Selbsttest erkannt", ru: "Понижение напряжения при включении магнитолы во время самодиагностики" },
    Dtc { code: "DSP/DSP2-TOP-DSP2/0xFF", module: "DSP", addr: 0x6A, variant: "DSP2-TOP-DSP2", dec: 255, hex: "0xFF", table: "f5741c", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // DSP / OTHER — Fehlerort, прочие варианты (DiagIndex 0,2,5,7+), массив `f5742d`
    Dtc { code: "DSP/OTHER/0x01", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 1, hex: "0x01", table: "f5742d", de: "Fehler DSP Funktion links", ru: "Неисправность функции DSP слева" },
    Dtc { code: "DSP/OTHER/0x02", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 2, hex: "0x02", table: "f5742d", de: "Fehler DSP Funktion rechts", ru: "Неисправность функции DSP справа" },
    Dtc { code: "DSP/OTHER/0x03", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 3, hex: "0x03", table: "f5742d", de: "Fehler externes RAM links", ru: "Неисправность внешнего ОЗУ слева" },
    Dtc { code: "DSP/OTHER/0x04", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 4, hex: "0x04", table: "f5742d", de: "Fehler externes RAM rechts", ru: "Неисправность внешнего ОЗУ справа" },
    Dtc { code: "DSP/OTHER/0x05", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 5, hex: "0x05", table: "f5742d", de: "DSP konnte nicht initialisiert werden", ru: "DSP не удалось инициализировать" },
    Dtc { code: "DSP/OTHER/0x06", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 6, hex: "0x06", table: "f5742d", de: "Unterspannung Klemme 30 bei Selbsttest erkannt", ru: "Понижение напряжения на клемме 30 при самодиагностике" },
    Dtc { code: "DSP/OTHER/0x07", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 7, hex: "0x07", table: "f5742d", de: "Unterspannung Radio ein bei Selbsttest erkannt", ru: "Понижение напряжения при включении магнитолы во время самодиагностики" },
    Dtc { code: "DSP/OTHER/0x08", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 8, hex: "0x08", table: "f5742d", de: "Uebertemperatur SW-Kanal abgeschaltet", ru: "Перегрев: канал сабвуфера отключён" },
    Dtc { code: "DSP/OTHER/0x09", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 9, hex: "0x09", table: "f5742d", de: "Checksummenfehler im internen EEPROM (UTL)", ru: "Ошибка контрольной суммы внутреннего EEPROM (UTL)" },
    Dtc { code: "DSP/OTHER/0x10", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 16, hex: "0x10", table: "f5742d", de: "Checksummenfehler im externen EEPROM (UTL)", ru: "Ошибка контрольной суммы внешнего EEPROM (UTL)" },
    Dtc { code: "DSP/OTHER/0x11", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 17, hex: "0x11", table: "f5742d", de: "Checksummenfehler im externen EEPROM (BMW)", ru: "Ошибка контрольной суммы внешнего EEPROM (BMW)" },
    Dtc { code: "DSP/OTHER/0xFF", module: "DSP", addr: 0x6A, variant: "OTHER", dec: 255, hex: "0xFF", table: "f5742d", de: "unbekannter Fehlerort", ru: "Неизвестное место неисправности" },
    // DSP / STATUS — Статус: бит 0x20 второго байта, массив `f5743e`
    Dtc { code: "DSP/STATUS/0x00", module: "DSP", addr: 0x6A, variant: "STATUS", dec: 0, hex: "0x00", table: "f5743e", de: "Fehler momentan nicht vorhanden", ru: "Неисправность в данный момент отсутствует" },
    Dtc { code: "DSP/STATUS/0x20", module: "DSP", addr: 0x6A, variant: "STATUS", dec: 32, hex: "0x20", table: "f5743e", de: "Fehler momentan vorhanden", ru: "Неисправность присутствует в данный момент" },
];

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
