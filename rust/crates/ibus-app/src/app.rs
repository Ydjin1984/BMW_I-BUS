//! Оболочка приложения: боковая панель, шапка, состояние, навигация.

use crate::screens;
use crate::screens::Screen;
use crate::theme::*;
use crate::widgets::{self, spaced};
use egui::{
    pos2, vec2, Align, Align2, Color32, CornerRadius, FontFamily, FontId, Layout, Rect, Sense,
    Stroke, StrokeKind, Ui,
};

/// Модель «автомобиля» — то, что показываем. Заполняется либо из шины,
/// либо демонстратором.
#[derive(Debug, Clone)]
pub struct CarState {
    pub speed: f32,
    pub rpm: f32,
    pub gear: String,
    pub coolant: f32,
    pub oil: f32,
    pub intake: f32,
    pub outside: f32,
    pub inside: f32,
    pub fuel_l: f32,
    pub range_km: f32,
    pub consumption: f32,
    pub consumption_avg: f32,
    pub odo: u32,
    pub trip_km: f32,
    pub voltage: f32,
    pub speed_history: Vec<f32>,
    pub vin: String,
    pub model: String,
    /// Пробег с последней замены масла, км.
    pub service_km: f32,
    /// Пробег с последней инспекции, км.
    pub inspection_km: f32,
    /// Дней с замены тормозной жидкости.
    pub brake_days: f32,
}

impl Default for CarState {
    fn default() -> Self {
        Self {
            speed: 0.0,
            rpm: 0.0,
            gear: "P".into(),
            coolant: 20.0,
            oil: 20.0,
            intake: 20.0,
            outside: 6.5,
            inside: 21.0,
            fuel_l: 42.0,
            range_km: 512.0,
            consumption: 0.0,
            consumption_avg: 9.4,
            odo: 284_512,
            trip_km: 0.0,
            voltage: 12.2,
            speed_history: vec![0.0; 120],
            vin: "WBADT41090GX00000".into(),
            model: "E39 530d".into(),
            service_km: 7_400.0,
            inspection_km: 11_200.0,
            brake_days: 320.0,
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct LogLine {
    pub time: String,
    pub dir: Dir,
    pub text: String,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Dir {
    Tx,
    Rx,
    Info,
}

pub struct App {
    pub screen: Screen,
    pub car: CarState,
    pub demo: bool,
    pub connected: bool,
    pub iface: String,
    pub log: Vec<LogLine>,
    pub log_paused: bool,
    pub toast: Option<(String, f64)>,
    pub start: std::time::Instant,
    /// Экран спорта: измерение 0–100.
    pub sport: screens::sport::SportState,
    pub settings: screens::settings::Settings,
    /// Шина: COM-порт, кадры, состояние.
    pub bus: crate::bus::BusLink,
    /// Заставка при запуске: логотип, затем интерфейс.
    pub splash: crate::splash::Splash,
}

impl Default for App {
    fn default() -> Self {
        Self {
            screen: screen_from_env(),
            car: CarState::default(),
            demo: true,
            connected: false,
            iface: "поиск интерфейса…".into(),
            log: Vec::new(),
            log_paused: false,
            toast: None,
            start: std::time::Instant::now(),
            sport: Default::default(),
            settings: Default::default(),
            bus: crate::bus::BusLink::offline(),
            splash: Default::default(),
        }
    }
}

impl App {
    pub fn toast(&mut self, msg: impl Into<String>) {
        self.toast = Some((msg.into(), 2.6));
    }

    pub fn push_log(&mut self, dir: Dir, text: impl Into<String>) {
        if self.log_paused {
            return;
        }
        let t = self.start.elapsed().as_secs_f32();
        let mm = (t / 60.0) as u32;
        let ss = t % 60.0;
        self.log.push(LogLine {
            time: format!("{mm:02}:{ss:05.2}"),
            dir,
            text: text.into(),
        });
        if self.log.len() > 3000 {
            self.log.drain(..1000);
        }
    }

    /// Забрать события шины в журнал.
    fn pump_bus(&mut self) {
        let mut drained = Vec::new();
        while let Ok(ev) = self.bus.events.try_recv() {
            drained.push(ev);
            if drained.len() > 300 {
                break;
            }
        }
        for ev in drained {
            match ev {
                crate::bus::BusEvent::Tx(s) => self.push_log(Dir::Tx, s),
                crate::bus::BusEvent::Rx(s) => self.push_log(Dir::Rx, s),
                crate::bus::BusEvent::Info(s) => {
                    self.push_log(Dir::Info, s.clone());
                    if !s.is_empty() {
                        self.toast(s);
                    }
                }
                crate::bus::BusEvent::Error(s) => {
                    self.push_log(Dir::Info, format!("ошибка: {s}"));
                    self.toast(format!("Ошибка шины: {s}"));
                }
            }
        }
    }

    /// Перенести состояние из шины в модель интерфейса.
    fn sync_from_bus(&mut self, dt: f32) {
        let snap = self.bus.state.lock().ok().map(|g| g.clone());
        let Some(s) = snap else { return };
        if let Some(v) = s.speed_kmh {
            self.car.speed = v as f32;
        }
        if let Some(v) = s.rpm {
            self.car.rpm = v as f32;
        }
        if let Some(v) = s.coolant_c {
            self.car.coolant = v;
        }
        if let Some(v) = s.voltage {
            self.car.voltage = v;
        }
        if let Some(g) = s.gear {
            self.car.gear = g.to_string();
        }
        self.car.trip_km += self.car.speed * dt / 3600.0;
        if self.car.speed_history.len() >= 120 {
            self.car.speed_history.remove(0);
        }
        self.car.speed_history.push(self.car.speed);
        self.sport.demo_tick(self.car.speed, dt);
        if self.connected {
            self.iface = format!(
                "{} · {} кадров · {} ошибок",
                self.bus.port_name, s.rx_frames, s.rx_errors
            );
        }
    }

    /// Демонстрационные данные (без автомобиля).
    fn tick_demo(&mut self, dt: f32) {
        let t = self.start.elapsed().as_secs_f32();
        let cycle = (t / 24.0).sin() * 0.5 + 0.5;
        let target = 30.0 + 110.0 * cycle;
        self.car.speed += (target - self.car.speed) * (dt * 0.9).min(1.0);
        let gear_i = match self.car.speed {
            s if s < 1.0 => 0,
            s if s < 25.0 => 1,
            s if s < 45.0 => 2,
            s if s < 70.0 => 3,
            s if s < 100.0 => 4,
            _ => 5,
        };
        self.car.gear = ["P", "1", "2", "3", "4", "5"][gear_i].to_string();
        let rpm_target = if gear_i == 0 {
            750.0
        } else {
            900.0 + (self.car.speed % 30.0) * 120.0
        };
        self.car.rpm += (rpm_target - self.car.rpm) * (dt * 3.0).min(1.0);
        self.car.coolant += (92.0 - self.car.coolant) * (dt * 0.08).min(1.0);
        self.car.oil += (98.0 - self.car.oil) * (dt * 0.06).min(1.0);
        self.car.intake += (28.0 - self.car.intake) * (dt * 0.2).min(1.0);
        self.car.voltage += (13.9 - self.car.voltage) * (dt * 0.5).min(1.0);
        self.car.consumption = 6.0 + (self.car.speed / 18.0) + (self.car.rpm / 3500.0);
        self.car.range_km = self.car.fuel_l * 11.8;
        self.car.trip_km += self.car.speed * dt / 3600.0 * 20.0;
        if self.car.speed_history.len() >= 120 {
            self.car.speed_history.remove(0);
        }
        self.car.speed_history.push(self.car.speed);
        self.sport.demo_tick(self.car.speed, dt);
    }
}

impl eframe::App for App {
    /// Фон окна до первого кадра: без него окно мигает белым перед заставкой.
    fn clear_color(&self, _visuals: &egui::Visuals) -> [f32; 4] {
        egui::Rgba::from(BG_DEEP).to_array()
    }

    fn update(&mut self, ctx: &egui::Context, _frame: &mut eframe::Frame) {
        // Сначала — заставка с логотипом, интерфейс строится после неё.
        if self.splash.show(ctx) {
            return;
        }
        let real_dt = ctx.input(|i| i.stable_dt).min(0.1);
        self.pump_bus();
        if self.demo {
            self.tick_demo(real_dt);
        } else {
            self.sync_from_bus(real_dt);
        }
        if let Some((_, ttl)) = &mut self.toast {
            *ttl -= real_dt as f64;
            if *ttl <= 0.0 {
                self.toast = None;
            }
        }

        self.header(ctx);
        self.rail(ctx);
        egui::CentralPanel::default()
            .frame(egui::Frame::NONE.fill(BG_DEEP).inner_margin(egui::Margin {
                left: 26,
                right: 26,
                top: 12,
                bottom: 18,
            }))
            .show(ctx, |ui| {
                egui::ScrollArea::vertical()
                    .auto_shrink([false, false])
                    .show(ui, |ui| match self.screen {
                        Screen::Overview => screens::overview::show(self, ui),
                        Screen::Data => screens::data::show(self, ui),
                        Screen::Diagnostics => screens::diagnostics::show(self, ui),
                        Screen::Service => screens::service::show(self, ui),
                        Screen::Sport => screens::sport::show(self, ui),
                        Screen::Settings => screens::settings::show(self, ui),
                        Screen::Log => screens::log::show(self, ui),
                    });
            });

        self.toast_layer(ctx);
        ctx.request_repaint_after(std::time::Duration::from_millis(if self.demo {
            16
        } else {
            60
        }));
    }
}

impl App {
    /// Верхняя строка: имя, статус связи, модель, VIN, время.
    fn header(&mut self, ctx: &egui::Context) {
        egui::TopBottomPanel::top("header")
            .exact_height(64.0)
            .frame(
                egui::Frame::NONE
                    .fill(BG_PANEL)
                    .inner_margin(egui::Margin::symmetric(24, 10)),
            )
            .show(ctx, |ui| {
                ui.horizontal_centered(|ui| {
                    let (r, _) = ui.allocate_exact_size(vec2(34.0, 34.0), Sense::hover());
                    let p = ui.painter();
                    p.rect_filled(r, CornerRadius::same(9), ACCENT_SOFT);
                    p.rect_stroke(
                        r,
                        CornerRadius::same(9),
                        Stroke::new(1.0, ACCENT),
                        StrokeKind::Inside,
                    );
                    p.text(
                        r.center(),
                        Align2::CENTER_CENTER,
                        "I",
                        FontId::new(19.0, bold()),
                        ACCENT,
                    );
                    ui.add_space(2.0);
                    ui.vertical(|ui| {
                        ui.add_space(2.0);
                        ui.label(egui::RichText::new("I-BUS").font(FontId::new(17.0, semibold())));
                        ui.label(
                            egui::RichText::new(spaced("ДИАГНОСТИКА · КОМФОРТ"))
                                .font(FontId::new(9.5, medium()))
                                .color(TEXT_FAINT),
                        );
                    });
                    ui.add_space(16.0);
                    if self.connected {
                        widgets::pill(ui, "● V7 · 9600", GREEN);
                    } else {
                        widgets::pill(ui, "○ НЕТ СВЯЗИ", TEXT_FAINT);
                    }
                    ui.add_space(4.0);
                    if self.demo {
                        widgets::pill(ui, "ДЕМО", AMBER);
                    }

                    // Правая часть шапки — рисуем вручную, чтобы ничего не
                    // наезжало друг на друга при любой ширине окна.
                    let full = ui.max_rect();
                    let y = full.center().y;
                    let p = ui.painter();

                    let mut x = full.right();
                    x = right_text(p, x, y, &chrono_like_now(), FontId::new(22.0, condensed()), TEXT);

                    x -= 18.0;
                    let vin_font = FontId::new(10.0, FontFamily::Monospace);
                    let temp_font = FontId::new(13.0, medium());
                    let temp = format!("{:.1} °C", self.car.outside);
                    let tw = p
                        .layout_no_wrap(temp.clone(), temp_font.clone(), TEXT_DIM)
                        .size()
                        .x;
                    let vw = p
                        .layout_no_wrap(self.car.vin.clone(), vin_font.clone(), TEXT_FAINT)
                        .size()
                        .x;
                    let w = tw.max(vw);
                    p.text(pos2(x, y - 9.0), Align2::RIGHT_CENTER, temp, temp_font, TEXT_DIM);
                    p.text(
                        pos2(x, y + 9.0),
                        Align2::RIGHT_CENTER,
                        &self.car.vin,
                        vin_font,
                        TEXT_FAINT,
                    );
                    x -= w + 20.0;

                    let model = format!("{} · {} км", self.car.model, groups(self.car.odo));
                    let _ = right_text(p, x, y, &model, FontId::new(13.0, medium()), TEXT_DIM);
                });
            });
    }
    /// Вертикальная панель разделов.
    fn rail(&mut self, ctx: &egui::Context) {
        egui::SidePanel::left("rail")
            .exact_width(84.0)
            .resizable(false)
            .frame(
                egui::Frame::NONE
                    .fill(BG_PANEL)
                    .inner_margin(egui::Margin::symmetric(10, 14)),
            )
            .show(ctx, |ui| {
                let items = [
                    (Screen::Overview, "Обзор"),
                    (Screen::Data, "Данные"),
                    (Screen::Diagnostics, "Ошибки"),
                    (Screen::Service, "Сервис"),
                    (Screen::Sport, "0–100"),
                    (Screen::Settings, "Настройки"),
                    (Screen::Log, "Журнал"),
                ];
                for (screen, label) in items {
                    self.rail_item(ui, screen, label);
                    ui.add_space(4.0);
                }
                ui.with_layout(Layout::bottom_up(Align::Center), |ui| {
                    ui.add_space(2.0);
                    ui.label(
                        egui::RichText::new("v0.1")
                            .font(FontId::new(10.0, medium()))
                            .color(TEXT_FAINT),
                    );
                });
            });
    }

    fn rail_item(&mut self, ui: &mut Ui, screen: Screen, label: &str) {
        let active = self.screen == screen;
        let (rect, resp) = ui.allocate_exact_size(vec2(64.0, 62.0), Sense::click());
        let p = ui.painter();
        if active {
            p.rect_filled(rect, CornerRadius::same(13), ACCENT_SOFT);
            p.rect_stroke(
                rect,
                CornerRadius::same(13),
                Stroke::new(1.0, ACCENT.gamma_multiply(0.75)),
                StrokeKind::Inside,
            );
        } else if resp.hovered() {
            p.rect_filled(rect, CornerRadius::same(13), CARD);
        }
        let col = if active {
            ACCENT
        } else if resp.hovered() {
            TEXT
        } else {
            TEXT_DIM
        };
        let ir = Rect::from_center_size(pos2(rect.center().x, rect.top() + 24.0), vec2(24.0, 24.0));
        draw_icon(p, ir, screen, col);
        p.text(
            pos2(rect.center().x, rect.bottom() - 12.0),
            Align2::CENTER_BOTTOM,
            label,
            FontId::new(10.0, if active { semibold() } else { medium() }),
            col,
        );
        if resp.clicked() {
            self.screen = screen;
        }
    }

    fn toast_layer(&mut self, ctx: &egui::Context) {
        let Some((msg, _)) = self.toast.clone() else {
            return;
        };
        egui::Area::new("toast".into())
            .anchor(Align2::CENTER_BOTTOM, vec2(0.0, -26.0))
            .show(ctx, |ui| {
                egui::Frame::NONE
                    .fill(CARD_HI)
                    .stroke(Stroke::new(1.0, STROKE_HI))
                    .corner_radius(CornerRadius::same(12))
                    .inner_margin(egui::Margin::symmetric(18, 10))
                    .show(ui, |ui| {
                        ui.label(egui::RichText::new(msg).font(FontId::new(13.5, medium())));
                    });
            });
    }
}

/// Простые векторные иконки разделов.
fn draw_icon(p: &egui::Painter, r: Rect, screen: Screen, col: Color32) {
    let c = r.center();
    let s = Stroke::new(1.7, col);
    match screen {
        Screen::Overview => {
            p.circle_stroke(c, 9.0, s);
            p.line_segment([c, pos2(c.x + 5.5, c.y - 5.0)], Stroke::new(2.0, col));
            p.circle_filled(c, 1.7, col);
        }
        Screen::Data => {
            for (i, h) in [7.0f32, 12.0, 9.0].iter().enumerate() {
                let x = c.x - 8.0 + i as f32 * 8.0;
                p.line_segment(
                    [pos2(x, c.y + 8.0), pos2(x, c.y + 8.0 - h)],
                    Stroke::new(2.4, col),
                );
            }
        }
        Screen::Diagnostics => {
            let pts = vec![
                pos2(c.x, c.y - 9.5),
                pos2(c.x + 10.0, c.y + 8.0),
                pos2(c.x - 10.0, c.y + 8.0),
            ];
            p.add(egui::Shape::closed_line(pts, s));
            p.line_segment(
                [pos2(c.x, c.y - 3.5), pos2(c.x, c.y + 2.0)],
                Stroke::new(2.0, col),
            );
            p.circle_filled(pos2(c.x, c.y + 5.2), 1.2, col);
        }
        Screen::Service => {
            p.circle_stroke(c, 8.5, s);
            p.line_segment(
                [pos2(c.x - 5.0, c.y - 5.0), pos2(c.x + 5.0, c.y + 5.0)],
                Stroke::new(2.0, col),
            );
        }
        Screen::Sport => {
            p.circle_stroke(pos2(c.x, c.y + 1.0), 8.5, s);
            p.line_segment(
                [pos2(c.x, c.y + 1.0), pos2(c.x + 4.0, c.y - 4.0)],
                Stroke::new(2.0, col),
            );
            p.line_segment(
                [pos2(c.x - 4.0, c.y - 10.0), pos2(c.x + 4.0, c.y - 10.0)],
                Stroke::new(2.0, col),
            );
        }
        Screen::Settings => {
            p.circle_stroke(c, 4.0, s);
            for i in 0..8 {
                let a = std::f32::consts::TAU * i as f32 / 8.0;
                let (sn, cs) = a.sin_cos();
                p.line_segment(
                    [
                        pos2(c.x + 6.5 * cs, c.y + 6.5 * sn),
                        pos2(c.x + 9.5 * cs, c.y + 9.5 * sn),
                    ],
                    Stroke::new(2.0, col),
                );
            }
        }
        Screen::Log => {
            for i in 0..3 {
                let y = c.y - 5.0 + i as f32 * 5.0;
                p.line_segment([pos2(c.x - 8.0, y), pos2(c.x + 8.0, y)], Stroke::new(1.7, col));
            }
        }
    }
}

/// Время ЧЧ:ММ без внешних зависимостей.
pub fn chrono_like_now() -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    let secs = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|d| d.as_secs())
        .unwrap_or(0);
    let local = secs + 5 * 3600;
    let h = (local / 3600) % 24;
    let m = (local / 60) % 60;
    format!("{h:02}:{m:02}")
}

/// Разряды через пробел: 284 512.
pub fn groups(v: u32) -> String {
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

/// Нарисовать текст, выровненный по правому краю, и вернуть новую границу.
fn right_text(
    p: &egui::Painter,
    right_x: f32,
    y: f32,
    text: &str,
    font: FontId,
    color: Color32,
) -> f32 {
    let g = p.layout_no_wrap(text.to_owned(), font, color);
    let w = g.size().x;
    let h = g.size().y;
    p.galley(pos2(right_x - w, y - h / 2.0), g, color);
    right_x - w
}
/// Экран по умолчанию можно переопределить переменной окружения (для отладки).
fn screen_from_env() -> Screen {
    match std::env::var("IBUS_SCREEN").unwrap_or_default().as_str() {
        "data" => Screen::Data,
        "diag" => Screen::Diagnostics,
        "service" => Screen::Service,
        "sport" => Screen::Sport,
        "settings" => Screen::Settings,
        "log" => Screen::Log,
        _ => Screen::Overview,
    }
}