//! Спорт-режим: измерение разгона 0–100 км/ч и сплиты.

use crate::app::App;
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{vec2, Align, Color32, FontId, Layout, Ui, FontFamily};

#[derive(Debug, Clone, Default)]
pub struct SportState {
    pub armed: bool,
    pub running: bool,
    pub finished: bool,
    pub t: f32,
    pub result: Option<f32>,
    pub best: Option<f32>,
    pub splits: Vec<(u32, f32)>,
    pub history: Vec<Option<f32>>,
    pub last_speed: f32,
    pub peak: f32,
}

impl SportState {
    pub fn arm(&mut self) {
        self.armed = true;
        self.running = false;
        self.finished = false;
        self.t = 0.0;
        self.result = None;
        self.splits.clear();
        self.peak = 0.0;
    }

    pub fn reset(&mut self) {
        *self = SportState {
            best: self.best,
            history: self.history.clone(),
            ..Default::default()
        };
    }

    /// Обновление по текущей скорости (км/ч).
    pub fn demo_tick(&mut self, speed: f32, dt: f32) {
        if !self.armed || self.finished {
            return;
        }
        if !self.running {
            if speed >= 1.0 {
                self.running = true;
                self.t = 0.0;
            } else {
                return;
            }
        }
        self.t += dt;
        self.peak = self.peak.max(speed);
        for mark in [30u32, 50, 60, 80, 100, 120, 150, 180, 200] {
            if speed >= mark as f32 && !self.splits.iter().any(|(m, _)| *m == mark) {
                self.splits.push((mark, self.t));
            }
        }
        if speed >= 100.0 && self.result.is_none() {
            self.result = Some(self.t);
            self.best = Some(self.best.map_or(self.t, |b| b.min(self.t)));
            self.history.push(Some(self.t));
            if self.history.len() > 12 {
                self.history.remove(0);
            }
            self.finished = true;
            self.running = false;
        }
        if speed < 0.5 && self.t > 3.0 {
            self.finished = true;
            self.running = false;
        }
    }
}

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "0–100",
        "Замер разгона по скорости из комбинации приборов",
    );

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let lw = (avail * 0.5).max(360.0);
    let rw = avail - lw - gap;

    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw, 300.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("ЗАМЕР"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(8.0);
            let t = app.sport.result.unwrap_or(app.sport.t);
            let text = format!("{:.2}", t);
            ui.label(
                egui::RichText::new(text)
                    .font(FontId::new(86.0, condensed()))
                    .color(if app.sport.result.is_some() { GREEN } else { TEXT }),
            );
            ui.label(
                egui::RichText::new(if app.sport.result.is_some() {
                    "секунд до 100 км/ч"
                } else if app.sport.running {
                    "идёт замер…"
                } else {
                    "ожидание старта"
                })
                .font(FontId::new(12.0, medium()))
                .color(TEXT_DIM),
            );
            ui.add_space(10.0);
            ui.horizontal(|ui| {
                if widgets::action(ui, if app.sport.armed { "Сбросить" } else { "Взвести" }, true)
                    .clicked()
                {
                    if app.sport.armed {
                        app.sport.reset();
                    } else {
                        app.sport.arm();
                    }
                }
                if widgets::action(ui, "В демо", false).clicked() {
                    app.demo = true;
                    app.sport.arm();
                }
            });
            if let Some(b) = app.sport.best {
                ui.add_space(6.0);
                ui.label(
                    egui::RichText::new(format!("лучшее: {b:.2} с"))
                        .font(FontId::new(12.0, medium()))
                        .color(AMBER),
                );
            }
        });

        widgets::card(ui, vec2(rw, 300.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("СПЛИТЫ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(6.0);
            egui::Grid::new("splits")
                .num_columns(3)
                .spacing([18.0, 7.0])
                .show(ui, |ui| {
                    ui.label(hdr("скорость"));
                    ui.label(hdr("время"));
                    ui.label(hdr("Δ"));
                    ui.end_row();
                    let mut prev: Option<f32> = None;
                    for (mark, t) in &app.sport.splits {
                        ui.label(
                            egui::RichText::new(format!("{mark} км/ч"))
                                .font(FontId::new(13.5, medium())),
                        );
                        ui.label(
                            egui::RichText::new(format!("{t:.2}"))
                                .font(FontId::new(13.5, FontFamily::Monospace)),
                        );
                        let d = prev.map(|p| t - p);
                        ui.label(
                            egui::RichText::new(d.map(|d| format!("+{d:.2}")).unwrap_or_default())
                                .font(FontId::new(12.5, regular()))
                                .color(TEXT_DIM),
                        );
                        ui.end_row();
                        prev = Some(*t);
                    }
                });
        });
    });

    ui.add_space(gap);
    let lw2 = (avail * 0.5).max(360.0);
    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw2, 180.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("ИСТОРИЯ ЗАМЕРОВ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(8.0);
            if app.sport.history.is_empty() {
                ui.label(
                    egui::RichText::new("Пока нет замеров")
                        .font(FontId::new(12.5, regular()))
                        .color(TEXT_FAINT),
                );
            } else {
                for (i, h) in app.sport.history.iter().rev().take(6).enumerate() {
                    if let Some(v) = h {
                        ui.horizontal(|ui| {
                            ui.label(
                                egui::RichText::new(format!("#{}", app.sport.history.len() - i))
                                    .font(FontId::new(12.0, medium()))
                                    .color(TEXT_FAINT),
                            );
                            ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                                ui.label(
                                    egui::RichText::new(format!("{v:.2} с"))
                                        .font(FontId::new(16.0, condensed()))
                                        .color(TEXT),
                                );
                            });
                        });
                    }
                }
            }
        });
        let rw2 = avail - lw2 - gap;
        widgets::card(ui, vec2(rw2, 180.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("КАК ЭТО РАБОТАЕТ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(6.0);
            for line in [
                "Скорость берётся из кадра IKE (0x80) — тот же источник, что у стрелки.",
                "Старт фиксируется при выходе из 1 км/ч, финиш — на 100 км/ч.",
                "Замер не требует GPS и работает без интернета.",
            ] {
                ui.horizontal_top(|ui| {
                    let (r, _) = ui.allocate_exact_size(vec2(6.0, 6.0), egui::Sense::hover());
                    ui.painter()
                        .circle_filled(r.center(), 2.5, ACCENT);
                    ui.label(
                        egui::RichText::new(line)
                            .font(FontId::new(12.0, regular()))
                            .color(TEXT_DIM),
                    );
                });
            }
        });
    });

    let _ = Color32::TRANSPARENT;
    let _ = FontFamily::Proportional;
}

fn hdr(s: &str) -> egui::RichText {
    egui::RichText::new(widgets::spaced(s))
        .font(FontId::new(10.0, semibold()))
        .color(TEXT_FAINT)
}
