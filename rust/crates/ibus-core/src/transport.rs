//! Транспорт: откуда берутся и куда уходят байты.
//!
//! Реализации (serial/USB, запись в файл, симулятор) живут в приложении,
//! ядру достаточно трейта [`Transport`].

use crate::Frame;
use std::io;

/// Двунаправленный транспорт байтового потока.
pub trait Transport: Send {
    /// Отправить готовый кадр.
    fn send(&mut self, frame: &Frame) -> io::Result<()>;

    /// Прочитать доступные байты (может вернуть 0 байт, если данных нет).
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize>;

    /// Человеческое описание подключения для интерфейса.
    fn describe(&self) -> String;

    /// Признак живого соединения.
    fn is_connected(&self) -> bool;
}

/// Транспорт, который складывает кадры в память — удобно для тестов и
/// демонстрационного режима без автомобиля.
#[derive(Debug, Default)]
pub struct LoopbackTransport {
    pub sent: Vec<Vec<u8>>,
    pub incoming: std::collections::VecDeque<u8>,
    pub connected: bool,
}

impl LoopbackTransport {
    pub fn new() -> Self {
        Self { sent: Vec::new(), incoming: Default::default(), connected: true }
    }

    /// Подложить входящие байты (как будто их прислал интерфейс).
    pub fn feed(&mut self, bytes: &[u8]) {
        self.incoming.extend(bytes.iter().copied());
    }

    /// Подложить готовый кадр.
    pub fn feed_frame(&mut self, frame: &Frame) {
        self.feed(&frame.encode());
    }
}

impl Transport for LoopbackTransport {
    fn send(&mut self, frame: &Frame) -> io::Result<()> {
        self.sent.push(frame.encode());
        Ok(())
    }

    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        let n = buf.len().min(self.incoming.len());
        for slot in buf.iter_mut().take(n) {
            *slot = self.incoming.pop_front().unwrap();
        }
        Ok(n)
    }

    fn describe(&self) -> String {
        "loopback".to_string()
    }

    fn is_connected(&self) -> bool {
        self.connected
    }
}
