//! Ядро протокола BMW I-Bus и USB-интерфейса Resler.
//!
//! Крейт не зависит от UI и ОС: здесь только кадры, адреса, команды,
//! разбор входящего трафика и модель состояния автомобиля.
//!
//! ```no_run
//! use ibus_core::{Frame, addr::ids};
//! // Запрос бортового компьютера у комбинации приборов:
//! let f = Frame::new(ids::GT, ids::IKE, 0x41, [0x0C, 0x07]);
//! assert_eq!(f.to_hex(), "3B 05 80 41 0C 07 F4");
//! ```

pub mod addr;
pub mod adaption;
pub mod codes;
pub mod commands;
pub mod frame;
pub mod state;
pub mod transport;

pub use frame::{Frame, FrameError, FrameReader};
pub use state::{Fault, Snapshot};
