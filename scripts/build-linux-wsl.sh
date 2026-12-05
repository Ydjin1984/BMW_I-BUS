#!/usr/bin/env bash
# Проверка Linux-сборки в WSL (Ubuntu): ставит зависимости, собирает релизный
# бинарник и гоняет тесты. Источник берётся из /mnt/e/i-bus/rust, сборка — в
# ~/ibus (ext4, а не 9p — иначе cargo собирает в разы дольше).
#
# Запуск из Windows:
#   wsl -d Ubuntu -u root -- bash /mnt/e/i-bus/scripts/build-linux-wsl.sh
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
export PATH="$HOME/.cargo/bin:$PATH"

echo '== пакеты =='
apt-get update -qq
apt-get install -y -qq --no-install-recommends \
    build-essential pkg-config curl ca-certificates file \
    libx11-dev libxcursor-dev libxrandr-dev libxi-dev \
    libxkbcommon-dev libwayland-dev libgl1-mesa-dev >/dev/null

if ! command -v cargo >/dev/null 2>&1; then
    echo '== rustup =='
    curl -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain stable
    export PATH="$HOME/.cargo/bin:$PATH"
fi

SRC=/mnt/e/i-bus/rust
WORK="$HOME/ibus"
mkdir -p "$WORK"
echo '== копирую исходники в ext4 =='
tar -C "$SRC" --exclude=target -cf - . | tar -C "$WORK" -xf -

cd "$WORK"
echo '== cargo build --release -p ibus-app =='
cargo build --release -p ibus-app
echo '== cargo test --workspace =='
cargo test --workspace

echo '== результат =='
ls -l target/release/ibus-app
file target/release/ibus-app
ldd target/release/ibus-app | head -20
