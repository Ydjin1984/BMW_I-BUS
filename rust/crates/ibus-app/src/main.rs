//! Точка входа для Windows и Linux.
//!
//! Весь интерфейс и логика — в библиотеке `ibus_app`; здесь только запуск окна.
//! Android-сборка использует ту же библиотеку из крейта `ibus-android`.
//!
//! На Windows в релизе консоль не создаётся: приложение запускается из меню
//! «Пуск» и из установщика, чёрное окно терминала ни к чему.

#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() -> eframe::Result<()> {
    ibus_app::run(None)
}
