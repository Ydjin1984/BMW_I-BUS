//! Настройки: интерфейс, язык, единицы, внешний вид.

use crate::app::App;
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{vec2, FontId, Ui};

#[derive(Debug, Clone, PartialEq)]
pub enum Lang {
    Ru,
    En,
    De,
}

impl Lang {
    pub fn label(&self) -> &'static str {
        match self {
            Lang::Ru => "Русский",
            Lang::En => "English",
            Lang::De => "Deutsch",
        }
    }
}

pub struct Settings {
    pub lang: Lang,
    pub units_metric: bool,
    pub show_fahrenheit: bool,
    pub port: String,
    pub baud: u32,
    pub flow_control: bool,
    pub poll_ms: u32,
    pub accent_warm: bool,
    pub ui_src: u8,
    pub ui_dst: u8,
    pub ui_cmd: u8,
    pub ui_data: String,
    pub ecus: Vec<crate::screens::diagnostics::EcuRow>,
    /// Поправка показаний одометра, км (0…255) — как `Key_MileageAdaption`.
    pub mileage_adaption: u8,
    /// Строка поиска по справочнику кодов ошибок.
    pub code_query: String,
}

impl Default for Settings {
    fn default() -> Self {
        Self {
            lang: Lang::Ru,
            units_metric: true,
            show_fahrenheit: false,
            port: String::new(),
            baud: 9600,
            flow_control: true,
            poll_ms: 500,
            accent_warm: false,
            ui_src: 0x3B,
            ui_dst: 0x80,
            ui_cmd: 0x41,
            ui_data: "0C 07".into(),
            ecus: Vec::new(),
            mileage_adaption: 0,
            code_query: String::new(),
        }
    }
}

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(ui, "Настройки", "Интерфейс, язык и поведение приложения");

    let avail = crate::widgets::content_width(ui);
    let gap = 14.0;
    let lw = (avail * 0.5).max(400.0);
    let rw = avail - lw - gap;

    ui.horizontal_top(|ui| {
        widgets::card(ui, vec2(lw, 336.0), |ui| {
            ui.label(section("ИНТЕРФЕЙС"));
            ui.add_space(6.0);

            ui.horizontal(|ui| {
                ui.label("Порт");
                let ports = list_ports();
                let current = if app.settings.port.is_empty() {
                    ports.first().cloned().unwrap_or_else(|| "—".into())
                } else {
                    app.settings.port.clone()
                };
                egui::ComboBox::from_id_salt("port")
                    .selected_text(current.clone())
                    .width(190.0)
                    .show_ui(ui, |ui| {
                        for p in &ports {
                            if ui.selectable_label(&current == p, p).clicked() {
                                app.settings.port = p.clone();
                            }
                        }
                    });
            });
            ui.horizontal(|ui| {
                ui.label("Скорость");
                egui::ComboBox::from_id_salt("baud")
                    .selected_text(app.settings.baud.to_string())
                    .show_ui(ui, |ui| {
                        for b in [9600u32, 19200, 38400, 57600, 115200] {
                            ui.selectable_value(&mut app.settings.baud, b, b.to_string());
                        }
                    });
            });
            ui.checkbox(&mut app.settings.flow_control, "Управление потоком RTS/CTS");
            ui.horizontal(|ui| {
                ui.label("Опрос, мс");
                ui.add(egui::DragValue::new(&mut app.settings.poll_ms).range(50..=2000));
            });
            ui.add_space(6.0);
            ui.horizontal(|ui| {
                if widgets::action(ui, "Подключиться", true).clicked() {
                    let port = if app.settings.port.is_empty() {
                        list_ports().first().cloned().unwrap_or_default()
                    } else {
                        app.settings.port.clone()
                    };
                    if port.is_empty() {
                        app.toast("COM-порт не найден — проверьте адаптер");
                    } else {
                        app.settings.port = port.clone();
                        app.bus.connect(
                            &port,
                            app.settings.baud,
                            app.settings.flow_control,
                            app.settings.poll_ms,
                        );
                        app.demo = false;
                        app.connected = true;
                        app.toast(format!(
                            "Порт {port} @ {} — шина запущена",
                            app.settings.baud
                        ));
                    }
                }
                if widgets::action(ui, "Отключиться", false).clicked() {
                    app.bus.disconnect();
                    app.connected = false;
                    app.iface = "шина остановлена".into();
                    app.toast("Шина остановлена");
                }
                if widgets::action(ui, "Демо-режим", false).clicked() {
                    app.bus.disconnect();
                    app.demo = true;
                    app.connected = false;
                    app.toast("Включён демонстрационный режим");
                }
            });
            ui.add_space(4.0);
            ui.label(
                egui::RichText::new(format!(
                    "Линия: {} · {} · опрос {} мс",
                    crate::transport::platform_hint(),
                    if app.settings.flow_control { "RTS/CTS" } else { "без потока" },
                    app.settings.poll_ms
                ))
                .font(FontId::new(11.0, regular()))
                .color(TEXT_FAINT),
            );
        });

        widgets::card(ui, vec2(rw, 336.0), |ui| {
            ui.label(section("ВИД И ЯЗЫК"));
            ui.add_space(6.0);
            ui.horizontal(|ui| {
                ui.label("Язык");
                egui::ComboBox::from_id_salt("lang")
                    .selected_text(app.settings.lang.label())
                    .show_ui(ui, |ui| {
                        ui.selectable_value(&mut app.settings.lang, Lang::Ru, "Русский");
                        ui.selectable_value(&mut app.settings.lang, Lang::En, "English");
                        ui.selectable_value(&mut app.settings.lang, Lang::De, "Deutsch");
                    });
            });
            ui.checkbox(&mut app.settings.units_metric, "Метрические единицы");
            ui.checkbox(&mut app.settings.show_fahrenheit, "Дублировать температуру в °F");
            ui.checkbox(&mut app.settings.accent_warm, "Тёплый акцент (янтарный)");
            ui.add_space(8.0);
            ui.label(
                egui::RichText::new("Интерфейс по умолчанию — русский; остальные языки подключаются в i18n.")
                    .font(FontId::new(11.5, regular()))
                    .color(TEXT_FAINT),
            );
        });
    });

    ui.add_space(gap);

    widgets::card_auto(ui, |ui| {
        ui.label(section("О ПРИЛОЖЕНИИ"));
        ui.add_space(4.0);
        ui.label(
            egui::RichText::new(
                "I-BUS RE — независимая реализация клиента шины I-Bus для BMW. \
                 Протокол восстановлен из I-BUS App 2.2.1.4: кадр [src][len][dst][cmd][data][xor], \
                 9600 8E1, подтверждение эхом, до трёх повторов через 50 мс.",
            )
            .font(FontId::new(12.0, regular()))
            .color(TEXT_DIM),
        );
    });
}

fn list_ports() -> Vec<String> {
    crate::transport::ports()
}

fn section(s: &str) -> egui::RichText {
    egui::RichText::new(widgets::spaced(s))
        .font(FontId::new(11.0, semibold()))
        .color(TEXT_FAINT)
}
