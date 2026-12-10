#!/usr/bin/env bash
# FiGram resurslarini Telegram-iOS manba kodiga o'rnatadi: install.sh <telegram-ios papka>
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$1"
cp -R "$HERE/Telegram.icon/." "$SRC/Telegram/Telegram-iOS/Telegram.icon/"
echo "FiGram ikonkasi o'rnatildi"
# Telegram'ning soxta (fake) imzo profillari 2026-10-30 da eskirgan — 2036 yilgacha yangilangan nusxalar
cp "$HERE"/profiles/*.mobileprovision "$SRC/build-system/fake-codesigning/profiles/"
echo "Imzo profillari yangilandi"
