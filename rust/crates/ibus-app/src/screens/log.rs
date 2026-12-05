//! Журнал обмена: кадры, события, экспорт.

use crate::app::{App, Dir};
use crate::screens::page_title;
use crate::theme::*;
use crate::widgets;
use egui::{Align, FontId, Layout, Ui, FontFamily};

#[derive(Default)]
pub struct LogFilter {
    pub tx: bool,
    pub rx: bool,
    pub info: bool,
}

pub fn show(app: &mut App, ui: &mut Ui) {
    page_title(
        ui,
        "Журнал",
        "Обмен по шине и события приложения",
    );

    ui.horizontal(|ui| {
        if widgets::action(ui, if app.log_paused { "Продолжить" } else { "Пауза" }, false).clicked()
        {
            app.log_paused = !app.log_paused;
        }
        if widgets::action(ui, "Очистить", false).clicked() {
            app.log.clear();
        }
        if widgets::action(ui, "Сохранить в файл", false).clicked() {
            let path = std::env::temp_dir().join("ibus-log.txt");
            let text: String = app
                .log
                .iter()
                .map(|l| format!("[{}] {:<4} {}\n", l.time, dir_str(l.dir), l.text))
                .collect();
            match std::fs::write(&path, text) {
                Ok(()) => app.toast(format!("Сохранено: {}", path.display())),
                Err(e) => app.toast(format!("Ошибка записи: {e}")),
            }
        }
        ui.add_space(6.0);
        widgets::pill(ui, &format!("{} СТРОК", app.log.len()), ACCENT);
        if app.log_paused {
            widgets::pill(ui, "ПАУЗА", AMBER);
        }
    });
    ui.add_space(10.0);

    widgets::card_auto(ui, |ui| {
        egui::ScrollArea::vertical()
            .id_salt("log")
            .auto_shrink([false, false])
            .max_height(520.0)
            .stick_to_bottom(true)
            .show(ui, |ui| {
                if app.log.is_empty() {
                    ui.label(
                        egui::RichText::new("Журнал пуст")
                            .font(FontId::new(12.5, regular()))
                            .color(TEXT_FAINT),
                    );
                }
                for line in &app.log {
                    let col = match line.dir {
                        Dir::Tx => ACCENT,
                        Dir::Rx => GREEN,
                        Dir::Info => TEXT_DIM,
                    };
                    ui.horizontal(|ui| {
                        ui.label(
                            egui::RichText::new(&line.time)
                                .font(FontId::new(11.5, FontFamily::Monospace))
                                .color(TEXT_FAINT),
                        );
                        ui.label(
                            egui::RichText::new(dir_str(line.dir))
                                .font(FontId::new(11.0, semibold()))
                                .color(col),
                        );
                        ui.label(
                            egui::RichText::new(&line.text)
                                .font(FontId::new(12.0, FontFamily::Monospace))
                                .color(TEXT),
                        );
                    });
                }
            });
    });

    ui.add_space(6.0);
    ui.horizontal(|ui| {
        ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
            ui.label(
                egui::RichText::new("hex · направление · время")
                    .font(FontId::new(11.0, regular()))
                    .color(TEXT_FAINT),
            );
        });
    });
}

fn dir_str(d: Dir) -> &'static str {
    match d {
        Dir::Tx => "TX",
        Dir::Rx => "RX",
        Dir::Info => "INFO",
    }
}
