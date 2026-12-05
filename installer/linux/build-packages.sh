#!/usr/bin/env bash
# Сборка пакетов I-BUS RE для Linux: .deb и AppImage (x86_64).
#
# Запуск:  installer/linux/build-packages.sh [путь-к-бинарнику]
# По умолчанию берётся dist/ibus-app; версия — из переменной VERSION (0.1.0).
#
# Нужно: dpkg-deb (пакет dpkg-dev). Для AppImage — curl и appimagetool
# (скачивается при сборке; без сети шаг пропускается, .deb всё равно соберётся).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BIN="${1:-$ROOT/dist/ibus-app}"
VERSION="${VERSION:-0.1.0}"
ARCH="${ARCH:-amd64}"
OUT="${OUT:-$ROOT/dist/installers}"
NAME="ibus-re"

[ -f "$BIN" ] || { echo "нет бинарника: $BIN" >&2; exit 1; }
command -v dpkg-deb >/dev/null || { echo "нет dpkg-deb (apt install dpkg-dev)" >&2; exit 1; }
mkdir -p "$OUT"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# --- общее дерево: то, что попадает и в .deb, и в AppImage -------------------
stage_app() {
    local dir="$1"
    install -Dm755 "$BIN" "$dir/usr/bin/$NAME"
    install -Dm644 "$ROOT/installer/linux/ibus-re.desktop" \
        "$dir/usr/share/applications/$NAME.desktop"
    for s in 48 64 128 256; do
        install -Dm644 "$ROOT/assets/linux/ibus-re-$s.png" \
            "$dir/usr/share/icons/hicolor/${s}x${s}/apps/$NAME.png"
    done
    install -Dm644 "$ROOT/README.md" "$dir/usr/share/doc/$NAME/README.md"
    install -Dm644 "$ROOT/assets/logo.png" "$dir/usr/share/pixmaps/$NAME-logo.png"
}

# --- .deb -------------------------------------------------------------------
deb_dir="$WORK/deb"
stage_app "$deb_dir"
mkdir -p "$deb_dir/DEBIAN"
installed_kb=$(du -sk "$deb_dir/usr" | cut -f1)

cat > "$deb_dir/DEBIAN/control" <<EOF
Package: $NAME
Version: $VERSION
Section: utils
Priority: optional
Architecture: $ARCH
Installed-Size: $installed_kb
Maintainer: DaVinci Cyber Engineering <lex66301102690@gmail.com>
Homepage: https://github.com/Ydjin1984/BMW_I-BUS
Depends: libc6 (>= 2.31), libx11-6, libxkbcommon0, libwayland-client0, libgl1, libudev1
Description: I-BUS RE - диагностика BMW по шине I-Bus
 Кроссплатформенный клиент шины BMW I-Bus через USB-адаптер Resler V7
 (CH340) или в демо-режиме: приборы, память ошибок, живые данные,
 замер 0-100 и сервисные интервалы.
EOF

dpkg-deb --root-owner-group --build "$deb_dir" \
    "$OUT/I-BUS-RE_${VERSION}_${ARCH}.deb" >/dev/null
echo "готово: $OUT/I-BUS-RE_${VERSION}_${ARCH}.deb"

# --- AppImage ---------------------------------------------------------------
appdir="$WORK/AppDir"
stage_app "$appdir"
cat > "$appdir/AppRun" <<'EOF'
#!/bin/sh
HERE="$(dirname "$(readlink -f "$0")")"
export PATH="$HERE/usr/bin:$PATH"
exec "$HERE/usr/bin/ibus-re" "$@"
EOF
chmod 755 "$appdir/AppRun"
install -Dm644 "$ROOT/installer/linux/ibus-re.desktop" "$appdir/ibus-re.desktop"
ln -sf "usr/share/icons/hicolor/256x256/apps/ibus-re.png" "$appdir/ibus-re.png"
ln -sf "usr/share/icons/hicolor/256x256/apps/ibus-re.png" "$appdir/.DirIcon"

TOOL="$WORK/appimagetool"
if curl -fsSL --retry 2 --max-time 120 -o "$TOOL" \
        "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage" \
    && chmod +x "$TOOL"; then
    ARCH="$ARCH" VERSION="$VERSION" "$TOOL" --no-appstream "$appdir" \
        "$OUT/I-BUS-RE_${VERSION}_${ARCH}.AppImage" >/dev/null 2>&1 \
      || "$TOOL" --appimage-extract-and-run --no-appstream "$appdir" \
        "$OUT/I-BUS-RE_${VERSION}_${ARCH}.AppImage"
    chmod +x "$OUT/I-BUS-RE_${VERSION}_${ARCH}.AppImage"
    echo "готово: $OUT/I-BUS-RE_${VERSION}_${ARCH}.AppImage"
else
    echo "appimagetool недоступен — AppImage пропущен" >&2
fi

ls -lh "$OUT"
