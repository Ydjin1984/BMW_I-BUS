#!/usr/bin/env python3
"""Сборка всех иконок и логотипа I-BUS RE из исходных файлов дизайнера.

Вход (assets/src/):
  ico-256.png        — значок прозрачным/тёмным квадратом 256×256 (из I-BUS-RE.ico)
  splash-original.png — заставка дизайнера (логотип на тёмном фоне)

Выход:
  assets/windows/ibus-app.ico         иконка EXE и установщика (16…256)
  assets/linux/ibus-re-{48..256}.png  иконки для .desktop / AppImage
  assets/android/mipmap-*/ic_launcher*.png  значки APK (full-bleed, без скруглений)
  rust/crates/ibus-app/assets/logo.png      логотип без фона для экрана запуска

Запуск:  python tools/make-assets.py
"""

from __future__ import annotations

import pathlib
import sys

from PIL import Image

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "assets" / "src"
ICO = SRC / "ico-256.png"
SPLASH = SRC / "splash-original.png"

BG = (10, 14, 20)  # фон приложения, совпадает с theme::BG_DEEP


def log(msg: str) -> None:
    # Консоль Windows бывает в cp866/cp1251 — не падаем на «×» и кириллице
    enc = sys.stdout.encoding or "utf-8"
    print(f"  {msg}".encode(enc, "replace").decode(enc, "replace"))


def make_windows_icon(master: Image.Image) -> None:
    out = ROOT / "assets" / "windows" / "ibus-app.ico"
    out.parent.mkdir(parents=True, exist_ok=True)
    sizes = [16, 24, 32, 48, 64, 128, 256]
    frames = [master.resize((s, s), Image.LANCZOS) for s in sizes]
    # PIL пишет все размеры в один ICO, если передать их списком
    frames[-1].save(out, format="ICO", sizes=[(s, s) for s in sizes], append_images=frames[:-1])
    log(f"{out.relative_to(ROOT)}  {out.stat().st_size / 1024:.1f} КБ  {sizes}")

    # Копия рядом с .rc: rc.exe ищет ICON относительно своего каталога
    rc_copy = ROOT / "rust" / "crates" / "ibus-app" / "win" / "ibus-app.ico"
    rc_copy.parent.mkdir(parents=True, exist_ok=True)
    rc_copy.write_bytes(out.read_bytes())
    log(f"{rc_copy.relative_to(ROOT)}  (для rc.exe)")


def make_linux_icons(master: Image.Image) -> None:
    out_dir = ROOT / "assets" / "linux"
    out_dir.mkdir(parents=True, exist_ok=True)
    for s in (48, 64, 128, 256):
        p = out_dir / f"ibus-re-{s}.png"
        master.resize((s, s), Image.LANCZOS).save(p, optimize=True)
        log(f"{p.relative_to(ROOT)}  {p.stat().st_size / 1024:.1f} КБ")

    # Иконка окна (title bar / панель задач) — вшивается в бинарник
    crate = ROOT / "rust" / "crates" / "ibus-app" / "assets" / "icon.png"
    crate.parent.mkdir(parents=True, exist_ok=True)
    crate.write_bytes((out_dir / "ibus-re-256.png").read_bytes())
    log(f"{crate.relative_to(ROOT)}  (иконка окна)")


def android_icon(master: Image.Image, px: int) -> Image.Image:
    """Значок без скруглённых углов: Android сам обрезает под маску."""
    inner = master.crop((16, 16, 240, 240))  # срезаем рамку карточки
    canvas = Image.new("RGBA", (px, px), (*BG, 255))
    side = int(px * 0.90)
    img = inner.resize((side, side), Image.LANCZOS)
    off = (px - side) // 2
    canvas.alpha_composite(img, (off, off))
    return canvas


def make_android_icons(master: Image.Image) -> None:
    densities = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
    base = ROOT / "assets" / "android"
    for name, px in densities.items():
        d = base / f"mipmap-{name}"
        d.mkdir(parents=True, exist_ok=True)
        icon = android_icon(master, px)
        for fname in ("ic_launcher.png", "ic_launcher_round.png"):
            p = d / fname
            icon.save(p, optimize=True)
        log(f"{d.relative_to(ROOT)}/ic_launcher.png и _round.png  {px}px")


def make_logo() -> None:
    """Логотип без фона: фон заставки вырезается по яркости."""
    import numpy as np

    src = Image.open(SPLASH).convert("RGB")
    # Область логотипа (значок + надписи), без служебных дорожек по краям
    crop = src.crop((380, 170, 1170, 790))
    a = np.asarray(crop).astype(np.float32)
    lum = 0.2126 * a[:, :, 0] + 0.7152 * a[:, :, 1] + 0.0722 * a[:, :, 2]

    lo, hi = 12.0, 40.0  # порог: ниже lo — фон, выше hi — логотип
    t = np.clip((lum - lo) / (hi - lo), 0.0, 1.0)
    t = t * t * (3 - 2 * t)  # smoothstep, мягкие края без «лесенки»
    alpha = (t * 255).round().astype(np.uint8)

    # Снимаем затемнение фона с полупрозрачных пикселей, чтобы край не был грязным
    k = np.clip(alpha.astype(np.float32) / 255.0, 0.06, 1.0)[..., None]
    rgb = np.clip(a / k, 0, 255)

    logo = Image.fromarray(np.dstack([rgb, alpha[..., None]]).astype(np.uint8), "RGBA")
    bbox = logo.getbbox()
    if bbox:
        logo = logo.crop(bbox)

    out = ROOT / "rust" / "crates" / "ibus-app" / "assets" / "logo.png"
    out.parent.mkdir(parents=True, exist_ok=True)
    logo.save(out, optimize=True)
    log(f"{out.relative_to(ROOT)}  {logo.width}×{logo.height}  {out.stat().st_size / 1024:.1f} КБ")

    # Копия рядом для документации и ассетов репозитория
    doc = ROOT / "assets" / "logo.png"
    logo.save(doc, optimize=True)
    log(f"{doc.relative_to(ROOT)}  {logo.width}×{logo.height}")


def main() -> int:
    for p in (ICO, SPLASH):
        if not p.exists():
            print(f"нет файла: {p}", file=sys.stderr)
            return 1
    master = Image.open(ICO).convert("RGBA")
    if master.size != (256, 256):
        print(f"ожидался значок 256×256, получен {master.size}", file=sys.stderr)
        return 1

    print("иконки:")
    make_windows_icon(master)
    make_linux_icons(master)
    make_android_icons(master)
    print("логотип:")
    make_logo()
    print("готово")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
