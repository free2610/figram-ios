#!/usr/bin/env bash
# FiGram resurslarini Telegram-iOS manba kodiga o'rnatadi: install.sh <telegram-ios papka>
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$1"
cp -R "$HERE/Telegram.icon/." "$SRC/Telegram/Telegram-iOS/Telegram.icon/"
echo "FiGram ikonkasi o'rnatildi"
