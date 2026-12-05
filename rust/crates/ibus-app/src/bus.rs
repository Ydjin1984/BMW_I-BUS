//! Связь с автомобилем: COM-порт → кадры I-Bus → состояние.
//!
//! Повторяет транспорт оригинального приложения: кадр отправляется, ждётся эхо,
//! при его отсутствии — до трёх повторов с шагом 50 мс (см. `docs/protocol-ibus.md`).

use ibus_core::{
    addr, commands, Frame, FrameReader, Snapshot,
};
use std::sync::mpsc::{Receiver, Sender, TryRecvError};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant};

/// Событие для журнала интерфейса.
#[derive(Debug, Clone)]
pub enum BusEvent {
    Tx(String),
    Rx(String),
    Info(String),
    Error(String),
}

pub enum BusCmd {
    Send(Frame),
    ReadFaults { ecu: u8, pages: u8 },
    EraseFaults { ecu: u8, pages: u8 },
    Stop,
}

/// Публичный интерфейс шины для UI.
pub struct BusLink {
    tx: Option<Sender<BusCmd>>,
    pub events: Receiver<BusEvent>,
    pub state: Arc<Mutex<Snapshot>>,
    thread: Option<std::thread::JoinHandle<()>>,
    pub connected: bool,
    pub port_name: String,
    pub error: Option<String>,
    /// Период опроса шины, мс.
    pub poll_ms: u32,
}

impl BusLink {
    /// Пустая (неподключённая) шина.
    pub fn offline() -> Self {
        let (_tx, rx) = std::sync::mpsc::channel();
        Self {
            tx: None,
            events: rx,
            state: Arc::new(Mutex::new(Snapshot::default())),
            thread: None,
            connected: false,
            port_name: String::new(),
            error: None,
            poll_ms: 400,
        }
    }

    /// Открыть порт и запустить поток обмена.
    ///
    /// `poll_ms` — период опроса шины (то, что в настройках называется «Опрос, мс»).
    pub fn connect(&mut self, port: &str, baud: u32, flow: bool, poll_ms: u32) {
        self.disconnect();
        self.poll_ms = poll_ms.clamp(50, 5000);
        self.state = Arc::new(Mutex::new(Snapshot::default()));
        let (tx, rx) = std::sync::mpsc::channel();
        let (etx, erx) = std::sync::mpsc::channel();
        self.events = erx;
        let state = self.state.clone();
        let poll = self.poll_ms;
        let pname = port.to_string();
        let pname2 = pname.clone();
        let thread = std::thread::spawn(move || {
            run_serial(&pname2, baud, flow, poll, rx, state, etx);
        });
        self.tx = Some(tx);
        self.thread = Some(thread);
        self.connected = true;
        self.port_name = pname;
        self.error = None;
    }

    pub fn disconnect(&mut self) {
        if let Some(tx) = &self.tx {
            let _ = tx.send(BusCmd::Stop);
        }
        if let Some(t) = self.thread.take() {
            let _ = t.join();
        }
        self.tx = None;
        self.connected = false;
    }

    pub fn send(&self, f: Frame) {
        if let Some(tx) = &self.tx {
            let _ = tx.send(BusCmd::Send(f));
        }
    }

    pub fn read_faults(&self, ecu: u8, pages: u8) {
        if let Some(tx) = &self.tx {
            let _ = tx.send(BusCmd::ReadFaults { ecu, pages });
        }
    }

    pub fn erase_faults(&self, ecu: u8, pages: u8) {
        if let Some(tx) = &self.tx {
            let _ = tx.send(BusCmd::EraseFaults { ecu, pages });
        }
    }
}

impl Drop for BusLink {
    fn drop(&mut self) {
        self.disconnect();
    }
}

/// Рабочий цикл: чтение, разбор, опрос.
fn run_serial(
    port_name: &str,
    baud: u32,
    flow: bool,
    poll_ms: u32,
    cmd_rx: Receiver<BusCmd>,
    state: Arc<Mutex<Snapshot>>,
    events: Sender<BusEvent>,
) {
    let mut port = match crate::transport::open(port_name, baud, true, flow) {
        Ok(p) => p,
        Err(e) => {
            let _ = events.send(BusEvent::Error(format!("{port_name}: {e}")));
            return;
        }
    };
    let _ = events.send(BusEvent::Info(format!(
        "порт {port_name} открыт, {baud} 8E1, поток: {}",
        if flow { "RTS/CTS" } else { "нет" }
    )));

    let mut reader = FrameReader::new();
    let mut buf = [0u8; 512];
    let mut pending: Option<(Vec<u8>, Instant, u8)> = None;
    let mut next_poll = Instant::now();
    let mut next_coolant = Instant::now();
    let mut next_lcm = Instant::now() + Duration::from_millis(300);
    let mut next_obc = Instant::now() + Duration::from_millis(900);
    let mut page_wait: Option<(u8, u8, u8, Instant)> = None; // ecu, page, pages, deadline

    loop {
        // --- команды ---------------------------------------------------
        loop {
            match cmd_rx.try_recv() {
                Ok(BusCmd::Stop) | Err(TryRecvError::Disconnected) => {
                    let _ = events.send(BusEvent::Info("порт закрыт".into()));
                    return;
                }
                Ok(BusCmd::Send(f)) => {
                    let bytes = f.encode();
                    let _ = events.send(BusEvent::Tx(f.to_hex()));
                    if let Err(e) = write_frame(port.as_mut(), &bytes) {
                        let _ = events.send(BusEvent::Error(format!("запись: {e}")));
                    } else {
                        pending = Some((bytes, Instant::now(), 0));
                    }
                }
                Ok(BusCmd::ReadFaults { ecu, pages }) => {
                    let _ = events.send(BusEvent::Info(format!(
                        "чтение памяти ошибок {} (0x{:02X}), страниц: {pages}",
                        addr::name(ecu),
                        ecu
                    )));
                    page_wait = Some((ecu, 1, pages.max(1), Instant::now()));
                }
                Ok(BusCmd::EraseFaults { ecu, pages }) => {
                    let _ = events.send(BusEvent::Info(format!(
                        "стирание памяти ошибок {} (0x{:02X})",
                        addr::name(ecu),
                        ecu
                    )));
                    for p in 1..=pages.max(1) {
                        let f = commands::erase_faults(ecu, p);
                        let _ = events.send(BusEvent::Tx(f.to_hex()));
                        let _ = write_frame(port.as_mut(), &f.encode());
                        std::thread::sleep(Duration::from_millis(80));
                    }
                    state.lock().map(|mut s| s.clear_faults()).ok();
                }
                Err(TryRecvError::Empty) => break,
            }
        }

        // --- чтение ----------------------------------------------------
        match port.read(&mut buf) {
            Ok(0) => {}
            Ok(n) => {
                let frames = reader.push(&buf[..n]);
                let mut snaps = state.lock().ok();
                for fr in frames {
                    match fr {
                        Ok(f) => {
                            let _ = events.send(BusEvent::Rx(f.to_hex()));
                            if let Some(s) = snaps.as_deref_mut() {
                                s.apply(&f);
                                s.collect_faults(&f);
                            }
                            if let Some((bytes, _, _)) = &pending {
                                if *bytes == f.encode() {
                                    pending = None;
                                }
                            }
                            // ответ на страницу памяти ошибок — шлём следующую
                            if let Some((ecu, page, pages, _)) = page_wait {
                                if f.src == ecu && f.dst == addr::ids::TESTER {
                                    if page < pages {
                                        page_wait = Some((ecu, page + 1, pages, Instant::now()));
                                    } else {
                                        page_wait = None;
                                        let _ = events
                                            .send(BusEvent::Info("память ошибок прочитана".into()));
                                    }
                                }
                            }
                        }
                        Err(e) => {
                            if let Some(s) = snaps.as_deref_mut() {
                                s.rx_errors += 1;
                            }
                            let _ = events.send(BusEvent::Error(format!("кадр: {e}")));
                        }
                    }
                }
            }
            Err(ref e) if e.kind() == std::io::ErrorKind::TimedOut => {}
            Err(e) => {
                let _ = events.send(BusEvent::Error(format!("чтение: {e}")));
                return;
            }
        }

        // --- повтор отправки без эха ------------------------------------
        if let Some((bytes, at, tries)) = &pending {
            if at.elapsed() >= Duration::from_millis(50) {
                if *tries >= 3 {
                    pending = None;
                } else {
                    let _ = write_frame(port.as_mut(), bytes);
                    pending = Some((bytes.clone(), Instant::now(), tries + 1));
                }
            }
        }

        // --- страница памяти ошибок ------------------------------------
        if let Some((ecu, page, pages, at)) = page_wait {
            if at.elapsed() >= Duration::from_millis(120) {
                let f = commands::read_faults(ecu, page);
                let _ = events.send(BusEvent::Tx(f.to_hex()));
                let _ = write_frame(port.as_mut(), &f.encode());
                pending = Some((f.encode(), Instant::now(), 0));
                page_wait = Some((ecu, page, pages, Instant::now()));
            }
        }

        // --- регулярный опрос ------------------------------------------
        let now = Instant::now();
        if now >= next_poll {
            let f = commands::req_speed_rpm();
            let _ = write_frame(port.as_mut(), &f.encode());
            let _ = events.send(BusEvent::Tx(f.to_hex()));
            next_poll = now + Duration::from_millis(poll_ms.max(50) as u64);
        }
        if now >= next_coolant {
            let f = commands::req_coolant();
            let _ = write_frame(port.as_mut(), &f.encode());
            let _ = events.send(BusEvent::Tx(f.to_hex()));
            next_coolant = now + Duration::from_millis(2000);
        }
        if now >= next_lcm {
            let f = commands::lcm_status();
            let _ = write_frame(port.as_mut(), &f.encode());
            next_lcm = now + Duration::from_millis(1000);
        }
        if now >= next_obc {
            let f = commands::ObcValue::Temperature.request();
            let _ = write_frame(port.as_mut(), &f.encode());
            next_obc = now + Duration::from_millis(3000);
        }
    }
}

fn write_frame(port: &mut dyn crate::transport::Link, bytes: &[u8]) -> std::io::Result<()> {
    let mut rest = bytes;
    while !rest.is_empty() {
        match port.write(rest) {
            Ok(0) => return Err(std::io::ErrorKind::WriteZero.into()),
            Ok(n) => rest = &rest[n..],
            Err(e) if e.kind() == std::io::ErrorKind::Interrupted => {}
            Err(e) => return Err(e),
        }
    }
    port.flush()
}
