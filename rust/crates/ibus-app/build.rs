//! Ресурсы Windows: иконка и версия в EXE.
//!
//! `win/ibus-app.rc` компилируется `rc.exe` из Windows SDK в `.res`, который
//! передаётся линковщику MSVC. Каталог SDK не угадывается наугад: перебираются
//! версии в `Windows Kits\10\bin` и берётся самая новая; если `rc.exe` нет,
//! сборка продолжается, но без иконки (предупреждение вместо ошибки).
//!
//! При сборке под Android/Linux на Windows-хосте build script ничего не делает:
//! `rc.exe` вызывается только когда цель — `*-windows-*`.

use std::path::{Path, PathBuf};
use std::process::Command;

fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    println!("cargo:rerun-if-changed=win/ibus-app.rc");
    println!("cargo:rerun-if-changed=win/ibus-app.ico");

    let target_os = std::env::var("CARGO_CFG_TARGET_OS").unwrap_or_default();
    let target_env = std::env::var("CARGO_CFG_TARGET_ENV").unwrap_or_default();
    if target_os != "windows" {
        return;
    }

    let win_dir = PathBuf::from("win");
    let rc_file = win_dir.join("ibus-app.rc");
    let res_file = PathBuf::from(std::env::var("OUT_DIR").unwrap()).join("ibus-app.res");

    let Some(rc_exe) = find_rc(target_env.as_str()) else {
        println!("cargo:warning=rc.exe не найден: EXE соберётся без иконки и версии");
        return;
    };

    // rc.exe ищет подключаемые файлы (ICON) относительно текущего каталога
    let out = Command::new(&rc_exe)
        .current_dir(&win_dir)
        .arg("/nologo")
        .arg("/fo")
        .arg(&res_file)
        .arg(rc_file.file_name().unwrap())
        .output();

    match out {
        Ok(o) if o.status.success() => {
            println!("cargo:rustc-link-arg={}", res_file.display());
        }
        Ok(o) => {
            let err = String::from_utf8_lossy(&o.stderr);
            println!("cargo:warning=rc.exe: {}", err.trim().replace('\n', " "));
        }
        Err(e) => println!("cargo:warning=rc.exe не запустился ({e})"),
    }
}

/// Найти `rc.exe`: сначала `RC` из окружения, потом Windows SDK (свежая версия),
/// затем PATH. Для GNU-цели ищется `windres`, но она у нас не используется.
fn find_rc(target_env: &str) -> Option<PathBuf> {
    if let Ok(p) = std::env::var("RC") {
        let p = PathBuf::from(p);
        if p.is_file() {
            return Some(p);
        }
    }
    if target_env == "gnu" {
        return which("windres");
    }

    // Самая новая версия SDK: 10.0.22621.0 > 10.0.19041.0
    let kits = PathBuf::from(
        std::env::var("ProgramFiles(x86)").unwrap_or_else(|_| r"C:\Program Files (x86)".into()),
    )
    .join("Windows Kits")
    .join("10")
    .join("bin");
    let mut versions: Vec<PathBuf> = std::fs::read_dir(&kits)
        .into_iter()
        .flatten()
        .flatten()
        .map(|e| e.path())
        .filter(|p| p.is_dir())
        .collect();
    versions.sort_by(|a, b| version_key(a).cmp(&version_key(b)));

    let arch = match std::env::consts::ARCH {
        "x86_64" => "x64",
        "x86" => "x86",
        "aarch64" => "arm64",
        _ => "x64",
    };
    for v in versions.iter().rev() {
        let p = v.join(arch).join("rc.exe");
        if p.is_file() {
            return Some(p);
        }
    }
    which("rc")
}

fn version_key(p: &Path) -> Vec<u32> {
    p.file_name()
        .and_then(|s| s.to_str())
        .unwrap_or_default()
        .split('.')
        .map(|s| s.parse::<u32>().unwrap_or(0))
        .collect()
}

fn which(name: &str) -> Option<PathBuf> {
    let exe = if cfg!(windows) {
        format!("{name}.exe")
    } else {
        name.to_string()
    };
    for dir in std::env::split_paths(&std::env::var_os("PATH").unwrap_or_default()) {
        let p = dir.join(&exe);
        if p.is_file() {
            return Some(p);
        }
    }
    None
}
