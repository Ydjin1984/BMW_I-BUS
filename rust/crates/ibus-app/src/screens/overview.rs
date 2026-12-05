//! Главный экран: приборы и ключевые показатели.

use crate::app::App;
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets::{self, gauge, GaugeStyle};
use egui::{vec2, Align, Color32, FontId, Layout, Ui};

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "Обзор",
        "Состояние автомобиля в реальном времени",
    );

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let left_w = (avail * 0.44).max(420.0);
    let mid_w = (avail * 0.26).max(240.0);
    let right_w = avail - left_w - mid_w - gap * 2.0;

    // Высота верхнего ряда считается, а не берётся на глаз:
    //   32 — поля карточки (16 сверху + 16 снизу),
    //   23 — шапка (плашка передачи выше подписи), 10 — item_spacing,
    //  210 — прибор, 10 — item_spacing, 48 — нижняя полоса.
    // Итого 333. Было 330 «на глаз», а фактическое содержимое выходило за
    // нижнюю границу: полоса РАСХОД/ЗАПАС/БОРТСЕТЬ/ТОПЛИВО съезжала вниз,
    // а в карточке «Двигатель» обрезался последний показатель.
    const ROW1_H: f32 = 352.0;

    ui.horizontal_top(|ui| {
        // --- Приборы -------------------------------------------------------
        widgets::card(ui, vec2(left_w, ROW1_H), |ui| {
            ui.horizontal(|ui| {
                ui.label(
                    egui::RichText::new(cm("ПРИБОРЫ"))
                        .font(FontId::new(11.0, semibold()))
                        .color(TEXT_FAINT),
                );
                ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                    widgets::pill(ui, &app.car.gear.clone(), ACCENT);
                });
            });
            let g = 210.0;
            ui.horizontal_top(|ui| {
                gauge(
                    ui,
                    g,
                    app.car.speed / 240.0,
                    &format!("{:.0}", app.car.speed),
                    "км/ч",
                    "СКОРОСТЬ",
                    GaugeStyle {
                        accent: ACCENT,
                        ticks: 24,
                        ..Default::default()
                    },
                );
                ui.add_space(6.0);
                gauge(
                    ui,
                    g,
                    app.car.rpm / 7000.0,
                    &format!("{:.0}", app.car.rpm),
                    "об/мин",
                    "ОБОРОТЫ",
                    GaugeStyle {
                        accent: AMBER,
                        start_deg: 140.0,
                        sweep_deg: 260.0,
                        ticks: 28,
                        show_needle: true,
                        ..Default::default()
                    },
                );
            });
            // нижняя полоса внутри карточки приборов
            ui.add_space(6.0);
            ui.horizontal(|ui| {
                let values = [
                    ("РАСХОД", format!("{:.1}", app.car.consumption), "л/100"),
                    ("ЗАПАС", format!("{:.0}", app.car.range_km), "км"),
                    ("БОРТСЕТЬ", format!("{:.1}", app.car.voltage), "В"),
                    ("ТОПЛИВО", format!("{:.0}", app.car.fuel_l), "л"),
                ];
                // Ширина колонки — с учётом item_spacing между ними: четыре
                // колонки по available/4 плюс три зазора по 10 px давали строку
                // на 30 px шире карточки, и «ТОПЛИВО» уезжало за правый край.
                let cols = values.len() as f32;
                let gapx = ui.spacing().item_spacing.x;
                let w = ((ui.available_width() - gapx * (cols - 1.0)) / cols).max(0.0);
                for (label, value, unit) in values {
                    ui.allocate_ui_with_layout(
                        vec2(w, 48.0),
                        Layout::top_down(Align::Min),
                        |ui| {
                            ui.label(
                                egui::RichText::new(widgets::spaced(label))
                                    .font(FontId::new(9.5, semibold()))
                                    .color(TEXT_FAINT),
                            );
                            ui.horizontal(|ui| {
                                ui.label(
                                    egui::RichText::new(value)
                                        .font(FontId::new(19.0, condensed()))
                                        .color(TEXT),
                                );
                                ui.label(
                                    egui::RichText::new(unit)
                                        .font(FontId::new(10.5, medium()))
                                        .color(TEXT_FAINT),
                                );
                            });
                        },
                    );
                }
            });
        });

        // --- Двигатель -----------------------------------------------------
        widgets::card(ui, vec2(mid_w, ROW1_H), |ui| {
            library_header(ui, "ДВИГАТЕЛЬ");
            bar(ui, "Охлаждающая", app.car.coolant, 120.0, ACCENT, "°C");
            bar(ui, "Масло", app.car.oil, 150.0, AMBER, "°C");
            bar(ui, "Впуск", app.car.intake, 80.0, ICE, "°C");
            // Три строки «ключ — значение» занимают 3*18 + 2*10 = 74 px.
            // Остаток высоты отдаём распорке: карточка выше своего содержимого,
            // и без неё весь пустой низ собирался под последней строкой.
            let rest = ui.available_height() - 74.0 - 6.0;
            if rest > 0.0 {
                ui.add_space(rest);
            }
            ui.add_space(6.0);
            widgets::kv(ui, "Напряжение", &format!("{:.1} В", app.car.voltage));
            widgets::kv(ui, "На улице", &format!("{:.1} °C", app.car.outside));
            widgets::kv(ui, "В салоне", &format!("{:.1} °C", app.car.inside));
        });

        // --- Поездка -------------------------------------------------------
        widgets::card(ui, vec2(right_w, ROW1_H), |ui| {
            library_header(ui, "ПОЕЗДКА");
            big_value(ui, &format!("{:.0}", app.car.range_km), "км запаса");
            ui.add_space(6.0);
            fuel_bar(ui, app.car.fuel_l / 70.0, &format!("{:.1} л", app.car.fuel_l));
            // Четыре строки kv занимают 4*18 + 3*10 = 102 px — их прижимаем к низу.
            let rest = ui.available_height() - 102.0 - 10.0;
            if rest > 0.0 {
                ui.add_space(rest);
            }
            ui.add_space(10.0);
            widgets::kv(ui, "Расход", &format!("{:.1} л/100", app.car.consumption));
            widgets::kv(ui, "Средний", &format!("{:.1} л/100", app.car.consumption_avg));
            widgets::kv(ui, "Пробег", &format_groups(app.car.odo));
            widgets::kv(ui, "Поездка", &format!("{:.1} км", app.car.trip_km));
        });
    });

    ui.add_space(gap);

    // --- Полоса плиток -----------------------------------------------------
    let tiles = 4;
    let tw = (avail - gap * (tiles as f32 - 1.0)) / tiles as f32;
    ui.horizontal(|ui| {
        widgets::stat_tile(
            ui,
            vec2(tw, 104.0),
            "На улице",
            &format!("{:.1}", app.car.outside),
            "°C",
            Color32::TRANSPARENT,
        );
        widgets::stat_tile(
            ui,
            vec2(tw, 104.0),
            "Охлаждающая",
            &format!("{:.0}", app.car.coolant),
            "°C",
            if app.car.coolant > 105.0 { RED } else { Color32::TRANSPARENT },
        );
        widgets::stat_tile(
            ui,
            vec2(tw, 104.0),
            "Напряжение",
            &format!("{:.1}", app.car.voltage),
            "В",
            if app.car.voltage < 12.0 { AMBER } else { Color32::TRANSPARENT },
        );
        widgets::stat_tile(
            ui,
            vec2(tw, 104.0),
            "Пробег",
            &format_groups(app.car.odo),
            "км",
            Color32::TRANSPARENT,
        );
    });

    ui.add_space(gap);

    // --- График и быстрые действия ----------------------------------------
    let gw = (avail * 0.58).max(420.0);
    let aw = avail - gw - gap;
    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(gw, 176.0), |ui| {
            library_header(ui, "СКОРОСТЬ · 2 МИНУТЫ");
            let data = app.car.speed_history.clone();
            widgets::sparkline(ui, vec2(ui.available_width(), 108.0), &data, ACCENT);
        });
        widgets::card(ui, vec2(aw, 176.0), |ui| {
            library_header(ui, "БЫСТРЫЕ ДЕЙСТВИЯ");
            ui.horizontal_wrapped(|ui| {
                if widgets::action(ui, "Тест 0–100", true).clicked() {
                    app.screen = crate::screens::Screen::Sport;
                }
                if widgets::action(ui, "Память ошибок", false).clicked() {
                    app.screen = crate::screens::Screen::Diagnostics;
                }
                if widgets::action(ui, "Сервис", false).clicked() {
                    app.screen = crate::screens::Screen::Service;
                }
                if widgets::action(ui, "Журнал", false).clicked() {
                    app.screen = crate::screens::Screen::Log;
                }
            });
            ui.add_space(8.0);
            ui.label(
                egui::RichText::new("Данные обновляются по шине I-Bus 9600 бит/с")
                    .font(FontId::new(11.5, regular()))
                    .color(TEXT_FAINT),
            );
        });
    });
}

fn library_header(ui: &mut Ui, text: &str) {
    ui.label(
        egui::RichText::new(cm(text))
            .font(FontId::new(11.0, semibold()))
            .color(TEXT_FAINT),
    );
    ui.add_space(6.0);
}

fn big_value(ui: &mut Ui, value: &str, caption: &str) {
    ui.horizontal(|ui| {
        ui.label(
            egui::RichText::new(value)
                .font(FontId::new(44.0, condensed()))
                .color(TEXT),
        );
        ui.add_space(2.0);
        ui.vertical(|ui| {
            ui.add_space(14.0);
            ui.label(
                egui::RichText::new(caption)
                    .font(FontId::new(11.5, medium()))
                    .color(TEXT_DIM),
            );
        });
    });
}

fn bar(ui: &mut Ui, label: &str, value: f32, max: f32, color: Color32, unit: &str) {
    ui.horizontal(|ui| {
        ui.label(
            egui::RichText::new(label)
                .font(FontId::new(12.0, regular()))
                .color(TEXT_DIM),
        );
        ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
            ui.label(
                egui::RichText::new(format!("{value:.0} {unit}"))
                    .font(FontId::new(12.5, medium()))
                    .color(TEXT),
            );
        });
    });
    let w = ui.available_width();
    let (rect, _) = ui.allocate_exact_size(vec2(w, 5.0), egui::Sense::hover());
    let p = ui.painter();
    p.rect_filled(rect, 3.0, STROKE);
    let frac = (value / max).clamp(0.0, 1.0);
    let mut fill = rect;
    fill.set_width(rect.width() * frac);
    p.rect_filled(fill, 3.0, color);
    ui.add_space(2.0);
}

fn fuel_bar(ui: &mut Ui, frac: f32, label: &str) {
    let w = ui.available_width();
    let (rect, _) = ui.allocate_exact_size(vec2(w, 10.0), egui::Sense::hover());
    let p = ui.painter();
    p.rect_filled(rect, 5.0, STROKE);
    let mut fill = rect;
    fill.set_width(rect.width() * frac.clamp(0.0, 1.0));
    let col = if frac < 0.15 { RED } else { GREEN };
    p.rect_filled(fill, 5.0, col);
    p.text(
        rect.center(),
        egui::Align2::CENTER_CENTER,
        label,
        FontId::new(9.5, medium()),
        Color32::WHITE,
    );
}

/// Разряды через пробел: 284 512.
pub fn format_groups(v: u32) -> String {
    let s = v.to_string();
    let mut out = String::new();
    for (i, ch) in s.chars().enumerate() {
        if i > 0 && (s.len() - i) % 3 == 0 {
            out.push(' ');
        }
        out.push(ch);
    }
    out
}

/// «Капс» с разрядкой.
fn cm(s: &str) -> String {
    widgets::spaced(s)
}
