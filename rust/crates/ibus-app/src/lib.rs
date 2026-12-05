//! I-BUS RE — клиент шины I-Bus для BMW.
//!
//! Крейт содержит весь интерфейс и логику обмена; точки входа для конкретных
//! платформ вынесены отдельно:
//! * Windows/Linux — `src/main.rs` (бинарник `ibus-app`);
//! * Android — крейт `ibus-android` (`cdylib` + `android_main`).
//!
//! Ядро протокола живёт в [`ibus_core`] и не зависит ни от интерфейса, ни от ОС.

pub mod app;
pub mod bus;
pub mod screens;
pub mod splash;
pub mod theme;
pub mod transport;
pub mod widgets;

use egui::ViewportBuilder;

/// Значок окна (панель задач, Alt+Tab). На Windows иконка EXE ставится
/// ресурсами (`win/ibus-app.rc`), на Linux и Android — отсюда.
const WINDOW_ICON: &[u8] = include_bytes!("../assets/icon.png");

/// Собрать окно приложения и запустить цикл отрисовки.
///
/// На Android `android_app` обязан быть передан вызывающей стороной
/// (см. крейт `ibus-android`), иначе winit не создаст цикл событий.
pub fn run(android_app: Option<AndroidApp>) -> eframe::Result<()> {
    let mut viewport = ViewportBuilder::default()
        .with_inner_size([1360.0, 860.0])
        .with_min_inner_size([1080.0, 700.0])
        .with_title("I-BUS RE");
    if let Some(icon) = window_icon() {
        viewport = viewport.with_icon(std::sync::Arc::new(icon));
    }

    let mut options = eframe::NativeOptions {
        viewport,
        vsync: true,
        ..Default::default()
    };

    #[cfg(target_os = "android")]
    {
        options.android_app = android_app;
    }
    #[cfg(not(target_os = "android"))]
    {
        let _ = android_app;
    }

    eframe::run_native(
        "I-BUS RE",
        options,
        Box::new(|cc| {
            theme::install(&cc.egui_ctx);
            Ok(Box::new(app::App::default()))
        }),
    )
}

/// Прочитать значок окна из вшитого PNG.
fn window_icon() -> Option<egui::IconData> {
    let img = image::load_from_memory(WINDOW_ICON).ok()?.to_rgba8();
    Some(egui::IconData {
        rgba: img.as_raw().clone(),
        width: img.width(),
        height: img.height(),
    })
}

/// На десктопе приложение не получает `AndroidApp` — тип-заглушка.
#[cfg(not(target_os = "android"))]
pub type AndroidApp = ();

/// На Android это `android_activity::AndroidApp` из winit.
#[cfg(target_os = "android")]
pub type AndroidApp = winit::platform::android::activity::AndroidApp;

#[cfg(not(target_os = "android"))]
use eframe as _;

#[cfg(target_os = "android")]
use winit as _;
