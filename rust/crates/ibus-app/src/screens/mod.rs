//! Экраны приложения.

pub mod data;
pub mod diagnostics;
pub mod log;
pub mod overview;
pub mod service;
pub mod settings;
pub mod sport;

use egui::Ui;

/// Разделы бокового меню.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Screen {
    Overview,
    Data,
    Diagnostics,
    Service,
    Sport,
    Settings,
    Log,
}

/// Общая шапка экрана: заголовок + подпись.
pub fn page_title(ui: &mut Ui, title: &str, subtitle: &str) {
    ui.add_space(4.0);
    ui.label(
        egui::RichText::new(title)
            .font(egui::FontId::new(26.0, crate::theme::semibold()))
            .color(crate::theme::TEXT),
    );
    ui.label(
        egui::RichText::new(subtitle)
            .font(egui::FontId::new(12.5, crate::theme::regular()))
            .color(crate::theme::TEXT_DIM),
    );
    ui.add_space(10.0);
}
