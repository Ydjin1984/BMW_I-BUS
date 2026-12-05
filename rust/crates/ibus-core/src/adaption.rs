//! Адаптации, сбросы и сервисные операции I-Bus.
//!
//! Модуль собирает в одном месте всё, что в оригинальном приложении
//! I-BUS App 2.2.1.4 относится к «сбросу» и «адаптации», и ничего не
//! додумывает: каждая функция либо повторяет кадр, который приложение
//! реально отправляет, либо явно документирует, что кадра нет (адаптация
//! пробега — чисто локальная поправка).
//!
//! Источник фактов — декомпилированный код
//! `sources/app/com/e39/ak/e39ibus/app/`; ссылки вида `o1.java:2941` в
//! комментариях указывают на этот каталог. Подробный разбор со схемами и
//! таблицами — `docs/adaption-reset.md`.
//!
//! Формат кадра здесь не дублируется: используется [`Frame`],
//! длина и XOR считаются в `frame.rs`.
//!
//! # Две команды IKE
//!
//! * [`OBC_FUNCTION`] (`0x41`) — функции бортового компьютера:
//!   `data = [sub, op]`, где `op` — [`OBC_OP_REQUEST`] (`0x01`),
//!   [`OBC_OP_RESET`] (`0x10`), [`OBC_OP_ON`] (`0x04`), [`OBC_OP_OFF`] (`0x08`);
//! * [`OBC_SET`] (`0x40`) — установка значений (часы, дата, время таймеров,
//!   лимит): первый байт данных — та же подкоманда `sub`.
//!
//! Все кадры адресованы `0x3B` (GT) → `0x80` (IKE), кроме сервисных кадров
//! адаптера Resler (`0xAB` → `0xAA`).

use crate::addr::ids;
use crate::commands::ObcValue;
use crate::Frame;

// --- Байты протокола -------------------------------------------------------

/// Команда IKE «функции БК»: запрос, сброс, включение, выключение.
///
/// `o1.java:387-391`: `T5 = 65` (`0x41`), `X5 = 16` (`0x10`), `U5 = 1`,
/// `V5 = 4`, `W5 = 8`.
pub const OBC_FUNCTION: u8 = 0x41;

/// Команда IKE «установка значений» (часы, дата, таймеры, лимит).
///
/// `o1.java:72`: `z = 64` (`0x40`).
pub const OBC_SET: u8 = 0x40;

/// `data[1] = 0x01` — запрос текущего значения.
pub const OBC_OP_REQUEST: u8 = 0x01;

/// `data[1] = 0x10` — сброс значения (расход/средняя скорость).
pub const OBC_OP_RESET: u8 = 0x10;

/// `data[1] = 0x04` — включить таймер/лимит.
pub const OBC_OP_ON: u8 = 0x04;

/// `data[1] = 0x08` — выключить таймер/лимит.
pub const OBC_OP_OFF: u8 = 0x08;

/// Подкоманда «лимит скорости» (`0x09`). В [`ObcValue`] её нет, поэтому
/// операции с лимитом собраны здесь.
pub const OBC_SUB_LIMIT: u8 = 0x09;

/// Команда ответа IKE с данными автомобиля (VIN, сервисные интервалы).
///
/// `p1.java:200`: `iArr[2] == 128 && iArr[3] == 84`.
pub const CMD_IKE_INFO: u8 = 0x54;

/// Максимальное значение настройки «Mileage adaption» (`0..=255`).
///
/// `PrefsFragment.java:4302-4315` заполняет список значениями `0..255`.
pub const MILEAGE_ADAPTION_MAX: u8 = 255;

// --- Общая сборка ----------------------------------------------------------

/// Кадр `3B 05 80 41 <sub> <op>` — общий вид функции БК.
///
/// Контрольная сумма считается в [`Frame::encode`] так же, как в
/// `o1.l0()` (`o1.java:3330`).
pub fn obc(sub: u8, op: u8) -> Frame {
    Frame::new(ids::GT, ids::IKE, OBC_FUNCTION, [sub, op])
}

/// Кадр установки значения `3B 06/07 80 40 <sub> <data…>`.
fn obc_set(sub: u8, data: impl Into<Vec<u8>>) -> Frame {
    let mut payload = vec![sub];
    payload.extend(data.into());
    Frame::new(ids::GT, ids::IKE, OBC_SET, payload)
}

// --- Сбросы (ResetCons1 / ResetCons2 / ResetAVG) ---------------------------

/// Сброс расхода 1: `3B 05 80 41 04 10 EB`.
///
/// Тот же кадр строит `o1.f1()` (`o1.java:2964`); вызывается из
/// `j2\a.java:7248` (`o2()`, кнопка `button1` бортового компьютера),
/// подтверждение — строка `R.string.ResetCons1` (`j2\a.java:7251`).
pub fn reset_consumption1() -> Frame {
    ObcValue::Consumption1.reset()
}

/// Сброс расхода 2: `3B 05 80 41 05 10 EA`.
///
/// `o1.g1()` (`o1.java:2996`), вызов `j2\a.java:7318`, строка
/// `R.string.ResetCons2` (`j2\a.java:7321`).
pub fn reset_consumption2() -> Frame {
    ObcValue::Consumption2.reset()
}

/// Сброс средней скорости: `3B 05 80 41 0A 10 E5`.
///
/// `o1.e1()` (`o1.java:2941`), вызов `j2\a.java:7027`, строка
/// `R.string.ResetAVG` (`j2\a.java:7030`).
pub fn reset_avg_speed() -> Frame {
    ObcValue::AvgSpeed.reset()
}

// --- Запросы значений ------------------------------------------------------

/// Запрос значения: `3B 05 80 41 <sub> 01`.
///
/// Обёртка над [`ObcValue::request`], чтобы запрос и сброс строились в одном
/// месте; подкоманды — `03` температура, `04`/`05` расход, `06` запас хода,
/// `0A` средняя скорость, `0F`/`10` таймеры.
pub fn request(value: ObcValue) -> Frame {
    value.request()
}

// --- Таймеры и лимит -------------------------------------------------------

/// Включение/выключение таймера или лимита: `3B 05 80 41 <sub> 04|08`.
///
/// `0x04` — включить, `0x08` — выключить (`o1.java:387-391`: `V5 = 4`,
/// `W5 = 8`). Проверено по обработчикам чекбоксов `j2\b.java`:
/// `switch_Timer1` — `w1()`/`v1()` (`j2\b.java:256-260`),
/// `switch_Timer2` — `y1()`/`x1()` (`j2\b.java:283-287`),
/// `switchLimit` — `u1()`/`t1()` (`j2\b.java:318-322`).
pub fn switch(sub: u8, on: bool) -> Frame {
    obc(sub, if on { OBC_OP_ON } else { OBC_OP_OFF })
}

/// Лимит скорости включён: `3B 05 80 41 09 04 F2` (`o1.u1()`, `o1.java:4018`).
pub fn limit_on() -> Frame {
    obc(OBC_SUB_LIMIT, OBC_OP_ON)
}

/// Лимит скорости выключен: `3B 05 80 41 09 08 FE` (`o1.t1()`, `o1.java:3972`).
pub fn limit_off() -> Frame {
    obc(OBC_SUB_LIMIT, OBC_OP_OFF)
}

/// Значение лимита: `3B 06 80 40 09 00 <value>` (`o1.n1()`, `o1.java:3527`).
///
/// Вызывается из диалога лимита (`j2\b.java:516`).
pub fn set_limit_value(value: u8) -> Frame {
    obc_set(OBC_SUB_LIMIT, vec![0x00, value])
}

// --- Установка значений (команда 0x40) -------------------------------------

/// Установка времени в IKE: `3B 06 80 40 01 <hour> <minute>`.
///
/// `o1.o1()` (`o1.java:3545`); вызовы — `x1.java:79`, `j2\a.java:2149`
/// (синхронизация часов приложения с комбинацией приборов). Значения
/// ограничиваются допустимым диапазоном, чтобы кадр всегда был валидным.
pub fn set_clock(hour: u8, minute: u8) -> Frame {
    obc_set(0x01, vec![hour.min(23), minute.min(59)])
}

/// Установка даты в IKE: `3B 07 80 40 02 <day> <month> <year−2000>`.
///
/// `o1.m1()` (`o1.java:3444`): `calendar.get(5)` — день,
/// `calendar.get(2) + 1` — месяц, `calendar.get(1) − 2000` — год.
pub fn set_date(day: u8, month: u8, year: u16) -> Frame {
    // Как в Java: `calendar.get(1) - 2000` в int, затем байт (дополнение до
    // двух). Для 1999 это `0xFF`, как и в приложении.
    let year_byte = (year as i32 - 2000) as u8;
    obc_set(
        0x02,
        vec![day.clamp(1, 31), month.clamp(1, 12), year_byte],
    )
}

/// Время включения таймера 1: `3B 06 80 40 0F <hour> <minute>`.
///
/// `o1.p1(int,int)` (`o1.java:3730`), вызов `b3.java:316`.
pub fn set_timer1(hour: u8, minute: u8) -> Frame {
    obc_set(0x0F, vec![hour.min(23), minute.min(59)])
}

/// Время включения таймера 2: `3B 06 80 40 10 <hour> <minute>`.
///
/// `o1.q1(int,int)` (`o1.java:3771`), вызов `b3.java:328`.
pub fn set_timer2(hour: u8, minute: u8) -> Frame {
    obc_set(0x10, vec![hour.min(23), minute.min(59)])
}

// --- Mileage adaption ------------------------------------------------------

/// Поправка пробега: вычитается из «сырого» пробега IKE.
///
/// **Кадра I-Bus для этой настройки не существует.** `o1.j2` — обычное поле
/// (`o1.java:212: static int j2 = 0;`), которое
///
/// 1. читается из `SharedPreferences` при загрузке настроек
///    (`MainActivity.java:3617`, метод `r0()`, вызывается из `onCreate` —
///    `MainActivity.java:3038`);
/// 2. обновляется сразу при изменении настройки
///    (`PrefsFragment.java:206`: `o1.j2 = Integer.valueOf(obj.toString())`);
/// 3. применяется только при разборе телеграммы пробега:
///    `o1.java:1499: int i6 = iRound - j2;` в `o1.G0(int[])`
///    (`o1.java:1492`), где `iRound = iArr[6]*65536 + iArr[5]*256 + iArr[4]`.
///
/// То есть настройка «Adjust mileage up to 255 km/miles» — это локальная
/// поправка отображения, а не запись в комбинацию приборов.
pub fn apply_mileage_adaption(raw_km: u32, adaption: u8) -> u32 {
    raw_km.saturating_sub(adaption as u32)
}

/// Адаптация пробега по умолчанию (значение настройки, если её не трогали).
///
/// `MainActivity.java:3617`: `getString(..., "0")`.
pub const MILEAGE_ADAPTION_DEFAULT: u8 = 0;

// --- Сервисные интервалы ---------------------------------------------------

/// Запрос данных автомобиля: `C0 03 80 14 57`.
///
/// Поле `o1.p0` (`o1.java:114`). Ответ — команда [`CMD_IKE_INFO`] (`0x54`),
/// который разбирает `o1.I0(int[])` (`o1.java:1600`); проверки источника и
/// адресата — `p1.java:200` (`[0] == 0`, `[2] == 0x80`, `[3] == 0x54`).
pub fn request_vehicle_data() -> Frame {
    Frame::cmd(0xC0, ids::IKE, 0x14)
}

/// Значения, которые приложение берёт из ответа IKE `0x54`.
///
/// Назначение полей восстановлено по тому, как они показываются в
/// `VehicleInfoFragment` (`r1\g.java:663-702`): VIN — `o1.H0`,
/// дни до ТО — `o1.I0`, литры — `o1.J0`.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ServiceInfo {
    /// VIN: пять байт из `data[0..5]` (декодирование — `o1.V()`, `o1.java`).
    pub vin_bytes: [u8; 5],
    /// «Дни до обслуживания»: `data[11] * 256 + data[12]`
    /// (`o1.java:1604`: `(iArr[15] * 256) + iArr[16]`).
    pub days: u16,
    /// «Литры»: `data[8] * 10` (`o1.java:1603`: `iArr[12] * 10`).
    pub liters: u16,
}

impl ServiceInfo {
    /// Разобрать ответ IKE `0x54`. Возвращает `None`, если это не тот кадр
    /// или данных меньше, чем требует `o1.I0` (нужны индексы до `iArr[16]`,
    /// то есть `data[12]`).
    pub fn from_frame(frame: &Frame) -> Option<Self> {
        if frame.cmd != CMD_IKE_INFO || frame.dst != ids::IKE || frame.data.len() < 13 {
            return None;
        }
        let d = &frame.data;
        let mut vin_bytes = [0u8; 5];
        vin_bytes.copy_from_slice(&d[..5]);
        Some(ServiceInfo {
            vin_bytes,
            days: (d[11] as u16) * 256 + d[12] as u16,
            liters: (d[8] as u16) * 10,
        })
    }
}

// --- Сбросы модуля Resler (не I-Bus) ---------------------------------------

/// Сброс счётчиков адаптера V7: `AB 03 AA E1 E3`.
///
/// `t1\c.java:606-608` (`h()`), вызов — длинное нажатие на экране статуса
/// V7 (`t1\d.java:432-450`), подтверждение `R.string.StatusResetSuccess`
/// (`t1\d.java:447`). Это кадр модулю Resler (`0xAA`), а не в шину.
pub fn resler_reset_statistics() -> Frame {
    Frame::cmd(ids::APP, ids::RESLER, 0xE1)
}

/// Стирание EEPROM адаптера V7: `AB 03 AA EE EC`.
///
/// `t1\c.java:614-616` (`j()`), кнопка `R.string.ButtonDeleteEeprom`
/// (`t1\d.java:758-793`, `t1\d.java:941`), результат —
/// `DeleteEepromSuccess` / `DeleteEepromFailed`.
pub fn resler_erase_eeprom() -> Frame {
    Frame::cmd(ids::APP, ids::RESLER, 0xEE)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Байты взяты из констант приложения (`o1.java:387-391`) и сверены с
    /// тем, что строит `o1.l0()` (`o1.java:3330`).
    #[test]
    fn resets_match_app_frames() {
        assert_eq!(reset_consumption1().to_hex(), "3B 05 80 41 04 10 EB");
        assert_eq!(reset_consumption2().to_hex(), "3B 05 80 41 05 10 EA");
        assert_eq!(reset_avg_speed().to_hex(), "3B 05 80 41 0A 10 E5");
    }

    #[test]
    fn requests_match_app_frames() {
        assert_eq!(request(ObcValue::Consumption1).to_hex(), "3B 05 80 41 04 01 FA");
        assert_eq!(request(ObcValue::Consumption2).to_hex(), "3B 05 80 41 05 01 FB");
        assert_eq!(request(ObcValue::AvgSpeed).to_hex(), "3B 05 80 41 0A 01 F4");
        assert_eq!(request(ObcValue::Range).to_hex(), "3B 05 80 41 06 01 F8");
        assert_eq!(request(ObcValue::Temperature).to_hex(), "3B 05 80 41 03 01 FD");
        assert_eq!(request(ObcValue::Timer1).to_hex(), "3B 05 80 41 0F 01 F1");
        assert_eq!(request(ObcValue::Timer2).to_hex(), "3B 05 80 41 10 01 EE");
    }

    #[test]
    fn timers_and_limit_match_app_frames() {
        // o1.v1() / o1.w1(): таймер 1 выкл/вкл
        assert_eq!(switch(0x0F, true).to_hex(), "3B 05 80 41 0F 04 F4");
        assert_eq!(switch(0x0F, false).to_hex(), "3B 05 80 41 0F 08 F8");
        // o1.x1() / o1.y1(): таймер 2 выкл/вкл
        assert_eq!(switch(0x10, true).to_hex(), "3B 05 80 41 10 04 EB");
        assert_eq!(switch(0x10, false).to_hex(), "3B 05 80 41 10 08 E7");
        // o1.t1() / o1.u1(): лимит выкл/вкл
        assert_eq!(limit_on().to_hex(), "3B 05 80 41 09 04 F2");
        assert_eq!(limit_off().to_hex(), "3B 05 80 41 09 08 FE");
    }

    #[test]
    fn value_setters_match_app_frames() {
        // o1.o1() при 13:45
        assert_eq!(set_clock(13, 45).to_hex(), "3B 06 80 40 01 0D 2D DC");
        // o1.m1() при 05.12.2026
        assert_eq!(set_date(5, 12, 2026).to_hex(), "3B 07 80 40 02 05 0C 1A ED");
        // o1.n1(100)
        assert_eq!(set_limit_value(100).to_hex(), "3B 06 80 40 09 00 64 90");
        // o1.p1(7,30) / o1.q1(18,5)
        assert_eq!(set_timer1(7, 30).to_hex(), "3B 06 80 40 0F 07 1E EB");
        assert_eq!(set_timer2(18, 5).to_hex(), "3B 06 80 40 10 12 05 FA");
    }

    #[test]
    fn setters_clamp_out_of_range_values() {
        // Приложение берёт значения из Calendar/NumberPicker, поэтому диапазон
        // гарантирован; у нас его гарантирует зажим.
        assert_eq!(set_clock(255, 255).data, vec![0x01, 23, 59]);
        assert_eq!(set_timer1(255, 255).data, vec![0x0F, 23, 59]);
        assert_eq!(set_date(0, 0, 1999).data, vec![0x02, 1, 1, 0xFF]);
        // Год >= 2000 укладывается в один байт.
        assert_eq!(set_date(1, 1, 2000).data, vec![0x02, 1, 1, 0x00]);
        assert_eq!(set_date(1, 1, 2026).data, vec![0x02, 1, 1, 26]);
    }

    #[test]
    fn mileage_adaption_is_local_only() {
        // o1.java:1499 — вычитание из «сырого» пробега.
        assert_eq!(apply_mileage_adaption(123_456, 40), 123_416);
        assert_eq!(apply_mileage_adaption(100, MILEAGE_ADAPTION_DEFAULT), 100);
        // Значение больше пробега не уводит счётчик «в минус».
        assert_eq!(apply_mileage_adaption(10, 255), 0);
        assert_eq!(MILEAGE_ADAPTION_MAX, 255);
    }

    #[test]
    fn service_request_matches_app_frame() {
        // o1.p0 = {192, 3, 128, 20, 87}
        assert_eq!(request_vehicle_data().to_hex(), "C0 03 80 14 57");
    }

    #[test]
    fn service_info_parses_ike_0x54() {
        // Синтетический ответ: 00 0F 80 54 + VIN(5) + … , нужны data[8],
        // data[11], data[12].
        let mut data = vec![0x57, 0x42, 0x41, 0x31, 0x32]; // "WBA12"
        data.extend_from_slice(&[0x00, 0x00, 0x00]); // data[5..8]
        data.push(12); // data[8]  -> 120 л
        data.extend_from_slice(&[0x00, 0x00]); // data[9..11]
        data.push(0x01); // data[11]
        data.push(0x2C); // data[12] -> 300 дней
        let frame = Frame::new(0x00, ids::IKE, CMD_IKE_INFO, data);
        let info = ServiceInfo::from_frame(&frame).expect("ответ 0x54 должен разбираться");
        assert_eq!(info.vin_bytes, [0x57, 0x42, 0x41, 0x31, 0x32]);
        assert_eq!(info.days, 0x012C);
        assert_eq!(info.liters, 120);
    }

    #[test]
    fn service_info_rejects_other_frames() {
        let f = Frame::new(0x00, ids::IKE, 0x18, vec![0u8; 20]);
        assert!(ServiceInfo::from_frame(&f).is_none());
        let short = Frame::new(0x00, ids::IKE, CMD_IKE_INFO, vec![0u8; 12]);
        assert!(ServiceInfo::from_frame(&short).is_none());
    }

    #[test]
    fn resler_frames_match_app_frames() {
        // t1\c.java:606-608 и t1\c.java:614-616
        assert_eq!(resler_reset_statistics().to_hex(), "AB 03 AA E1 E3");
        assert_eq!(resler_erase_eeprom().to_hex(), "AB 03 AA EE EC");
    }

    #[test]
    fn frames_carry_correct_length_byte() {
        // len = всего − 2 (frame.rs), проверка на кадрах разной длины.
        assert_eq!(reset_consumption1().wire_len(), 7);
        assert_eq!(set_clock(1, 2).wire_len(), 8);
        assert_eq!(set_date(1, 2, 2024).wire_len(), 9);
        assert_eq!(resler_reset_statistics().wire_len(), 5);
    }
}
