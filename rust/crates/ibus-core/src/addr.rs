//! Адреса устройств шины I-Bus.
//!
//! Таблица взята из приложения (класс `ECUGroups`, `r1/b/g.java`) — там же
//! указаны имена файлов диагностических описаний (`D_XXXX`).
//!
//! Дополнительно в трафике встречаются служебные адреса, которых нет в таблице
//! ЭБУ: `0x3F` (источник диагностических запросов), `0xAA` (модуль Resler),
//! `0xAB` (приложение/виртуальное устройство).

/// Имя устройства по его адресу.
pub fn name(addr: u8) -> &'static str {
    match addr {
        0x00 => "GM",
        0x08 => "SHD",
        0x12 => "DME/DDE",
        0x18 => "CCK/0x18",
        0x24 => "HKM",
        0x30 => "CCM",
        0x32 => "EGS",
        0x3B => "GT",
        0x3F => "TESTER",
        0x40 => "FBZV",
        0x44 => "EWS",
        0x47 => "FONT BT",
        0x48 => "JBIT",
        0x50 => "MFL",
        0x56 => "DSC",
        0x57 => "LWS",
        0x5B => "IHKA",
        0x60 => "PDC",
        0x65 => "EKP",
        0x66 => "ALC",
        0x68 => "RADIO",
        0x6A => "DSP",
        0x6B => "STH",
        0x70 => "RDC",
        0x71 => "SPM",
        0x72 => "SM",
        0x74 => "OC",
        0x76 => "CDC",
        0x7F => "NAVI",
        0x80 => "IKE",
        0x8A => "0x8A",
        0x9A => "LWR",
        0x9C => "CVM",
        0xA0 => "FOND ZIS",
        0xA4 => "AIRBAG",
        0xA6 => "GR",
        0xA7 => "FHK",
        0xAA => "RESLER",
        0xAB => "APP",
        0xAC => "EHC",
        0xB0 => "SES",
        0xBB => "JNAV",
        0xBF => "0xBF",
        0xC0 => "ZIS",
        0xC2 => "SVT",
        0xC8 => "TEL",
        0xCE => "SBE",
        0xD0 => "LCM/LSZ",
        0xDA => "BSM",
        0xE0 => "IRIS",
        0xE8 => "RLS",
        0xEA => "DSP BT",
        0xED => "VIDEO",
        0xF0 => "BMBT",
        0xFF => "BROADCAST",
        _ => "UNKNOWN",
    }
}

/// Адрес по имени (обратная операция для удобства настроек).
pub fn addr_by_name(name: &str) -> Option<u8> {
    (0..=255u8).find(|&a| self::name(a) == name)
}

/// Основные адреса, используемые приложением при отправке.
pub mod ids {
    /// Шлюз/«GT»: через него приложение пишет в комбинацию приборов.
    pub const GT: u8 = 0x3B;
    /// Источник диагностических запросов.
    pub const TESTER: u8 = 0x3F;
    /// Комбинация приборов (Instrumentenkombi).
    pub const IKE: u8 = 0x80;
    /// Модуль Resler (интерфейс USB ↔ I-Bus).
    pub const RESLER: u8 = 0xAA;
    /// Виртуальное устройство приложения.
    pub const APP: u8 = 0xAB;
    /// Широковещательный адрес.
    pub const ALL: u8 = 0xFF;
    /// Блок управления кузовом (ZKE/GM).
    pub const GM: u8 = 0x00;
    /// Климат-контроль.
    pub const IHKA: u8 = 0x5B;
    /// Мультимедиа/радио.
    pub const RADIO: u8 = 0x68;
    /// Цифровой процессор звука.
    pub const DSP: u8 = 0x6A;
    /// Чейнджер CD.
    pub const CDC: u8 = 0x76;
    /// Парктроник.
    pub const PDC: u8 = 0x60;
    /// Модуль света (LCM/LSZ).
    pub const LCM: u8 = 0xD0;
    /// Телефон.
    pub const TEL: u8 = 0xC8;
    /// Электронная регулировка высоты кузова.
    pub const EHC: u8 = 0xAC;
    /// Блок iDrive (BMBT).
    pub const BMBT: u8 = 0xF0;
}
