//! Готовые команды шины I-Bus.
//!
//! Каждая функция повторяет кадр, который отправляет оригинальное приложение
//! (I-BUS App 2.2.1.4). В комментариях — назначение и место в декомпилированном
//! коде, чтобы можно было сверить с документацией `docs/ibus-outgoing.md`.

use crate::addr::ids;
use crate::Frame;

// --- Опрос данных комбинации приборов -------------------------------------

/// `BF 03 80 16` — периодический запрос к IKE (0x80) от «компьютера» 0xBF.
/// Ответ: команда `0x18` — скорость (`данные[0] * 2` км/ч) и обороты
/// (`данные[1] * 100`). Источник: `o1.Z0()`, `j2/a.java:1896`.
pub fn req_speed_rpm() -> Frame {
    Frame::cmd(0xBF, ids::IKE, 0x16)
}

/// `BF 03 80 1D` — запрос температуры охлаждающей жидкости.
/// Ответ: команда `0x19`, `данные[0]` — знаковый байт °C. Источник: `o1.Y0()`,
/// лог «Coolant req» в `j2/a.java:1943`.
pub fn req_coolant() -> Frame {
    Frame::cmd(0xBF, ids::IKE, 0x1D)
}

/// `68 03 80 10` — «пинг» комбинации приборов от RADIO, используется как
/// проверка связи. Источник: поле `o1.N0`.
pub fn ping_ike() -> Frame {
    Frame::cmd(ids::RADIO, ids::IKE, 0x10)
}

/// `C0 03 80 14` — запрос данных автомобиля (VIN, сервис) от адреса 0xC0.
pub fn req_vehicle_data() -> Frame {
    Frame::cmd(0xC0, ids::IKE, 0x14)
}

// --- Бортовой компьютер (IKE, команда 0x41) --------------------------------

/// Подкоманды бортового компьютера для кадра `3B 05 80 41 <sub> 01`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[repr(u8)]
pub enum ObcValue {
    Temperature = 0x03,
    Consumption1 = 0x04,
    Consumption2 = 0x05,
    Range = 0x06,
    AvgSpeed = 0x0A,
    Timer1 = 0x0F,
    Timer2 = 0x10,
}

impl ObcValue {
    /// Запрос значения: `3B 05 80 41 <sub> 01`.
    pub fn request(self) -> Frame {
        Frame::new(ids::GT, ids::IKE, 0x41, [self as u8, 0x01])
    }

    /// Сброс значения (для расхода/средней скорости): `3B 05 80 41 <sub> 10`.
    pub fn reset(self) -> Frame {
        Frame::new(ids::GT, ids::IKE, 0x41, [self as u8, 0x10])
    }

    /// Включение таймера/лимита: `3B 05 80 41 <sub> 04`.
    pub fn enable(self) -> Frame {
        Frame::new(ids::GT, ids::IKE, 0x41, [self as u8, 0x04])
    }

    /// Выключение таймера/лимита: `3B 05 80 41 <sub> 08`.
    pub fn disable(self) -> Frame {
        Frame::new(ids::GT, ids::IKE, 0x41, [self as u8, 0x08])
    }
}

/// Включить «Memo» (запоминание показаний БК): `3B 05 80 41 0C 07`.
pub fn obc_memo_on() -> Frame {
    Frame::new(ids::GT, ids::IKE, 0x41, [0x0C, 0x07])
}

/// Выключить «Memo»: `3B 05 80 41 0C 08`.
pub fn obc_memo_off() -> Frame {
    Frame::new(ids::GT, ids::IKE, 0x41, [0x0C, 0x08])
}

// --- Дисплей ---------------------------------------------------------------

/// Вывод 20-символьной строки на дисплей IKE: `68 1A 80 23 62 30 07 <20 байт>`.
/// Текст дополняется пробелами до 20 символов.
pub fn display_text(text: &str) -> Frame {
    let mut data = vec![0x62, 0x30, 0x07];
    let mut bytes: Vec<u8> = text.bytes().take(20).collect();
    while bytes.len() < 20 {
        bytes.push(b' ');
    }
    data.extend(bytes);
    Frame::new(ids::RADIO, ids::IKE, 0x23, data)
}

/// Гашение строки дисплея: `68 05 80 1A 30 00`.
pub fn display_clear() -> Frame {
    Frame::new(ids::RADIO, ids::IKE, 0x1A, [0x30, 0x00])
}

// --- Диагностика -----------------------------------------------------------

/// Идентификация ЭБУ: `3F 03 <адрес> 00`. Источник: `i1.java:17`.
pub fn identify(ecu: u8) -> Frame {
    Frame::cmd(ids::TESTER, ecu, 0x00)
}

/// Чтение памяти ошибок, страница `index`: `3F 04 <адрес> 04 <index>`.
///
/// Диапазоны индексов по модулям (из `l.smali:199-271`):
/// GM 1..=5 (иногда с 0), IHKA 1..=10, LCM 1..=12, PDC 1..=2, DSP 1.
pub fn read_faults(ecu: u8, index: u8) -> Frame {
    Frame::new(ids::TESTER, ecu, 0x04, [index])
}

/// Стирание памяти ошибок, страница `index`: `3F 04 <адрес> 05 <index>`.
pub fn erase_faults(ecu: u8, index: u8) -> Frame {
    Frame::new(ids::TESTER, ecu, 0x05, [index])
}

/// Опрос состояния ламп LCM, каждые 200 мс: `3F 03 D0 0B`.
pub fn lcm_status() -> Frame {
    Frame::cmd(ids::TESTER, ids::LCM, 0x0B)
}

/// Остановить последовательность опроса света: `3F 03 D0 9F`.
pub fn lcm_stop() -> Frame {
    Frame::cmd(ids::TESTER, ids::LCM, 0x9F)
}

/// Чтение блока кодирования PDC: `3F 04 60 08 <index>`.
pub fn pdc_read_coding(index: u8) -> Frame {
    Frame::new(ids::TESTER, ids::PDC, 0x08, [index])
}

/// Запись блока кодирования PDC: `3F <len> 60 09 <данные>`.
pub fn pdc_write_coding(data: &[u8]) -> Frame {
    let mut d = Vec::with_capacity(data.len() + 1);
    d.push(0x09);
    d.extend_from_slice(data);
    Frame::new(ids::TESTER, ids::PDC, 0x00, d)
}

/// Установка уровня высоты кузова (EHC): `3F 06 AC 41 <left> <right> <sum>`.
pub fn ehc_level(left: u8, right: u8) -> Frame {
    Frame::new(
        ids::TESTER,
        ids::EHC,
        0x41,
        [left, right, left.wrapping_add(right)],
    )
}

// --- Свет ------------------------------------------------------------------

/// Сцены света и управление окнами/зеркалами идут кадром GM `0x0C`
/// (`3F 0C 00 0C …`). Полезная нагрузка зависит от кузова, поэтому здесь
/// только сборка кадра по готовому набору байтов.
pub fn gm_control(payload: &[u8]) -> Frame {
    let mut d = Vec::with_capacity(payload.len() + 1);
    d.push(0x0C);
    d.extend_from_slice(payload);
    Frame::new(ids::TESTER, ids::GM, 0x0C, d)
}

// --- Прочее ----------------------------------------------------------------

/// Универсальный «пинг» из 3 байт: `<src> 03 <dst> 01`.
pub fn ping(src: u8, dst: u8) -> Frame {
    Frame::cmd(src, dst, 0x01)
}

/// Выбор источника DSP: `68 04 6A 36 <A0|A1>` (CD / Tuner).
pub fn dsp_source_cd() -> Frame {
    Frame::new(ids::RADIO, ids::DSP, 0x36, [0xA0])
}

/// Выбор источника DSP «Tuner».
pub fn dsp_source_tuner() -> Frame {
    Frame::new(ids::RADIO, ids::DSP, 0x36, [0xA1])
}

/// Громкость DSP: `68 04 6A 32 <код>`.
pub fn dsp_volume(code: u8) -> Frame {
    Frame::new(ids::RADIO, ids::DSP, 0x32, [code])
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn known_frames() {
        assert_eq!(req_speed_rpm().to_hex(), "BF 03 80 16 2A");
        assert_eq!(req_coolant().to_hex(), "BF 03 80 1D 21");
        assert_eq!(obc_memo_on().to_hex(), "3B 05 80 41 0C 07 F4");
        assert_eq!(obc_memo_off().to_hex(), "3B 05 80 41 0C 08 FB");
        assert_eq!(lcm_status().to_hex(), "3F 03 D0 0B E7");
        assert_eq!(lcm_stop().to_hex(), "3F 03 D0 9F 73");
        assert_eq!(
            ObcValue::Temperature.request().to_hex(),
            "3B 05 80 41 03 01 FD"
        );
        assert_eq!(ObcValue::Range.request().to_hex(), "3B 05 80 41 06 01 F8");
        assert_eq!(ping_ike().to_hex(), "68 03 80 10 FB");
    }
}
