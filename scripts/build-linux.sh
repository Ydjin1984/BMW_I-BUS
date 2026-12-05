#!/usr/bin/env bash
# Сборка I-BUS RE под Linux. Требуются dev-пакеты X11/Wayland/GL.
set -euo pipefail
cd "$(dirname "$0")/../rust"

# Debian/Ubuntu:
#   sudo apt install build-essential libx11-dev libxkbcommon-dev libwayland-dev \
#        libgl1-mesa-dev pkg-config
cargo build --release -p ibus-app

mkdir -p ../dist/linux
cp target/release/ibus-app ../dist/linux/ibus-app
echo "готово: $(realpath ../dist/linux/ibus-app)"
