#!/usr/bin/env bash
# Снимает окно Linux-сборки I-BUS RE «вслепую»: Xvfb + программный Mesa +
# ImageMagick. Проверяет не только сборку, но и что приложение дошло до кадра.
#
#   wsl -d ibus -u root -- bash /mnt/e/i-bus/scripts/capture-linux-wsl.sh [экран]
#
# Сборка — из ~/ibus (см. build-linux-wsl.sh).
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get install -y -qq --no-install-recommends \
    xvfb x11-utils imagemagick xdotool libgl1-mesa-dri libglx-mesa0 >/dev/null

APP="$HOME/ibus/target/release/ibus-app"
OUT=/mnt/e/i-bus/docs/screenshots/06-linux.png
SCREEN="${1:-overview}"
[ -x "$APP" ] || { echo "нет $APP — сначала build-linux-wsl.sh"; exit 1; }

pkill -x ibus-app 2>/dev/null || true
export IBUS_SCREEN="$SCREEN"
# В WSL обычно выставлен WAYLAND_DISPLAY (WSLg). Без композитора winit выбирает
# Wayland и падает с NoCompositor, поэтому принудительно оставляем X11.
unset WAYLAND_DISPLAY WAYLAND_SOCKET

echo "== Xvfb + приложение (экран $SCREEN) =="
xvfb-run -a -s "-screen 0 1440x900x24" bash -s <<'INNER'
export LIBGL_ALWAYS_SOFTWARE=1 GALLIUM_DRIVER=llvmpipe XDG_RUNTIME_DIR=/tmp/xdg
mkdir -p /tmp/xdg
"$HOME/ibus/target/release/ibus-app" >/tmp/ibus-inner.log 2>&1 &
pid=$!
sleep 8
if ! kill -0 "$pid" 2>/dev/null; then
    echo 'приложение завершилось само:'
    cat /tmp/ibus-inner.log
    exit 1
fi
echo '-- окна --'
xwininfo -root -children | sed -n '1,12p'
wid=$(xwininfo -root -children | grep 'I-BUS RE' | head -1 | awk '{print $1}' || true)
echo "wid=${wid:-нет}"
if [ -n "${wid:-}" ]; then
    import -window "$wid" /tmp/linux-shot.png
    identify /tmp/linux-shot.png
else
    echo 'окно I-BUS RE не найдено'
    exit 1
fi
kill "$pid" 2>/dev/null || true
INNER

cp /tmp/linux-shot.png "$OUT"
echo "снимок: $OUT"
ls -l "$OUT"
