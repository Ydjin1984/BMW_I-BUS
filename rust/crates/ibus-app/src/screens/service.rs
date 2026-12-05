//! Сервис: сведения об автомобиле, сбросы БК и настройка адаптера.
//!
//! Все кадры — из `ibus_core::adaption` (сверены с оригинальным приложением,
//! см. `docs/adaption-reset.md`). Приложение говорит с комбинацией приборов
//! (IKE, `0x80`) от адреса GT (`0x3B`).

use crate::app::{App, Dir};
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{vec2, Align, FontId, Layout, Ui};
use ibus_core::adaption;

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "Сервис",
        "Сведения об автомобиле, сбросы БК и настройки адаптера",
    );

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let lw = (avail * 0.5).max(400.0);
    let rw = avail - lw - gap;

    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw, 336.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("СВЕДЕНИЯ ОТ КОМБИНАЦИИ ПРИБОРОВ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(8.0);

            let info = app
                .bus
                .state
                .lock()
                .ok()
                .and_then(|s| s.service_info.clone());

            match &info {
                Some(i) => {
                    widgets::kv(ui, "До обслуживания", &format!("{} дн.", i.days));
                    widgets::kv(ui, "Остаток (литры)", &format!("{} л", i.liters));
                    widgets::kv(ui, "VIN (байты)", &hex_vin(&i.vin_bytes));
                }
                None => {
                    ui.label(
                        egui::RichText::new(
                            "Данных пока нет: нажмите «Запросить». Ответ приходит кадром 0x54.",
                        )
                        .font(FontId::new(12.0, regular()))
                        .color(TEXT_DIM),
                    );
                }
            }

            ui.add_space(10.0);
            ui.label(
                egui::RichText::new(widgets::spaced("ИНТЕРВАЛЫ (ЛОКАЛЬНО)"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(6.0);
            interval(ui, "Замена масла", app.car.service_km, 15_000.0);
            interval(ui, "Инспекция", app.car.inspection_km, 30_000.0);
            interval(ui, "Тормозная жидкость, дни", app.car.brake_days, 730.0);
        });

        widgets::card(ui, vec2(rw, 336.0), |ui| {
            ui.label(
                egui::RichText::new(widgets::spaced("СБРОСЫ БОРТОВОГО КОМПЬЮТЕРА"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(8.0);
            ui.horizontal(|ui| {
                if widgets::action(ui, "Расход 1", false).clicked() {
                    send(app, adaption::reset_consumption1(), "Расход 1 сброшен");
                }
                if widgets::action(ui, "Расход 2", false).clicked() {
                    send(app, adaption::reset_consumption2(), "Расход 2 сброшен");
                }
                if widgets::action(ui, "Средняя скорость", false).clicked() {
                    send(app, adaption::reset_avg_speed(), "Средняя скорость сброшена");
                }
            });
            ui.add_space(4.0);
            ui.label(
                egui::RichText::new(
                    "Кадры 3B 05 80 41 04/05/0A 10 — те же, что отправляет оригинальное \
                     приложение (o1.java:2941, 2964, 2996).",
                )
                .font(FontId::new(11.0, regular()))
                .color(TEXT_FAINT),
            );

            ui.add_space(10.0);
            ui.label(
                egui::RichText::new(widgets::spaced("СЕРВИСНЫЕ ЗАПРОСЫ"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(6.0);
            ui.horizontal(|ui| {
                if widgets::action(ui, "Запросить сведения", true).clicked() {
                    send(
                        app,
                        adaption::request_vehicle_data(),
                        "Запрос сведений отправлен",
                    );
                }
                if widgets::action(ui, "Лимит: вкл", false).clicked() {
                    send(app, adaption::limit_on(), "Лимит скорости включён");
                }
                if widgets::action(ui, "Лимит: выкл", false).clicked() {
                    send(app, adaption::limit_off(), "Лимит скорости выключен");
                }
            });

            ui.add_space(10.0);
            ui.label(
                egui::RichText::new(widgets::spaced("АДАПТАЦИЯ ОДОМЕТРА"))
                    .font(FontId::new(11.0, semibold()))
                    .color(TEXT_FAINT),
            );
            ui.add_space(4.0);
            ui.horizontal(|ui| {
                ui.add(
                    egui::Slider::new(&mut app.settings.mileage_adaption, 0..=255)
                        .text("км"),
                );
            });
            ui.label(
                egui::RichText::new(format!(
                    "Поправка отображения: −{} км (как в оригинале, o1.java:1499). \
                     Пробег в IKE не пишется.",
                    app.settings.mileage_adaption
                ))
                .font(FontId::new(11.0, regular()))
                .color(TEXT_FAINT),
            );
        });
    });

    ui.add_space(gap);

    widgets::card_auto(ui, |ui| {
        ui.label(
            egui::RichText::new(widgets::spaced("ЧЕГО ЧЕРЕЗ I-BUS СДЕЛАТЬ НЕЛЬЗЯ"))
                .font(FontId::new(11.0, semibold()))
                .color(TEXT_FAINT),
        );
        ui.add_space(6.0);
        ui.label(
            egui::RichText::new(
                "Сброс адаптаций АКПП (EGS) и двигателя (DME) — не команды I-Bus: \
                 для них нужен доступ к ЭБУ по диагностической линии (INPA/GT1, DS2). \
                 В оригинальном приложении таких кнопок тоже нет — разбор в \
                 docs/adaption-reset.md.",
            )
            .font(FontId::new(12.0, regular()))
            .color(TEXT_DIM),
        );
        ui.add_space(8.0);
        ui.horizontal(|ui| {
            widgets::pill(ui, "I-BUS: СБРОСЫ БК", GREEN);
            widgets::pill(ui, "АДАПТЕР V7: E1 / EE", ACCENT);
            widgets::pill(ui, "EGS/DME: НЕДОСТУПНО", AMBER);
        });
        ui.add_space(8.0);
        ui.horizontal(|ui| {
            if widgets::action(ui, "Сбросить счётчики V7", false).clicked() {
                send(
                    app,
                    adaption::resler_reset_statistics(),
                    "Счётчики адаптера сброшены",
                );
            }
        });
        ui.label(
            egui::RichText::new(
                "AB 03 AA E1 E3 уходит модулю Resler (адрес AA), а не в шину.",
            )
            .font(FontId::new(11.0, regular()))
            .color(TEXT_FAINT),
        );
    });
}

/// Отправить кадр: на шину, если подключены, иначе — в журнал как демо.
fn send(app: &mut App, frame: ibus_core::Frame, ok: &str) {
    let hex = frame.to_hex();
    if app.connected {
        app.bus.send(frame);
        app.push_log(Dir::Tx, hex);
        app.toast(ok);
    } else {
        app.push_log(Dir::Tx, format!("{hex} (демо)"));
        app.toast(format!("{ok} — демо-режим, кадр в журнал"));
    }
}

fn hex_vin(b: &[u8; 5]) -> String {
    b.iter()
        .map(|x| format!("{x:02X}"))
        .collect::<Vec<_>>()
        .join(" ")
}

fn interval(ui: &mut Ui, name: &str, used: f32, total: f32) {
    let left = (total - used).max(0.0);
    ui.horizontal(|ui| {
        ui.label(
            egui::RichText::new(name)
                .font(FontId::new(13.0, regular()))
                .color(TEXT),
        );
        ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
            ui.label(
                egui::RichText::new(format!("{left:.0}"))
                    .font(FontId::new(13.0, medium()))
                    .color(if left < total * 0.15 { AMBER } else { TEXT_DIM }),
            );
        });
    });
    let w = ui.available_width();
    let (rect, _) = ui.allocate_exact_size(vec2(w, 4.0), egui::Sense::hover());
    let p = ui.painter();
    p.rect_filled(rect, 2.0, STROKE);
    let mut fill = rect;
    fill.set_width(rect.width() * (used / total).clamp(0.0, 1.0));
    p.rect_filled(fill, 2.0, if left < total * 0.15 { AMBER } else { ACCENT });
    ui.add_space(4.0);
}
