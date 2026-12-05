//! Память ошибок: чтение и стирание по блокам управления.

use crate::app::{App, Dir};
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{vec2, Align, FontId, Layout, Ui, FontFamily};

#[derive(Clone)]
pub struct Fault {
    pub code: String,
    pub text: String,
    pub count: u8,
    pub active: bool,
}

#[derive(Clone)]
pub struct EcuRow {
    pub name: &'static str,
    pub addr: u8,
    pub faults: Vec<Fault>,
    pub read: bool,
}

/// Известные ЭБУ и число страниц памяти ошибок (из `l.smali:199-271`).
pub const KNOWN_ECUS: &[(&str, u8, u8)] = &[
    ("GM", 0x00, 5),
    ("IHKA", 0x5B, 10),
    ("LCM/LSZ", 0xD0, 12),
    ("PDC", 0x60, 2),
    ("DSP", 0x6A, 1),
    ("DME/DDE", 0x12, 5),
    ("EGS", 0x32, 5),
    ("IKE", 0x80, 5),
];

/// Собрать строки экрана из состояния шины.
pub fn rows_from_snapshot(s: &ibus_core::Snapshot) -> Vec<EcuRow> {
    KNOWN_ECUS
        .iter()
        .map(|(name, addr, _)| {
            let faults = s
                .faults
                .iter()
                .filter(|f| f.ecu == *addr)
                .map(|f| Fault {
                    code: format!("0x{}", f.code_hex()),
                    text: String::new(),
                    count: f.count,
                    active: f.status & 0x20 == 0,
                })
                .collect::<Vec<_>>();
            EcuRow {
                name,
                addr: *addr,
                read: s.present.contains(addr) || !faults.is_empty(),
                faults,
            }
        })
        .collect()
}

/// Текст неисправности из базы: ищем по адресу ЭБУ и младшему байту кода.
///
/// База (`ibus_core::codes`) — однобайтовые коды из оригинального приложения,
/// поэтому старший байт диагностического кадра отбрасывается.
pub fn dtc_text(addr: u8, code: &str) -> Option<&'static str> {
    let hex = code.trim_start_matches("0x");
    let tail = &hex[hex.len().saturating_sub(2)..];
    let byte = u8::from_str_radix(tail, 16).ok()?;
    ibus_core::codes::CODES
        .iter()
        .find(|d| d.addr == addr && d.dec == byte)
        .map(|d| d.ru)
}


pub fn demo_ecus() -> Vec<EcuRow> {
    vec![
        EcuRow {
            name: "DME/DDE",
            addr: 0x12,
            read: true,
            faults: vec![Fault {
                code: "0x0121".into(),
                text: "Датчик температуры охлаждающей жидкости".into(),
                count: 3,
                active: false,
            }],
        },
        EcuRow {
            name: "IKE",
            addr: 0x80,
            read: true,
            faults: vec![],
        },
        EcuRow {
            name: "IHKA",
            addr: 0x5B,
            read: true,
            faults: vec![Fault {
                code: "0x0014".into(),
                text: "Задний вентилятор, обрыв".into(),
                count: 1,
                active: true,
            }],
        },
        EcuRow {
            name: "LCM/LSZ",
            addr: 0xD0,
            read: true,
            faults: vec![],
        },
        EcuRow {
            name: "GM",
            addr: 0x00,
            read: true,
            faults: vec![],
        },
        EcuRow {
            name: "PDC",
            addr: 0x60,
            read: false,
            faults: vec![],
        },
        EcuRow {
            name: "EGS",
            addr: 0x32,
            read: false,
            faults: vec![],
        },
        EcuRow {
            name: "EWS",
            addr: 0x44,
            read: false,
            faults: vec![],
        },
    ]
}

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "Память ошибок",
        "Чтение и стирание кодов неисправностей по ЭБУ",
    );

    // Подключённая шина сама наполняет таблицу: разбор идёт из общего снимка.
    if app.connected {
        let snap = app.bus.state.lock().ok().map(|g| g.clone());
        if let Some(s) = snap {
            let rows = rows_from_snapshot(&s);
            if rows.iter().any(|r| r.read) {
                app.settings.ecus = rows;
            }
        }
    } else if app.settings.ecus.is_empty() {
        app.settings.ecus = demo_ecus();
    }

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let lw = (avail * 0.42).max(360.0);
    let rw = avail - lw - gap;

    let total: usize = app.settings.ecus.iter().map(|e| e.faults.len()).sum();
    let active: usize = app
        .settings
        .ecus
        .iter()
        .flat_map(|e| &e.faults)
        .filter(|f| f.active)
        .count();

    ui.horizontal(|ui| {
        if widgets::action(ui, "Прочитать все", true).clicked() {
            if app.demo {
                for e in app.settings.ecus.iter_mut() {
                    e.read = true;
                }
                app.push_log(Dir::Info, "Чтение памяти ошибок всех ЭБУ (демо)");
                app.toast("Память ошибок прочитана (демо)");
            } else {
                for (_, addr, pages) in KNOWN_ECUS {
                    app.bus.read_faults(*addr, *pages);
                }
                app.push_log(Dir::Info, "Чтение памяти ошибок всех ЭБУ");
                app.toast("Чтение памяти ошибок запущено");
            }
        }
        if widgets::action(ui, "Стереть все", false).clicked() {
            if app.demo {
                for e in app.settings.ecus.iter_mut() {
                    e.faults.clear();
                }
                app.push_log(Dir::Info, "Стирание памяти ошибок всех ЭБУ (демо)");
                app.toast("Коды неисправностей стёрты (демо)");
            } else {
                for (_, addr, pages) in KNOWN_ECUS {
                    app.bus.erase_faults(*addr, *pages);
                }
                app.push_log(Dir::Info, "Стирание памяти ошибок всех ЭБУ");
                app.toast("Стирание памяти ошибок запущено");
            }
        }
        ui.add_space(8.0);
        widgets::pill(ui, &format!("{total} КОДОВ"), if total > 0 { AMBER } else { GREEN });
        if active > 0 {
            widgets::pill(ui, &format!("{active} АКТИВНЫХ"), RED);
        }
    });
    ui.add_space(gap);

    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw, 420.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("БЛОКИ УПРАВЛЕНИЯ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(4.0);
            egui::ScrollArea::vertical()
                .id_salt("faults_left")
                .show(ui, |ui| {
                for ecu in &app.settings.ecus {
                    ui.horizontal(|ui| {
                        let col = if !ecu.read {
                            TEXT_FAINT
                        } else if ecu.faults.iter().any(|f| f.active) {
                            RED
                        } else if ecu.faults.is_empty() {
                            GREEN
                        } else {
                            AMBER
                        };
                        let (r, _) = ui.allocate_exact_size(vec2(8.0, 8.0), egui::Sense::hover());
                        ui.painter().circle_filled(r.center(), 3.5, col);
                        ui.label(
                            egui::RichText::new(ecu.name).font(FontId::new(13.5, medium())),
                        );
                        ui.label(
                            egui::RichText::new(format!("{:02X}", ecu.addr))
                                .font(FontId::new(11.0, FontFamily::Monospace))
                                .color(TEXT_FAINT),
                        );
                        ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                            let txt = if !ecu.read {
                                "—".to_string()
                            } else {
                                ecu.faults.len().to_string()
                            };
                            ui.label(
                                egui::RichText::new(txt)
                                    .font(FontId::new(13.0, condensed()))
                                    .color(if ecu.faults.is_empty() { TEXT_FAINT } else { TEXT }),
                            );
                        });
                    });
                }
            });
        });

        widgets::card(ui, vec2(rw, 420.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("КОДЫ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(4.0);
            egui::ScrollArea::vertical()
                .id_salt("faults_right")
                .show(ui, |ui| {
                let mut any = false;
                for ecu in &app.settings.ecus {
                    for f in &ecu.faults {
                        any = true;
                        ui.horizontal_top(|ui| {
                            widgets::pill(
                                ui,
                                if f.active { "АКТИВНА" } else { "СПОРАДИЧ." },
                                if f.active { RED } else { AMBER },
                            );
                            ui.vertical(|ui| {
                                ui.horizontal(|ui| {
                                    ui.label(
                                        egui::RichText::new(&f.code)
                                            .font(FontId::new(13.0, FontFamily::Monospace))
                                            .color(TEXT),
                                    );
                                    ui.label(
                                        egui::RichText::new(ecu.name)
                                            .font(FontId::new(11.0, medium()))
                                            .color(TEXT_FAINT),
                                    );
                                    ui.label(
                                        egui::RichText::new(format!("×{}", f.count))
                                            .font(FontId::new(11.0, regular()))
                                            .color(TEXT_FAINT),
                                    );
                                });
                                ui.label(
                                    egui::RichText::new(
                                        dtc_text(ecu.addr, &f.code).unwrap_or(&f.text),
                                    )
                                    .font(FontId::new(12.5, regular()))
                                    .color(TEXT_DIM),
                                );
                            });
                        });
                        ui.add_space(2.0);
                    }
                }
                if !any {
                    ui.add_space(20.0);
                    ui.label(
                        egui::RichText::new("Ошибок нет")
                            .font(FontId::new(14.0, medium()))
                            .color(GREEN),
                    );
                }
            });
        });
    });

    ui.add_space(gap);

    // Справочник кодов: 1545 записей из оригинального приложения
    // (`ibus_core::codes`, источник — docs/diagnostics-codes.md).
    widgets::card_auto(ui, |ui| {
        ui.horizontal(|ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("СПРАВОЧНИК КОДОВ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            widgets::pill(
                ui,
                &format!("{} КОДОВ", ibus_core::codes::count()),
                ACCENT,
            );
            ui.add_space(8.0);
            ui.add(
                egui::TextEdit::singleline(&mut app.settings.code_query)
                    .hint_text("0x21, PDC/0x01, «замыкание»")
                    .desired_width(280.0),
            );
        });
        ui.add_space(6.0);

        let query = app.settings.code_query.trim().to_string();
        if query.is_empty() {
            ui.label(
                egui::RichText::new(
                    "Блоки: GM, IHKA/IHKR, LCM/LSZ, PDC, DSP. Ключ — блок/вариант/код.",
                )
                .font(FontId::new(12.0, regular()))
                .color(TEXT_DIM),
            );
            return;
        }
        let hits = ibus_core::codes::search(&query);
        if hits.is_empty() {
            ui.label(
                egui::RichText::new("Ничего не найдено")
                    .font(FontId::new(12.5, medium()))
                    .color(AMBER),
            );
            return;
        }
        ui.label(
            egui::RichText::new(format!("Найдено: {}", hits.len()))
                .font(FontId::new(11.5, regular()))
                .color(TEXT_FAINT),
        );
        egui::ScrollArea::vertical()
            .id_salt("codes_ref")
            .max_height(240.0)
            .show(ui, |ui| {
                for d in hits.iter().take(120) {
                    ui.horizontal_top(|ui| {
                        ui.label(
                            egui::RichText::new(d.code)
                                .font(FontId::new(12.0, FontFamily::Monospace))
                                .color(ACCENT),
                        );
                        ui.vertical(|ui| {
                            ui.label(
                                egui::RichText::new(d.ru)
                                    .font(FontId::new(12.0, regular()))
                                    .color(TEXT),
                            );
                            ui.label(
                                egui::RichText::new(d.de)
                                    .font(FontId::new(11.0, regular()))
                                    .color(TEXT_FAINT),
                            );
                        });
                    });
                    ui.add_space(2.0);
                }
            });
    });
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn dtc_text_uses_real_database() {
        // 0x14 в IHKA — потенциометр вентилятора (docs/diagnostics-codes.md).
        let t = dtc_text(0x5B, "0x0014").expect("код IHKA 0x14 должен быть в базе");
        assert!(!t.is_empty());
        // Для DME/DDE (0x12) базы в оригинале нет — текста тоже нет.
        assert!(dtc_text(0x12, "0x0121").is_none());
        // Мусорный код не должен падать.
        assert!(dtc_text(0x5B, "0x").is_none());
        assert!(dtc_text(0x5B, "не hex").is_none());
    }

    #[test]
    fn demo_rows_have_codes() {
        let rows = demo_ecus();
        assert!(!rows.is_empty());
        assert!(rows.iter().any(|r| !r.faults.is_empty()));
        assert!(ibus_core::codes::count() > 1000);
    }
}
