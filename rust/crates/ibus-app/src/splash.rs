//! Экран запуска: логотип I-BUS RE на фоне приложения, затем — интерфейс.
//!
//! Логотип лежит в `assets/logo.png` без фона (прозрачность), поэтому он рисуется
//! прямо на фоне приложения и одинаково выглядит на любой теме и любом DPI.
//! Сплэш прерывается любой клавишей/кликом — ждать его никто не обязан.

use crate::theme::{ACCENT, BG_DEEP, STROKE};
use egui::{Color32, Rect, TextureHandle, TextureOptions, Vec2};

/// Плавное появление, удержание, плавное исчезновение — секунды.
const FADE_IN: f32 = 0.30;
const HOLD: f32 = 1.45;
const FADE_OUT: f32 = 0.35;

/// Полная длительность заставки.
pub const TOTAL: f32 = FADE_IN + HOLD + FADE_OUT;

const LOGO: &[u8] = include_bytes!("../assets/logo.png");

pub struct Splash {
    start: std::time::Instant,
    tex: Option<TextureHandle>,
    skipped: bool,
    /// Номер первого кадра — по нему видно, что окно уже нарисовано.
    frames: u32,
}

impl Default for Splash {
    fn default() -> Self {
        Self {
            start: std::time::Instant::now(),
            tex: None,
            skipped: false,
            frames: 0,
        }
    }
}

impl Splash {
    fn elapsed(&self) -> f32 {
        self.start.elapsed().as_secs_f32()
    }

    /// Заставка закончилась (или её пропустили).
    pub fn done(&self) -> bool {
        self.skipped || self.elapsed() >= TOTAL
    }

    /// Нарисовать заставку. `true` — кадр занят ею, интерфейс рисовать не нужно.
    pub fn show(&mut self, ctx: &egui::Context) -> bool {
        if self.done() {
            return false;
        }
        // Пропуск: клавиша, клик или тап по экрану.
        if ctx.input(|i| {
            i.pointer.any_click()
                || i.key_pressed(egui::Key::Escape)
                || i.key_pressed(egui::Key::Space)
                || i.key_pressed(egui::Key::Enter)
        }) {
            self.skipped = true;
            return false;
        }

        let t = self.elapsed();
        let alpha = if t < FADE_IN {
            t / FADE_IN
        } else if t > FADE_IN + HOLD {
            (1.0 - (t - FADE_IN - HOLD) / FADE_OUT).clamp(0.0, 1.0)
        } else {
            1.0
        };
        let a8 = (alpha * 255.0).round().clamp(0.0, 255.0) as u8;

        let tex = self.texture(ctx).clone();
        self.frames = self.frames.saturating_add(1);

        egui::CentralPanel::default()
            .frame(egui::Frame::NONE.fill(BG_DEEP))
            .show(ctx, |ui| {
                let r = ui.max_rect();
                let p = ui.painter();

                // Мягкое свечение за логотипом — три круга с малой альфой.
                // Лёгкая подсветка за логотипом: едва заметный ореол, чтобы
                // логотип не «висел» на плоском фоне. Радиус больше окна —
                // граница круга не видна.
                let radius = r.width().max(r.height());
                p.circle_filled(
                    r.center() + Vec2::new(0.0, -22.0),
                    radius,
                    Color32::from_rgba_unmultiplied(0x1E, 0x3F, 0x77, (5.0 * alpha) as u8),
                );

                // Логотип: ширина до 42 % окна, но не больше 560 px.
                let nat = tex.size_vec2();
                let w = (r.width() * 0.42).min(560.0);
                let size = Vec2::new(w, w * nat.y / nat.x);
                let rect = Rect::from_center_size(r.center() + Vec2::new(0.0, -22.0), size);
                p.image(
                    tex.id(),
                    rect,
                    Rect::from_min_max(egui::pos2(0.0, 0.0), egui::pos2(1.0, 1.0)),
                    Color32::from_white_alpha(a8),
                );

                // Полоса загрузки: заполняется за время удержания.
                let progress = (t / (FADE_IN + HOLD)).clamp(0.0, 1.0);
                let track = Rect::from_center_size(
                    egui::pos2(rect.center().x, rect.bottom() + 44.0),
                    Vec2::new((r.width() * 0.22).min(260.0), 3.0),
                );
                p.rect_filled(track, 2.0, Color32::from_rgba_unmultiplied(
                    STROKE.r(),
                    STROKE.g(),
                    STROKE.b(),
                    (200.0 * alpha) as u8,
                ));
                if progress > 0.0 {
                    let fill = Rect::from_min_size(
                        track.min,
                        Vec2::new((track.width() * progress).max(3.0), track.height()),
                    );
                    p.rect_filled(
                        fill,
                        2.0,
                        Color32::from_rgba_unmultiplied(
                            ACCENT.r(),
                            ACCENT.g(),
                            ACCENT.b(),
                            a8,
                        ),
                    );
                }
            });

        ctx.request_repaint();
        true
    }

    fn texture(&mut self, ctx: &egui::Context) -> &TextureHandle {
        if self.tex.is_none() {
            let img = image::load_from_memory(LOGO).ok().map(|i| i.to_rgba8());
            let tex = match img {
                Some(rgba) => {
                    let size = [rgba.width() as usize, rgba.height() as usize];
                    let pixels = rgba.into_raw();
                    ctx.load_texture(
                        "ibus-splash-logo",
                        egui::ColorImage::from_rgba_unmultiplied(size, &pixels),
                        TextureOptions::LINEAR,
                    )
                }
                None => {
                    // Логотип не прочитался — пустая текстура 1×1, заставка не падает.
                    ctx.load_texture(
                        "ibus-splash-logo",
                        egui::ColorImage::from_rgba_unmultiplied([1, 1], &[0, 0, 0, 0]),
                        TextureOptions::LINEAR,
                    )
                }
            };
            self.tex = Some(tex);
        }
        self.tex.as_ref().unwrap()
    }
}
