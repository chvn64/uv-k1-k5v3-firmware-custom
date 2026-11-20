#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="build/Custom"
BIN="$BUILD_DIR/dikiy_.custom.bin"
CACHE="$BUILD_DIR/CMakeCache.txt"

VERSION=$(grep -oP '(?<=VERSION_STRING_2:UNINITIALIZED=)v\S+' "$CACHE" || echo '?')
DATE=$(date +%m%d)

cmake --build "$BUILD_DIR"

OUT="dikiy_${VERSION}_${DATE}.bin"
cp "$BIN" "$BUILD_DIR/$OUT"

echo
echo "=========================================="
echo " Готово: $OUT"
echo "=========================================="
ls -lt --time-style=long-iso "$BUILD_DIR"/*.bin | head -5
