//! Разбор входящих кадров в модель состояния автомобиля.
//!
//! Правила взяты из `p1.java` (класс `IBUSMessageHandling`) оригинального
//! приложения; ссылки на строки — в `docs/ibus-incoming.md`.

use crate::addr::ids;
use crate::Frame;

/// Запись памяти ошибок.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Fault {
    pub ecu: u8,
    /// Сырые байты кода (обычно 1–2).
    pub code: Vec<u8>,
    /// Счётчик появлений (`status & 0x1F`).
    pub count: u8,
    /// Байт статуса целиком.
    pub status: u8,
}

impl Fault {
    /// Код в hex-виде: `0x1A` или `0x1A2B`.
    pub fn code_hex(&self) -> String {
        self.code
            .iter()
            .map(|b| format!("{b:02X}"))
            .collect::<Vec<_>>()
            .join("")
    }
}

/// Состояние, собранное из шины.
#[derive(Debug, Clone, Default)]
pub struct Snapshot {
    pub speed_kmh: Option<u16>,
    pub rpm: Option<u16>,
    pub coolant_c: Option<f32>,
    pub outside_c: Option<f32>,
    pub inside_c: Option<f32>,
    pub voltage: Option<f32>,
    pub gear: Option<char>,
    pub ignition: u8,
    pub range_km: Option<f32>,
    pub consumption: Option<f32>,
    pub avg_consumption: Option<f32>,
    pub fuel_l: Option<f32>,
    pub odo_km: Option<u32>,
    /// Последние полученные коды ошибок по ЭБУ.
    pub faults: Vec<Fault>,
    /// Сколько кадров принято и сколько отброшено.
    pub rx_frames: u64,
    pub rx_errors: u64,
    /// ЭБУ, ответившие на идентификацию.
    pub present: Vec<u8>,
    /// Версия прошивки интерфейса, если модуль её прислал.
    pub iface_version: Option<String>,
    /// Ответ IKE на запрос сведений об автомобиле (команда `0x54`).
    pub service_info: Option<crate::adaption::ServiceInfo>,
}

impl Snapshot {
    /// Применить принятый кадр. Возвращает `true`, если состояние изменилось.
    pub fn apply(&mut self, f: &Frame) -> bool {
        self.rx_frames += 1;
        // Сведения об автомобиле приходят отдельной командой 0x54 и не зависят
        // от остальных ветвей разбора.
        if let Some(info) = crate::adaption::ServiceInfo::from_frame(f) {
            self.service_info = Some(info);
        }
        match (f.src, f.cmd) {
            // Скорость и обороты от IKE на запрос 0x16.
            (ids::IKE, 0x18) if f.data.len() >= 2 => {
                self.speed_kmh = Some(f.data[0] as u16 * 2);
                self.rpm = Some(f.data[1] as u16 * 100);
                true
            }
            // Температура охлаждающей жидкости.
            (ids::IKE, 0x19) if !f.data.is_empty() => {
                let raw = f.data[0];
                self.coolant_c = Some(if raw < 128 {
                    raw as f32
                } else {
                    raw as f32 - 256.0
                });
                true
            }
            // Уровень зажигания: биты 0..2.
            (ids::IKE, 0x11) if !f.data.is_empty() => {
                let v = f.data[0];
                self.ignition = if v & 0x04 != 0 {
                    3
                } else if v & 0x02 != 0 {
                    2
                } else if v & 0x01 != 0 {
                    1
                } else {
                    0
                };
                true
            }
            // Передача: старший полубайт второго байта данных.
            (ids::IKE, 0x13) if f.data.len() >= 2 => {
                self.gear = Some(decode_gear(f.data[1] >> 4));
                true
            }
            // Напряжение бортовой сети в длинном кадре LCM.
            (ids::LCM, _) if f.data.len() > 9 => {
                let raw = f.data[9] as f32;
                self.voltage = Some(raw * 10.0 / 13.6);
                true
            }
            // Ответ на идентификацию: ЭБУ ответил.
            (ecu, 0xA0) if f.dst == ids::TESTER => {
                if !self.present.contains(&ecu) {
                    self.present.push(ecu);
                }
                false
            }
            _ => false,
        }
    }

    /// Разобрать ответ с кодами ошибок (кадр `0xA0` на адрес 0x3F).
    ///
    /// Формат «пары»: `[код][статус]`, счётчик = `статус & 0x1F`.
    /// Если число байт нечётное и первый байт равен половине остатка —
    /// он считается счётчиком записей и пропускается (эвристика GM).
    pub fn collect_faults(&mut self, f: &Frame) -> Vec<Fault> {
        if f.dst != ids::TESTER || f.cmd != 0xA0 {
            return Vec::new();
        }
        let mut d = f.data.as_slice();
        if d.len() >= 3 && d.len() % 2 == 1 && d[0] as usize == (d.len() - 1) / 2 {
            d = &d[1..];
        }
        let mut out = Vec::new();
        for pair in d.chunks_exact(2) {
            if pair == [0xFF, 0xFF] {
                continue;
            }
            out.push(Fault {
                ecu: f.src,
                code: vec![pair[0]],
                count: pair[1] & 0x1F,
                status: pair[1],
            });
        }
        self.faults.extend(out.iter().cloned());
        out
    }

    /// Очистить накопленные ошибки перед новым чтением.
    pub fn clear_faults(&mut self) {
        self.faults.clear();
    }
}

/// Передача по старшему полубайту (таблица из `o1.java:1708-1760`).
fn decode_gear(nibble: u8) -> char {
    match nibble {
        0x0 | 0x7 => 'N',
        0x1 => 'R',
        0x2 => '1',
        0x4 => '2',
        0x8 => 'D',
        0xB => 'P',
        0xC => '4',
        0xD => '3',
        0xE => '5',
        _ => '?',
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn speed_and_rpm() {
        let mut s = Snapshot::default();
        let f = Frame::new(ids::IKE, 0xBF, 0x18, [60, 25]);
        assert!(s.apply(&f));
        assert_eq!(s.speed_kmh, Some(120));
        assert_eq!(s.rpm, Some(2500));
    }

    #[test]
    fn coolant_signed() {
        let mut s = Snapshot::default();
        s.apply(&Frame::new(ids::IKE, 0xBF, 0x19, [92]));
        assert_eq!(s.coolant_c, Some(92.0));
        s.apply(&Frame::new(ids::IKE, 0xBF, 0x19, [0xF0]));
        assert_eq!(s.coolant_c, Some(-16.0));
    }

    #[test]
    fn faults_pairs() {
        let mut s = Snapshot::default();
        let f = Frame::new(0x00, ids::TESTER, 0xA0, [0x21, 0x03, 0x33, 0x05]);
        let ff = s.collect_faults(&f);
        assert_eq!(ff.len(), 2);
        assert_eq!(ff[0].code_hex(), "21");
        assert_eq!(ff[0].count, 3);
        assert_eq!(s.faults.len(), 2);
    }
}
