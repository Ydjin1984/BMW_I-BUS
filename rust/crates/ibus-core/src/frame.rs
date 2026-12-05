//! Кадр шины I-Bus.
//!
//! Формат (подтверждён кодом приложения `UsbService.w()` и `o1.l0()`):
//!
//! ```text
//! +-------+-------+-------+-------+-------------+-------+
//! | src   | len   | dst   | cmd   | data (n)    | xor   |
//! +-------+-------+-------+-------+-------------+-------+
//! ```
//!
//! * `len` = (полная длина кадра) - 2, то есть включает `dst`, `cmd`, данные и
//!   контрольную сумму;
//! * `xor` = побайтовый XOR всех байт кадра, кроме самого последнего.
//!
//! Пример из приложения: `3B 05 80 41 0C 07 F4` — источник GT (0x3B),
//! получатель IKE (0x80), команда 0x41, данные `0C 07`.

/// Максимальная длина поля данных, которую допускает формат (len — один байт).
pub const MAX_DATA: usize = 255 - 3;

/// Одно сообщение шины I-Bus.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Frame {
    /// Адрес источника (кто отправил).
    pub src: u8,
    /// Адрес получателя.
    pub dst: u8,
    /// Код команды.
    pub cmd: u8,
    /// Полезные данные (без контрольной суммы).
    pub data: Vec<u8>,
}

impl Frame {
    pub fn new(src: u8, dst: u8, cmd: u8, data: impl Into<Vec<u8>>) -> Self {
        Self { src, dst, cmd, data: data.into() }
    }

    /// Кадр без данных.
    pub fn cmd(src: u8, dst: u8, cmd: u8) -> Self {
        Self::new(src, dst, cmd, Vec::new())
    }

    /// Длина кадра на проводе.
    pub fn wire_len(&self) -> usize {
        self.data.len() + 5
    }

    /// Кодирование в байты для отправки в интерфейс.
    pub fn encode(&self) -> Vec<u8> {
        debug_assert!(self.data.len() <= MAX_DATA);
        let len = (self.data.len() + 3) as u8;
        let mut out = Vec::with_capacity(self.wire_len());
        out.push(self.src);
        out.push(len);
        out.push(self.dst);
        out.push(self.cmd);
        out.extend_from_slice(&self.data);
        let mut xor = 0u8;
        for b in &out {
            xor ^= *b;
        }
        out.push(xor);
        out
    }

    /// Разбор завершённого кадра (ровно `wire_len` байт).
    pub fn decode(buf: &[u8]) -> Result<Frame, FrameError> {
        if buf.len() < 5 {
            return Err(FrameError::TooShort);
        }
        if buf[1] as usize + 2 != buf.len() {
            return Err(FrameError::BadLength { declared: buf[1] as usize + 2, actual: buf.len() });
        }
        let mut xor = 0u8;
        for b in &buf[..buf.len() - 1] {
            xor ^= *b;
        }
        if xor != buf[buf.len() - 1] {
            return Err(FrameError::BadChecksum { expected: xor, actual: buf[buf.len() - 1] });
        }
        Ok(Frame {
            src: buf[0],
            dst: buf[2],
            cmd: buf[3],
            data: buf[4..buf.len() - 1].to_vec(),
        })
    }

    /// Шестнадцатеричный вид для журнала: `3B 05 80 41 0C 07 F4`.
    pub fn to_hex(&self) -> String {
        self.encode().iter().map(|b| format!("{b:02X}")).collect::<Vec<_>>().join(" ")
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FrameError {
    TooShort,
    BadLength { declared: usize, actual: usize },
    BadChecksum { expected: u8, actual: u8 },
}

impl std::fmt::Display for FrameError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            FrameError::TooShort => write!(f, "кадр короче 5 байт"),
            FrameError::BadLength { declared, actual } => {
                write!(f, "длина в кадре {declared}, фактически {actual}")
            }
            FrameError::BadChecksum { expected, actual } => {
                write!(f, "контрольная сумма {expected:02X}, в кадре {actual:02X}")
            }
        }
    }
}

impl std::error::Error for FrameError {}

/// Сборщик кадров из произвольного байтового потока.
///
/// Повторяет логику приёмника приложения: второй байт задаёт длину всего кадра
/// (`len + 2`), при обрыве/ошибке сборка начинается заново.
#[derive(Debug, Default)]
pub struct FrameReader {
    buf: Vec<u8>,
    /// Сколько кадров отброшено из-за ошибок длины/суммы (для диагностики).
    pub errors: u64,
}

impl FrameReader {
    pub fn new() -> Self {
        Self { buf: Vec::new(), errors: 0 }
    }

    /// Добавить принятые байты и получить все полностью собранные кадры.
    pub fn push(&mut self, chunk: &[u8]) -> Vec<Result<Frame, FrameError>> {
        self.buf.extend_from_slice(chunk);
        let mut out = Vec::new();
        loop {
            if self.buf.len() < 2 {
                break;
            }
            let total = self.buf[1] as usize + 2;
            if total < 5 || total > 257 {
                // Мусор: сдвигаемся на один байт и ищем следующий кадр.
                self.buf.remove(0);
                self.errors += 1;
                continue;
            }
            if self.buf.len() < total {
                break;
            }
            let frame = Frame::decode(&self.buf[..total]);
            if frame.is_err() {
                self.errors += 1;
            }
            out.push(frame);
            self.buf.drain(..total);
        }
        out
    }

    /// Полный сброс (например, после переподключения интерфейса).
    pub fn clear(&mut self) {
        self.buf.clear();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn encode_known_frames_from_app() {
        // Взяты дословно из декомпилированного кода приложения.
        let f = Frame::new(0x3B, 0x80, 0x41, [0x0C, 0x07]);
        assert_eq!(f.encode(), vec![0x3B, 0x05, 0x80, 0x41, 0x0C, 0x07, 0xF4]);

        let f = Frame::cmd(0xAB, 0xAA, 0xE1);
        assert_eq!(f.encode(), vec![0xAB, 0x03, 0xAA, 0xE1, 0xE3]);

        let f = Frame::new(0x3F, 0x24, 0x0C, [0x00, 0x01]);
        assert_eq!(f.encode(), vec![0x3F, 0x05, 0x24, 0x0C, 0x00, 0x01, 0x00 ^ 0x3F ^ 0x05 ^ 0x24 ^ 0x0C ^ 0x00 ^ 0x01]);
    }

    #[test]
    fn roundtrip() {
        let f = Frame::new(0x50, 0x80, 0x10, [1, 2, 3, 4]);
        let bytes = f.encode();
        assert_eq!(Frame::decode(&bytes).unwrap(), f);
    }

    #[test]
    fn reader_splits_stream() {
        let mut r = FrameReader::new();
        let a = Frame::new(0x3B, 0x80, 0x41, [0x0C, 0x07]).encode();
        let b = Frame::cmd(0xAB, 0xAA, 0xE1).encode();
        let mut stream = a.clone();
        stream.extend_from_slice(&b);
        let frames: Vec<_> = r.push(&stream).into_iter().map(|f| f.unwrap()).collect();
        assert_eq!(frames.len(), 2);
        assert_eq!(frames[1].cmd, 0xE1);
    }
}
