//! Оформление: палитра, шрифты, стиль egui.
//!
//! Тёмная «премиальная» тема: глубокий фон, стеклянные карточки, синий акцент
//! BMW и янтарный для предупреждений.

use egui::{
    Color32, CornerRadius, FontData, FontDefinitions, FontFamily, FontId, Stroke, TextStyle,
    Visuals,
};
use std::sync::Arc;

// --- Палитра ---------------------------------------------------------------

pub const BG_DEEP: Color32 = Color32::from_rgb(0x08, 0x0A, 0x0E);
pub const BG_PANEL: Color32 = Color32::from_rgb(0x0D, 0x10, 0x15);
pub const CARD: Color32 = Color32::from_rgb(0x14, 0x19, 0x21);
pub const CARD_HI: Color32 = Color32::from_rgb(0x1A, 0x21, 0x2B);
pub const STROKE: Color32 = Color32::from_rgb(0x23, 0x2B, 0x37);
pub const STROKE_HI: Color32 = Color32::from_rgb(0x30, 0x3B, 0x4A);
pub const TEXT: Color32 = Color32::from_rgb(0xE9, 0xEE, 0xF6);
pub const TEXT_DIM: Color32 = Color32::from_rgb(0x93, 0xA0, 0xB4);
pub const TEXT_FAINT: Color32 = Color32::from_rgb(0x5C, 0x68, 0x79);
pub const ACCENT: Color32 = Color32::from_rgb(0x3D, 0x8B, 0xFF);
pub const ACCENT_SOFT: Color32 = Color32::from_rgb(0x1B, 0x3B, 0x6B);
pub const AMBER: Color32 = Color32::from_rgb(0xFF, 0xB0, 0x20);
pub const GREEN: Color32 = Color32::from_rgb(0x37, 0xC7, 0x6B);
pub const RED: Color32 = Color32::from_rgb(0xFF, 0x4D, 0x42);
pub const ICE: Color32 = Color32::from_rgb(0x6E, 0xD3, 0xFF);

// --- Шрифты ----------------------------------------------------------------

pub const F_REGULAR: &str = "plex-regular";
pub const F_MEDIUM: &str = "plex-medium";
pub const F_SEMIBOLD: &str = "plex-semibold";
pub const F_BOLD: &str = "plex-bold";
pub const F_COND: &str = "plex-cond";

pub fn regular() -> FontFamily {
    FontFamily::Proportional
}
pub fn medium() -> FontFamily {
    FontFamily::Name("medium".into())
}
pub fn semibold() -> FontFamily {
    FontFamily::Name("semibold".into())
}
pub fn bold() -> FontFamily {
    FontFamily::Name("bold".into())
}
pub fn condensed() -> FontFamily {
    FontFamily::Name("cond".into())
}
pub fn mono() -> FontFamily {
    FontFamily::Monospace
}

/// Установить шрифты и стиль в контекст egui.
pub fn install(ctx: &egui::Context) {
    let mut fonts = FontDefinitions::default();

    fonts.font_data.insert(
        F_REGULAR.into(),
        Arc::new(FontData::from_static(include_bytes!(
            "../assets/fonts/PlexSans-Regular.ttf"
        ))),
    );
    fonts.font_data.insert(
        F_MEDIUM.into(),
        Arc::new(FontData::from_static(include_bytes!(
            "../assets/fonts/PlexSans-Medium.ttf"
        ))),
    );
    fonts.font_data.insert(
        F_SEMIBOLD.into(),
        Arc::new(FontData::from_static(include_bytes!(
            "../assets/fonts/PlexSans-SemiBold.ttf"
        ))),
    );
    fonts.font_data.insert(
        F_BOLD.into(),
        Arc::new(FontData::from_static(include_bytes!(
            "../assets/fonts/PlexSans-Bold.ttf"
        ))),
    );
    fonts.font_data.insert(
        F_COND.into(),
        Arc::new(FontData::from_static(include_bytes!(
            "../assets/fonts/PlexCond-SemiBold.ttf"
        ))),
    );

    // Proportional — обычный текст, с запасными шрифтами egui (эмодзи).
    if let Some(prop) = fonts.families.get_mut(&FontFamily::Proportional) {
        prop.insert(0, F_REGULAR.into());
    }
    let base: Vec<String> = fonts
        .families
        .get(&FontFamily::Proportional)
        .cloned()
        .unwrap_or_default();

    let mut medium = vec![F_MEDIUM.to_owned()];
    medium.extend(base.iter().cloned());
    fonts
        .families
        .insert(FontFamily::Name("medium".into()), medium);

    let mut semibold = vec![F_SEMIBOLD.to_owned()];
    semibold.extend(base.iter().cloned());
    fonts
        .families
        .insert(FontFamily::Name("semibold".into()), semibold);

    let mut bold = vec![F_BOLD.to_owned()];
    bold.extend(base.iter().cloned());
    fonts.families.insert(FontFamily::Name("bold".into()), bold);

    let mut cond = vec![F_COND.to_owned()];
    cond.extend(base.iter().cloned());
    fonts.families.insert(FontFamily::Name("cond".into()), cond);

    ctx.set_fonts(fonts);
    // Тему фиксируем сами: иначе egui-winit подхватывает светлую тему системы
    // и поля ввода (TextEdit берёт цвет из visuals.extreme_bg_color) становятся
    // белыми на тёмном интерфейсе.
    ctx.options_mut(|o| o.theme_preference = egui::ThemePreference::Dark);
    ctx.set_theme(egui::Theme::Dark);
    let s = style();
    ctx.set_style_of(egui::Theme::Dark, s.clone());
    ctx.set_style_of(egui::Theme::Light, s);
}

pub fn style() -> egui::Style {
    let mut style = (*egui::Context::default().style()).clone();

    style.text_styles = [
        (TextStyle::Small, FontId::new(12.5, regular())),
        (TextStyle::Body, FontId::new(14.5, regular())),
        (TextStyle::Button, FontId::new(14.5, medium())),
        (TextStyle::Heading, FontId::new(21.0, semibold())),
        (
            TextStyle::Name("h1".into()),
            FontId::new(30.0, semibold()),
        ),
        (
            TextStyle::Name("h2".into()),
            FontId::new(20.0, semibold()),
        ),
        (
            TextStyle::Name("label".into()),
            FontId::new(12.0, medium()),
        ),
        (
            TextStyle::Name("value".into()),
            FontId::new(26.0, condensed()),
        ),
        (
            TextStyle::Name("mono".into()),
            FontId::new(13.0, FontFamily::Monospace),
        ),
    ]
    .into();

    style.spacing.item_spacing = egui::vec2(10.0, 10.0);
    style.spacing.button_padding = egui::vec2(14.0, 8.0);
    style.spacing.interact_size = egui::vec2(40.0, 32.0);
    style.spacing.scroll.bar_width = 6.0;

    let mut v = Visuals::dark();
    v.panel_fill = BG_DEEP;
    v.window_fill = BG_PANEL;
    v.extreme_bg_color = Color32::from_rgb(0x0B, 0x0E, 0x13);
    v.faint_bg_color = CARD;
    v.code_bg_color = Color32::from_rgb(0x0B, 0x0E, 0x13);
    v.override_text_color = Some(TEXT);
    v.widgets.noninteractive.bg_fill = CARD;
    v.widgets.noninteractive.bg_stroke = Stroke::new(1.0, STROKE);
    v.widgets.noninteractive.fg_stroke = Stroke::new(1.0, TEXT_DIM);
    v.widgets.inactive.bg_fill = CARD_HI;
    v.widgets.inactive.weak_bg_fill = CARD_HI;
    v.widgets.inactive.bg_stroke = Stroke::new(1.0, STROKE);
    v.widgets.inactive.fg_stroke = Stroke::new(1.0, TEXT);
    v.widgets.hovered.bg_fill = Color32::from_rgb(0x22, 0x2C, 0x39);
    v.widgets.hovered.weak_bg_fill = Color32::from_rgb(0x22, 0x2C, 0x39);
    v.widgets.hovered.bg_stroke = Stroke::new(1.0, STROKE_HI);
    v.widgets.hovered.fg_stroke = Stroke::new(1.0, Color32::WHITE);
    v.widgets.active.bg_fill = ACCENT_SOFT;
    v.widgets.active.weak_bg_fill = ACCENT_SOFT;
    v.widgets.active.bg_stroke = Stroke::new(1.0, ACCENT);
    v.widgets.active.fg_stroke = Stroke::new(1.0, Color32::WHITE);
    v.widgets.open.bg_fill = CARD_HI;
    v.selection.bg_fill = ACCENT_SOFT;
    v.selection.stroke = Stroke::new(1.0, ACCENT);
    v.hyperlink_color = ACCENT;
    v.window_corner_radius = CornerRadius::same(14);
    v.menu_corner_radius = CornerRadius::same(10);
    v.window_shadow = egui::epaint::Shadow {
        offset: [0, 12],
        blur: 32,
        spread: 0,
        color: Color32::from_black_alpha(120),
    };
    v.popup_shadow = egui::epaint::Shadow {
        offset: [0, 8],
        blur: 24,
        spread: 0,
        color: Color32::from_black_alpha(110),
    };
    style.visuals = v;
    style
}
