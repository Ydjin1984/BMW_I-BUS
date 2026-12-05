//! Переиспользуемые элементы интерфейса: карточки, приборы, плашки, иконки.
//!
//! Всё рисуется вручную (egui::Painter), чтобы вид не зависел от системных
//! виджетов и одинаково выглядел на Windows, Linux и Android.

use crate::theme::*;
use egui::{
    pos2, vec2, Align2, Color32, CornerRadius, FontId, Rect, Response, Sense, Shape, Stroke,
    StrokeKind, Ui, UiBuilder,
};

/// Прямоугольная карточка с фоном, рамкой и внутренними отступами.
pub fn card(ui: &mut Ui, size: egui::Vec2, add: impl FnOnce(&mut Ui)) -> Response {
    let (rect, resp) = ui.allocate_exact_size(size, Sense::hover());
    paint_card(ui, rect, CARD, STROKE);
    let inner = rect.shrink2(vec2(18.0, 16.0));
    ui.scope_builder(
        UiBuilder::new()
            .max_rect(inner)
            .layout(egui::Layout::top_down(egui::Align::Min)),
        add,
    );
    // Возвращаем курсор ровно за карточку: содержимое могло «уехать».
    ui.advance_cursor_after_rect(rect);
    resp
}

/// Карточка переменной высоты: сама измеряет содержимое.
pub fn card_auto(ui: &mut Ui, add: impl FnOnce(&mut Ui)) -> Response {
    let frame = egui::Frame::NONE
        .fill(CARD)
        .stroke(Stroke::new(1.0, STROKE))
        .corner_radius(CornerRadius::same(16))
        .inner_margin(egui::Margin::symmetric(18, 16));
    frame.show(ui, add).response
}

fn paint_card(ui: &Ui, rect: Rect, fill: Color32, stroke: Color32) {
    let p = ui.painter();
    p.rect_filled(rect, CornerRadius::same(16), fill);
    p.rect_stroke(
        rect,
        CornerRadius::same(16),
        Stroke::new(1.0, stroke),
        StrokeKind::Inside,
    );
    // тонкий блик сверху — «стеклянный» эффект
    let top = Rect::from_min_max(
        rect.left_top() + vec2(18.0, 1.0),
        pos2(rect.right() - 18.0, rect.top() + 1.5),
    );
    p.rect_filled(top, CornerRadius::same(1), stroke.gamma_multiply(1.4));
}

/// Заголовок раздела: мелкая надпись капсом с разрядкой.
pub fn section_title(ui: &mut Ui, text: &str) {
    ui.add_space(2.0);
    ui.label(
        egui::RichText::new(spaced(text))
            .font(FontId::new(11.5, semibold()))
            .color(TEXT_FAINT),
    );
    ui.add_space(4.0);
}

/// Разрядка букв (egui не умеет letter-spacing, поэтому вставляем тонкие пробелы).
pub fn spaced(s: &str) -> String {
    let mut out = String::with_capacity(s.len() * 2);
    for (i, ch) in s.chars().enumerate() {
        if i > 0 {
            out.push('\u{2009}');
        }
        out.push(ch);
    }
    out
}

/// Компактная подпись «ключ — значение».
pub fn kv(ui: &mut Ui, key: &str, value: &str) {
    ui.horizontal(|ui| {
        ui.label(
            egui::RichText::new(key)
                .font(FontId::new(12.5, regular()))
                .color(TEXT_DIM),
        );
        ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
            ui.label(
                egui::RichText::new(value)
                    .font(FontId::new(13.5, medium()))
                    .color(TEXT),
            );
        });
    });
}

/// Плашка-статус (pill).
pub fn pill(ui: &mut Ui, text: &str, color: Color32) -> Response {
    let font = FontId::new(12.0, semibold());
    let galley = ui.painter().layout_no_wrap(
        text.to_owned(),
        font.clone(),
        color,
    );
    let size = galley.size() + vec2(18.0, 7.0);
    let (rect, resp) = ui.allocate_exact_size(size, Sense::hover());
    let p = ui.painter();
    p.rect_filled(rect, CornerRadius::same(9), color.gamma_multiply(0.14));
    p.rect_stroke(
        rect,
        CornerRadius::same(9),
        Stroke::new(1.0, color.gamma_multiply(0.5)),
        StrokeKind::Inside,
    );
    p.galley(
        rect.center() - galley.size() / 2.0,
        galley,
        color,
    );
    resp
}

/// Плитка «значение + подпись» для сетки показателей.
pub fn stat_tile(ui: &mut Ui, size: egui::Vec2, label: &str, value: &str, unit: &str, accent: Color32) {
    let (rect, _) = ui.allocate_exact_size(size, Sense::hover());
    paint_card(ui, rect, CARD, STROKE);
    let p = ui.painter();
    p.text(
        rect.left_top() + vec2(16.0, 14.0),
        Align2::LEFT_TOP,
        spaced(label),
        FontId::new(10.5, semibold()),
        TEXT_FAINT,
    );
    p.text(
        rect.left_bottom() + vec2(16.0, -14.0),
        Align2::LEFT_BOTTOM,
        value,
        FontId::new(30.0, condensed()),
        if accent == Color32::TRANSPARENT { TEXT } else { accent },
    );
    if !unit.is_empty() {
        let vw = p
            .layout_no_wrap(value.to_owned(), FontId::new(30.0, condensed()), TEXT)
            .size()
            .x;
        p.text(
            rect.left_bottom() + vec2(20.0 + vw, -17.0),
            Align2::LEFT_BOTTOM,
            unit,
            FontId::new(13.0, medium()),
            TEXT_DIM,
        );
    }
}

/// Круговой прибор со шкалой, стрелкой и числом внутри.
pub struct GaugeStyle {
    pub accent: Color32,
    pub start_deg: f32,
    pub sweep_deg: f32,
    pub ticks: usize,
    pub show_needle: bool,
    pub track: Color32,
}

impl Default for GaugeStyle {
    fn default() -> Self {
        Self {
            accent: ACCENT,
            start_deg: 135.0,
            sweep_deg: 270.0,
            ticks: 20,
            show_needle: true,
            track: STROKE,
        }
    }
}

#[allow(clippy::too_many_arguments)]
pub fn gauge(
    ui: &mut Ui,
    size: f32,
    frac: f32,
    value: &str,
    unit: &str,
    title: &str,
    style: GaugeStyle,
) -> Response {
    let (rect, resp) = ui.allocate_exact_size(vec2(size, size), Sense::hover());
    let c = rect.center();
    let r = size * 0.5 - 10.0;
    let p = ui.painter().clone();
    let frac = frac.clamp(0.0, 1.0);

    let a = |t: f32| -> f32 {
        (style.start_deg + style.sweep_deg * t).to_radians()
    };
    let pt = |t: f32, rad: f32| -> egui::Pos2 {
        let ang = a(t);
        pos2(c.x + rad * ang.cos(), c.y + rad * ang.sin())
    };
    let arc = |p: &egui::Painter, from: f32, to: f32, rad: f32, stroke: Stroke| {
        let n = 96;
        let pts: Vec<egui::Pos2> = (0..=n)
            .map(|i| {
                let t = from + (to - from) * (i as f32 / n as f32);
                pt(t, rad)
            })
            .collect();
        p.add(Shape::line(pts, stroke));
    };

    // дорожка
    arc(&p, 0.0, 1.0, r, Stroke::new(10.0, style.track));
    // подсветка значения
    if frac > 0.001 {
        arc(
            &p,
            0.0,
            frac,
            r,
            Stroke::new(18.0, style.accent.gamma_multiply(0.18)),
        );
        arc(&p, 0.0, frac, r, Stroke::new(10.0, style.accent));
    }
    // деления
    for i in 0..=style.ticks {
        let t = i as f32 / style.ticks as f32;
        let long = i % 5 == 0;
        let inner = r - if long { 22.0 } else { 16.0 };
        let outer = r - 14.0;
        let col = if t <= frac {
            TEXT_DIM
        } else {
            TEXT_FAINT.gamma_multiply(0.7)
        };
        p.line_segment(
            [pt(t, inner), pt(t, outer)],
            Stroke::new(if long { 2.0 } else { 1.0 }, col),
        );
    }
    if style.show_needle {
        let tip = pt(frac, r - 34.0);
        p.line_segment([c, tip], Stroke::new(3.0, TEXT));
        p.circle_filled(c, 7.0, CARD);
        p.circle_stroke(c, 7.0, Stroke::new(2.0, style.accent));
        p.circle_filled(c, 3.0, style.accent);
    }

    p.text(
        pos2(c.x, c.y - size * 0.43),
        Align2::CENTER_CENTER,
        title,
        FontId::new(10.5, semibold()),
        TEXT_FAINT,
    );
    // Число и единица — НИЖЕ ступицы стрелки.
    //
    // Раньше число центрировалось на c.y + 10 при кегле size*0.24: при size=210
    // это 50 px, верх глифов оказывался на c.y − 23, то есть ровно на оси
    // стрелки (круг радиусом 7), и цифры рисовались поверх ступицы.
    // Теперь центр числа — c.y + 0.20*size, кегль 0.19*size: верх глифов
    // начинается примерно на c.y + 0.075*size, ниже ступицы с зазором.
    // Единица уходит ещё ниже, в свободный нижний сектор шкалы
    // (он не занят ни дугой, ни делениями: разрыв 45°…135°).
    p.text(
        pos2(c.x, c.y + size * 0.20),
        Align2::CENTER_CENTER,
        value,
        FontId::new(size * 0.19, condensed()),
        TEXT,
    );
    p.text(
        pos2(c.x, c.y + size * 0.36),
        Align2::CENTER_CENTER,
        unit,
        FontId::new(11.0, medium()),
        TEXT_FAINT,
    );
    resp
}

/// Горизонтальный мини-график.
pub fn sparkline(ui: &mut Ui, size: egui::Vec2, data: &[f32], color: Color32) {
    sparkline_range(ui, size, data, color, None);
}

/// Мини-график с фиксированным диапазоном по вертикали.
pub fn sparkline_range(
    ui: &mut Ui,
    size: egui::Vec2,
    data: &[f32],
    color: Color32,
    range: Option<(f32, f32)>,
) {
    let (rect, _) = ui.allocate_exact_size(size, Sense::hover());
    if data.len() < 2 {
        return;
    }
    let p = ui.painter();
    let (min, max) = range.unwrap_or_else(|| {
        (
            data.iter().cloned().fold(f32::INFINITY, f32::min),
            data.iter().cloned().fold(f32::NEG_INFINITY, f32::max),
        )
    });
    let span = (max - min).max(1e-3);
    let pts: Vec<egui::Pos2> = data
        .iter()
        .enumerate()
        .map(|(i, v)| {
            let x = rect.left() + rect.width() * (i as f32 / (data.len() - 1) as f32);
            let y = rect.bottom() - rect.height() * ((v - min) / span);
            pos2(x, y)
        })
        .collect();
    p.add(Shape::line(pts.clone(), Stroke::new(1.8, color)));
    let mut area = pts;
    area.push(rect.right_bottom());
    area.push(rect.left_bottom());
    p.add(Shape::convex_polygon(
        area,
        color.gamma_multiply(0.10),
        Stroke::NONE,
    ));
}

/// Кнопка-действие в стиле интерфейса: акцентная или обычная.
pub fn action(ui: &mut Ui, text: &str, accent: bool) -> Response {
    let font = FontId::new(14.0, semibold());
    let galley = ui
        .painter()
        .layout_no_wrap(text.to_owned(), font, TEXT);
    let size = galley.size() + vec2(30.0, 18.0);
    let (rect, resp) = ui.allocate_exact_size(size, Sense::click());
    let hovered = resp.hovered();
    let p = ui.painter();
    let (fill, stroke, col) = if accent {
        (
            ACCENT.gamma_multiply(if hovered { 1.0 } else { 0.85 }),
            ACCENT,
            Color32::WHITE,
        )
    } else {
        (
            if hovered { CARD_HI } else { CARD },
            if hovered { STROKE_HI } else { STROKE },
            TEXT,
        )
    };
    p.rect_filled(rect, CornerRadius::same(11), fill);
    p.rect_stroke(
        rect,
        CornerRadius::same(11),
        Stroke::new(1.0, stroke),
        StrokeKind::Inside,
    );
    p.galley(rect.center() - galley.size() / 2.0, galley, col);
    resp
}

/// Ширина рабочей области: окно минус боковая панель и поля.
pub fn content_width(ui: &Ui) -> f32 {
    (ui.ctx().screen_rect().width() - 84.0 - 52.0).max(600.0)
}