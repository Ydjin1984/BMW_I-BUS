//! Точка входа I-BUS RE для Android.
//!
//! Android не вызывает `main`: система загружает `libibus_android.so` и вызывает
//! `android_main` из `android-activity` (через `NativeActivity`). Дальше всё
//! работает тот же код интерфейса, что и на десятопе.
//!
//! Сборка (нужны Android SDK + NDK и `cargo-apk`):
//!
//! ```text
//! cargo install cargo-apk
//! cargo apk build --release -p ibus-android
//! ```
//!
//! Прямой доступ к USB-OTG (адаптер Resler V7) на Android требует JNI-слоя и
//! разрешения `android.permission.USB_PERMISSION`; сейчас `transport` отдаёт
//! заглушку, поэтому на устройстве доступен демо-режим и разбор журнала
//! (см. `rust/crates/ibus-app/src/transport.rs`).

#[cfg(target_os = "android")]
mod android {
    use winit::platform::android::activity::AndroidApp;

    /// Точка входа, которую вызывает Android.
    #[no_mangle]
    pub fn android_main(app: AndroidApp) {
        let _ = ibus_app::run(Some(app));
    }
}
