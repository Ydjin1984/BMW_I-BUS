//! Живые данные и «эксперт»: отправка произвольного кадра.

use crate::app::{App, Dir};
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{vec2, FontId, Ui, FontFamily};
use ibus_core::{addr, Frame};

#[derive(Default)]
pub struct DataState {
    pub hex: String,
    pub src: u8,
    pub dst: u8,
    pub cmd: u8,
}

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "Данные",
        "Показатели с шины и ручная отправка кадров",
    );

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let lw = (avail * 0.55).max(420.0);
    let rw = avail - lw - gap;

    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw, 392.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("ЗНАЧЕНИЯ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(4.0);
            egui::Grid::new("live")
                .num_columns(3)
                .spacing([16.0, 8.0])
                .striped(true)
                .show(ui, |ui| {
                    ui.label(hdr("ПАРАМЕТР"));
                    ui.label(hdr("ЗНАЧЕНИЕ"));
                    ui.label(hdr("ИСТОЧНИК"));
                    ui.end_row();
                    let rows: [(&str, String, u8); 12] = [
                        ("Скорость", format!("{:.0} км/ч", app.car.speed), 0x80),
                        ("Обороты", format!("{:.0} об/мин", app.car.rpm), 0x80),
                        ("Охлаждающая", format!("{:.1} °C", app.car.coolant), 0x80),
                        ("Масло", format!("{:.1} °C", app.car.oil), 0x80),
                        ("Впуск", format!("{:.1} °C", app.car.intake), 0x80),
                        ("Снаружи", format!("{:.1} °C", app.car.outside), 0x80),
                        ("В салоне", format!("{:.1} °C", app.car.inside), 0x5B),
                        ("Расход", format!("{:.1} л/100", app.car.consumption), 0x80),
                        ("Запас хода", format!("{:.0} км", app.car.range_km), 0x80),
                        ("Топливо", format!("{:.1} л", app.car.fuel_l), 0x80),
                        ("Напряжение", format!("{:.1} В", app.car.voltage), 0x80),
                        ("Пробег", format!("{:.0} км", app.car.odo), 0x80),
                    ];
                    for (name, val, src) in rows {
                        ui.label(egui::RichText::new(name).font(FontId::new(13.0, regular())));
                        ui.label(
                            egui::RichText::new(val)
                                .font(FontId::new(13.5, medium()))
                                .color(TEXT),
                        );
                        ui.label(
                            egui::RichText::new(format!("{:02X} {}", src, addr::name(src)))
                                .font(FontId::new(11.0, FontFamily::Monospace))
                                .color(TEXT_FAINT),
                        );
                        ui.end_row();
                    }
                });
        });

        widgets::card(ui, vec2(rw, 392.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("ЭКСПЕРТ · ОТПРАВКА КАДРА"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(6.0);
            ui.label(
                egui::RichText::new("Введите данные в hex, кадр соберётся сам: контрольная сумма и длина считаются автоматически.")
                    .font(FontId::new(12.0, regular()))
                    .color(TEXT_DIM),
            );
            ui.add_space(8.0);
            egui::Grid::new("expert")
                .num_columns(2)
                .spacing([10.0, 6.0])
                .show(ui, |ui| {
                    ui.label("Источник");
                    ui.add(egui::DragValue::new(&mut app.settings.ui_src).range(0..=255));
                    ui.end_row();
                    ui.label("Получатель");
                    ui.add(egui::DragValue::new(&mut app.settings.ui_dst).range(0..=255));
                    ui.end_row();
                    ui.label("Команда");
                    ui.add(egui::DragValue::new(&mut app.settings.ui_cmd).range(0..=255));
                    ui.end_row();
                    ui.label("Данные");
                    ui.add(
                        egui::TextEdit::singleline(&mut app.settings.ui_data)
                            .hint_text("0C 07"),
                    );
                    ui.end_row();
                });
            ui.add_space(8.0);
            let parsed = parse_hex(&app.settings.ui_data);
            let preview = Frame::new(
                app.settings.ui_src,
                app.settings.ui_dst,
                app.settings.ui_cmd,
                parsed.clone(),
            );
            ui.label(
                egui::RichText::new(preview.to_hex())
                    .font(FontId::new(12.5, FontFamily::Monospace))
                    .color(ACCENT),
            );
            ui.add_space(6.0);
            if widgets::action(ui, "Отправить", true).clicked() {
                if app.connected {
                    app.bus.send(preview);
                    app.toast(format!(
                        "В шину: {} → {}",
                        addr::name(app.settings.ui_src),
                        addr::name(app.settings.ui_dst)
                    ));
                } else {
                    app.push_log(Dir::Tx, preview.to_hex());
                    app.toast(format!(
                        "Демо-режим: кадр только в журнал ({} → {})",
                        addr::name(app.settings.ui_src),
                        addr::name(app.settings.ui_dst)
                    ));
                }
            }
        });
    });
}

fn hdr(s: &str) -> egui::RichText {
    egui::RichText::new(widgets::spaced(s))
        .font(FontId::new(10.0, semibold()))
        .color(TEXT_FAINT)
}

fn parse_hex(s: &str) -> Vec<u8> {
    s.split(|c: char| c == ' ' || c == ',' || c == '-')
        .filter(|p| !p.is_empty())
        .filter_map(|p| u8::from_str_radix(p.trim_start_matches("0x"), 16).ok())
        .collect()
}
