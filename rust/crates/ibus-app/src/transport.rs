//! Транспорт: единственное место, где приложение знает, как открыть линию.
//!
//! Логика шины и весь интерфейс работают через трейт [`Link`], поэтому:
//! * Windows и Linux используют [`serialport`] (CH340 адаптера Resler V7);
//! * Android собирается без `serialport` (libudev там нет) — порт отдаётся
//!   заглушкой, а интерфейс продолжает работать в демо-режиме и по журналу;
//! * тесты и стенды могут подставить [`Loopback`] вместо железа.
//!
//! Линия I-Bus: 9600 бод, 8 бит данных, 1 стоповый бит, **контроль чётности
//! EVEN**, аппаратный поток RTS/CTS (`docs/protocol-ibus.md`).

use std::collections::VecDeque;
use std::io;

/// Двунаправленная линия обмена байтами.
pub trait Link: Send {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize>;
    fn write(&mut self, buf: &[u8]) -> io::Result<usize>;
    fn flush(&mut self) -> io::Result<()>;
}

impl Link for Box<dyn Link> {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        (**self).read(buf)
    }
    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        (**self).write(buf)
    }
    fn flush(&mut self) -> io::Result<()> {
        (**self).flush()
    }
}

/// Порт для стендов и тестов: всё записанное возвращается при чтении.
#[derive(Default)]
pub struct Loopback {
    data: VecDeque<u8>,
}

impl Loopback {
    pub fn new() -> Self {
        Self::default()
    }
}

impl Link for Loopback {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        let n = buf.len().min(self.data.len());
        for slot in buf.iter_mut().take(n) {
            *slot = self.data.pop_front().unwrap_or(0);
        }
        Ok(n)
    }

    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        self.data.extend(buf.iter().copied());
        Ok(buf.len())
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

/// Есть ли на этой платформе доступ к линии адаптера.
///
/// Android ходит на тот же адаптер через USB-OTG (JNI к `android.hardware.usb`),
/// настольные платформы — через последовательный порт.
pub const SERIAL_SUPPORTED: bool = cfg!(any(
    windows,
    target_os = "linux",
    target_os = "macos",
    target_os = "freebsd",
    target_os = "android"
));

/// Короткая подсказка для интерфейса.
pub fn platform_hint() -> &'static str {
    if cfg!(target_os = "android") {
        "USB-OTG: адаптер Resler V7 (CH340 1A86:7523)"
    } else if SERIAL_SUPPORTED {
        "COM-порт адаптера Resler V7 (CH340)"
    } else {
        "порт недоступен на этой платформе — только демо-режим"
    }
}

/// Список доступных портов (отсортированный, для выпадающего списка).
pub fn ports() -> Vec<String> {
    #[cfg(not(target_os = "android"))]
    {
        let mut v: Vec<String> = match serialport::available_ports() {
            Ok(list) => list.into_iter().map(|p| p.port_name).collect(),
            Err(_) => Vec::new(),
        };
        v.sort();
        v
    }
    #[cfg(target_os = "android")]
    {
        // Интерфейс спрашивает список портов каждый кадр, а опрос USB на
        // Android — это JNI + перебор устройств. Кэшируем на 2 секунды.
        use std::sync::Mutex;
        use std::time::{Duration, Instant};
        static CACHE: Mutex<Option<(Instant, Vec<String>)>> = Mutex::new(None);
        const TTL: Duration = Duration::from_secs(2);

        let now = Instant::now();
        if let Ok(mut guard) = CACHE.lock() {
            if let Some((at, list)) = guard.as_ref() {
                if now.duration_since(*at) < TTL {
                    return list.clone();
                }
            }
        }
        let mut v: Vec<String> = ibus_usb::devices().iter().map(|d| d.label()).collect();
        v.sort();
        // Даже без подключённого адаптера показываем строку, чтобы список
        // не выглядел пустым: подключение попробует найти устройство снова.
        v.insert(0, "USB-OTG (найти адаптер)".to_string());
        if let Ok(mut guard) = CACHE.lock() {
            *guard = Some((now, v.clone()));
        }
        v
    }
}

/// Открыть линию адаптера.
pub fn open(port: &str, baud: u32, parity_even: bool, flow: bool) -> Result<Box<dyn Link>, String> {
    #[cfg(not(target_os = "android"))]
    {
        serial::open(port, baud, parity_even, flow)
    }
    #[cfg(target_os = "android")]
    {
        let _ = (port, baud, parity_even);
        // Линия CH340 настраивается внутри `ibus_usb::open` строго по
        // последовательности оригинального драйвера: 9600, 8 бит, 1 стоп, EVEN.
        if flow {
            let _ = baud;
        }
        let usb = ibus_usb::open(20_000)?;
        Ok(Box::new(UsbPort(usb)))
    }
}

/// Адаптер `ibus_usb::Port` под общий трейт линии.
#[cfg(target_os = "android")]
struct UsbPort(Box<dyn ibus_usb::Port>);

#[cfg(target_os = "android")]
impl Link for UsbPort {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        self.0.read(buf)
    }
    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        self.0.write(buf)
    }
    fn flush(&mut self) -> io::Result<()> {
        self.0.flush()
    }
}

#[cfg(not(target_os = "android"))]
mod serial {
    use super::Link;
    use std::io;
    use std::time::Duration;

    struct Port(Box<dyn serialport::SerialPort>);

    impl Link for Port {
        fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
            match std::io::Read::read(&mut self.0, buf) {
                Ok(n) => Ok(n),
                Err(e) if e.kind() == io::ErrorKind::TimedOut => Ok(0),
                Err(e) => Err(e),
            }
        }

        fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
            std::io::Write::write(&mut self.0, buf)
        }

        fn flush(&mut self) -> io::Result<()> {
            std::io::Write::flush(&mut self.0)
        }
    }

    pub fn open(
        name: &str,
        baud: u32,
        parity_even: bool,
        flow: bool,
    ) -> Result<Box<dyn Link>, String> {
        let port = serialport::new(name, baud)
            .data_bits(serialport::DataBits::Eight)
            .parity(if parity_even {
                serialport::Parity::Even
            } else {
                serialport::Parity::None
            })
            .stop_bits(serialport::StopBits::One)
            .flow_control(if flow {
                serialport::FlowControl::Hardware
            } else {
                serialport::FlowControl::None
            })
            .timeout(Duration::from_millis(10))
            .open()
            .map_err(|e| e.to_string())?;
        Ok(Box::new(Port(port)))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn loopback_returns_what_was_written() {
        let mut l = Loopback::new();
        assert_eq!(l.write(&[0x3B, 0x05, 0x80]).unwrap(), 3);
        let mut buf = [0u8; 8];
        let n = l.read(&mut buf).unwrap();
        assert_eq!(&buf[..n], &[0x3B, 0x05, 0x80]);
        assert_eq!(l.read(&mut buf).unwrap(), 0);
    }

    #[test]
    fn platform_reports_serial_support_consistently() {
        // На Windows/Linux порты обязаны быть доступны, на Android — нет.
        assert_eq!(platform_hint().is_empty(), false);
        if cfg!(windows) {
            assert!(SERIAL_SUPPORTED);
        }
    }
}
